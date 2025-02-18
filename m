From: "xeniagda" <xeniagda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_signal-desktop(aarch64-linux)_7.36.0_?= =?utf-8?q?=E2=86=92_7.42.0?=
Date: Tue, 18 Feb 2025 22:46:52 +0000
Message-ID: <382881.c2667093473@nixpkgs.nixlore.dev>
In-Reply-To: <382881@nixpkgs.nixlore.dev>
References: <382881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382881#issuecomment-2667093473
X-GitHub-Login: xeniagda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

packaging this is more tricky than i thought. the dependency `@signalapp/ringrtc` seems to require internet access to build, but we cannot make the derivation fixed-output because the entirety of node_modules contain nix-store references. building the package inside a `nix develop` shell with internet seems to build successfully. i'm not sure how to proceed here, it seems the network access happens after all the shebangs in the node_modules have been patched, meaning we can't easily split the derivation in two, one with network access and one without.

here's the derivation so far:

```nix
      let nodejs = pkgs.nodejs_20; # package.json specifies at least 20.18.1
          rtdeps = with pkgs; [
            alsa-lib
            at-spi2-atk
            at-spi2-core
            atk
            cairo
            cups
            dbus
            expat
            fontconfig
            freetype
            gdk-pixbuf
            glib
            gtk3
            xorg.libX11
            xorg.libXScrnSaver
            xorg.libXcomposite
            xorg.libXcursor
            xorg.libXdamage
            xorg.libXext
            xorg.libXfixes
            xorg.libXi
            xorg.libXrandr
            xorg.libXrender
            xorg.libXtst
            libappindicator-gtk3
            libpulseaudio
            libnotify
            libuuid
            mesa # for libgbm
            nspr
            nss
            pango
            systemd
            xorg.libxcb
            xorg.libxshmfence

            nodejs.libv8 # new
          ];

      in (pkgs.buildNpmPackage rec {
            nodejs = pkgs.nodejs_20;

            name = "signal-desktop";
            version = "7.42.0";
            src = pkgs.fetchzip {
              url = "https://github.com/signalapp/Signal-Desktop/archive/refs/tags/v${version}.tar.gz";
              hash = "sha256-QXmCJ5OXWxjrOl6JtA1qWDoDg1CPkaHFNVN5rM8qjc0=";
            };
            patches = [ ./patches/package.json.patch ];
            nativeBuildInputs = [
              pkgs.autoPatchelfHook
              pkgs.cacert
            ];
            buildInputs = rtdeps;
            preConfigure = ''
              echo "Copying patches"
              cp ${./patches/backbone+1.6.0.patch} ./patches/backbone+1.6.0.patch
              cp ${./patches/nan+2.22.0.patch} ./patches/nan+2.22.0.patch
            '';
            npmBuildScript = "build-release";
            makeCacheWritable = true;
            npmDepsHash = "sha256-AQQliyhKwsLEVn16iRrevJmbFQsNaVnP0XyyadwxlTM=";
            dontNpmInstall = true;
            npmPackFlags = [ "--ignore-scripts" ];

            installPhase = ''
              runHook preInstall

              mkdir -p $out
              cp -r release $out

              runHook postInstall
            '';
          }).overrideAttrs {
            # @signalapp/ringrtc needs internet access at build-time for some reason
            outputHashAlgo = "sha256";
            outputHashMode = "recursive";
            outputHash = pkgs.lib.fakeHash;
          };
```
where the files `patches/backbone+1.6.0.patch` and `./patches/nan+2.22.0.patch` are from https://github.com/useidel/signal-desktop-fedora and `./patches/package.json.patch` changes the output type from `deb` to `dir`:

```diff
diff --git a/package.json b/package.json
index 9a1831c..0756d42 100644
--- a/package.json
+++ b/package.json
@@ -444,7 +444,7 @@
     "linux": {
       "category": "Network;InstantMessaging;Chat",
       "target": [
-        "deb"
+        "dir"
       ],
       "icon": "build/icons/png",
       "publish": []
```
