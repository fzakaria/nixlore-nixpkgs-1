From: "ewancg" <ewancg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] teamspeak3: modernise
Date: Tue, 21 Oct 2025 03:18:05 +0000
Message-ID: <354161.rc2446622127@nixpkgs.nixlore.dev>
In-Reply-To: <354161.rc1832192085@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev> <354161.rc1832192085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161#discussion_r2446622127
X-GitHub-Login: ewancg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teamspeak3/package.nix b/pkgs/by-name/te/teamspeak3/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +      genericName = "TeamSpeak";
> +      categories = [ "Network" ];
> +    })
> +  ];
> +
> +  qtWrapperArgs = [
> +    # wayland is currently broken, remove when TS3 fixes that
> +    "--set QT_QPA_PLATFORM xcb"

I've gotten ts3 to run on Wayland, but the hotkey functionality seems completely broken (it seems like it won't even accept keyboard input unless there is a text field focused).

```nix
  my-ts3client = (
    symlinkJoin {
      name = "my-ts3client";
      paths = [
        teamspeak_client
      ];
      buildInputs = [
        makeWrapper
        pkgs.libsForQt5.qt5.qtwayland
      ];
      postBuild = ''
        wrapProgram $out/bin/ts3client \
          --add-flags "-platform wayland" \
          --set QT_WAYLAND_CLIENT_BUFFER_INTEGRATION " "
      '';
    }
  );
```

When using the Qt Wayland plugin with no extra configuration, it'll crash like this:
```
QOpenGLFunctions created with non-current context
ASSERT: "QOpenGLFunctions::isInitialized(d_ptr)" in file /usr/local/Qt-5.15.8/include/QtGui/qopenglfunctions.h, line 869
```

The Wayland platform plugin uses a more granular plugin system for specific client & server integrations (graphics being the main server integration); I assume the client integration plugin is what's responsible for the hotkey/keyboard behavior. https://doc.qt.io/archives/qt-5.15/qtwaylandcompositor-index.html

The crash is indirectly caused by the inferred default plugin in the absence of the `QT_WAYLAND_CLIENT_BUFFER_INTEGRATION` environment variable (`wayland-egl`). If it's set to any non-empty, unrecognized value, the client will launch, but without a client buffer integration plugin.

On my setup, using said invalid envvar will print this: 
```
qt.qpa.wayland: Failed to load client buffer integration: " "
qt.qpa.wayland: Available client buffer integrations: ("wayland-egl", "xcomposite-egl", "xcomposite-glx")
```
This is a soft error and doesn't stop the app from starting whatsoever (worth noting that both of the xcomposite options hang on my system under Hyprland).

I wonder if keeping it X-only is still the best option?
