From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightburn: 1.5.05 -> 1.5.06
Date: Sun, 05 May 2024 16:16:55 +0000
Message-ID: <301570.c2094865591@nixpkgs.nixlore.dev>
In-Reply-To: <301570@nixpkgs.nixlore.dev>
References: <301570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301570#issuecomment-2094865591
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could successfully run it when I `unset QT_PLUGIN_PATH` so that not the nix-provided Qt packages are found. The binary seems to ship its own qt libraries and there seem to be some bad interactions.

So maybe this needs to be in a wrapper to properly work in Nix ?

Without unsetting `QT_PLUGIN_PATH`, this is ultimately the error message that shows up with `QT_DEBUG_PLUGINS=1`

```bash
$ NIXPKGS_ALLOW_UNFREE=1 nix-shell -p lightburn --run "QT_DEBUG_PLUGINS=1  LightBurn"
# ... some log messages
Got keys from plugin meta data ("xcb")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/81h1cix3fjpsgs2mr2bla8xw67ddbgl2-lightburn-1.5.06/share/LightBurn/platforms" ...
Cannot load library /nix/store/rs96jy87b59a712wf6278bgazypva3m3-qtbase-5.15.12-bin/lib/qt-5.15.12/plugins/platforms/libqxcb.so: (/nix/store/rs96jy87b59a712wf6278bgazypva3m3-qtbase-5.15.12-bin/lib/qt-5.15.12/plugins/platforms/../../../../../ky9d09lc6arv67cca5pbrxd954cybgaf-qtbase-5.15.12/lib/libQt5XcbQpa.so.5: undefined symbol: _ZTI27QPlatformServiceColorPicker, version Qt_5_PRIVATE_API)
QLibraryPrivate::loadPlugin failed on "/nix/store/rs96jy87b59a712wf6278bgazypva3m3-qtbase-5.15.12-bin/lib/qt-5.15.12/plugins/platforms/libqxcb.so" : "Cannot load library /nix/store/rs96jy87b59a712wf6278bgazypva3m3-qtbase-5.15.12-bin/lib/qt-5.15.12/plugins/platforms/libqxcb.so: (/nix/store/rs96jy87b59a712wf6278bgazypva3m3-qtbase-5.15.12-bin/lib/qt-5.15.12/plugins/platforms/../../../../../ky9d09lc6arv67cca5pbrxd954cybgaf-qtbase-5.15.12/lib/libQt5XcbQpa.so.5: undefined symbol: _ZTI27QPlatformServiceColorPicker, version Qt_5_PRIVATE_API)"
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
```

... and this works:
`NIXPKGS_ALLOW_UNFREE=1 nix-shell -p lightburn --run "unset QT_PLUGIN_PATH ; LightBurn"`
