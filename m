From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Davinci Resolve missing Wayland plugins
Date: Thu, 19 Sep 2024 15:35:46 +0000
Message-ID: <341634.c2361361271@nixpkgs.nixlore.dev>
In-Reply-To: <341634@nixpkgs.nixlore.dev>
References: <341634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341634#issuecomment-2361361271
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Artturin I don’t think that’s enough, unfortunately. I have a vague memory of messing around with this many months ago and it had something to do with a version mismatch between the Nixpkgs-provided qtwayland and the upstream provided Qt libs. Fixing would likely involve replacing the bundled Qt libs with our own. (This is all a vague memory, though, and I might be wrong).

Yes, that's what I'm saying, upstream should be shipping their own `qtwayland` version if they support wayland.

At least at this moment in time the qt version used by upstream matches our major.minor version
![image](https://github.com/user-attachments/assets/f3e04726-fc66-408e-b712-e398feb5bbbb)

But it still doesn't work
`QT_PLUGIN_PATH="$(nix build --no-link --print-out-paths '.#libsForQt5.qtwayland^bin')/lib/qt-5.15.14/plugins" QT_QPA_PLATFORM=wayland ./result/bin/davinci-resolve`

```
qt.qpa.plugin: Could not load the Qt platform plugin "wayland" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: linuxfb, minimal, offscreen, xcb, wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx.
```

with `QT_DEBUG_PLUGINS=1`

```
Cannot load library /nix/store/xvpkzlpprg59vya5s2hw5hz17gy7lgfk-qtwayland-5.15.14-bin/lib/qt-5.15.14/plugins/platforms/libqwayland-generic.so: (/nix/store/0ms3x2ma6q7v5y3301kibkc32096bqg5-qtwayland-5.15.14/lib/libQt5WaylandClient.so.5: undefined symbol: _ZTI27QPlatformServiceColorPicker, version Qt_5_PRIVATE_API)
QLibraryPrivate::loadPlugin failed on "/nix/store/xvpkzlpprg59vya5s2hw5hz17gy7lgfk-qtwayland-5.15.14-bin/lib/qt-5.15.14/plugins/platforms/libqwayland-generic.so" : "Cannot load library /nix/store/xvpkzlpprg59vya5s2hw5hz17gy7lgfk-qtwayland-5.15.14-bin/lib/qt-5.15.14/plugins/platforms/libqwayland-generic.so: (/nix/store/0ms3x2ma6q7v5y3301kibkc32096bqg5-qtwayland-5.15.14/lib/libQt5WaylandClient.so.5: undefined symbol: _ZTI27QPlatformServiceColorPicker, version Qt_5_PRIVATE_API)"
```

So there is still a version mismatch or something.
