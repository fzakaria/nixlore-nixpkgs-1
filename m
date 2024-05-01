From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ayugram-desktop: init at 4.16.8
Date: Wed, 01 May 2024 08:08:04 +0000
Message-ID: <307584.rc1586001764@nixpkgs.nixlore.dev>
In-Reply-To: <307584.patch.9df471e7703c@nixpkgs.nixlore.dev>
References: <307584@nixpkgs.nixlore.dev> <307584.patch.9df471e7703c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307584#discussion_r1586001764
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ay/ayugram-desktop/package.nix b/pkgs/by-name/ay/ayugram-desktop/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +      rev = "v${finalAttrs.version}";
> +      fetchSubmodules = true;
> +      hash = "sha256-HrvqENRRyRzTDUUgzAHPBwNVo5dDTUsGIFOH75RQes0=";
> +    };
> +
> +    # Since the original desktop file is for Flatpak, we need to fix it.
> +    postInstall = lib.optionalString stdenv.isLinux ''
> +      # Rudiment: related functionality is disabled by disabling the auto-updater

nit: move comments out of scripts:

```nix
    postInstall = lib.optionalString stdenv.isLinux
      # Rudiment: related functionality is disabled by disabling the auto-updater
      # and it breaks the .desktop file in Aylur's Gtk Shell
      # (with it, it causes the application to not be seen by the app launcher).
      # https://github.com/AyuGram/AyuGramDesktop/blob/5566a8ca0abe448a7f1865222b64b68ed735ee07/Telegram/SourceFiles/platform/linux/specific_linux.cpp#L455
    ''  
      substituteInPlace $out/share/applications/com.ayugram.desktop.desktop \
        --replace-fail 'Exec=DESKTOPINTEGRATION=1 ' 'Exec='
    '' +
      # Since we aren't in Flatpak, "DBusActivatable" has no unit to
      # activate and it causes the .desktop file to show the error "Could not activate remote peer
      # 'com.ayugram.desktop': unit failed" (at least on KDE6).
    ''
      substituteInPlace $out/share/applications/com.ayugram.desktop.desktop \
        --replace-fail 'DBusActivatable=true' '# DBusActivatable=true'
    '';
```

(Haven't tested format with `nixfmt-rfc-style`)
