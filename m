From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] Revert "trial: Copy over from theia-ide"
Date: Wed, 09 Jul 2025 06:42:53 +0000
Message-ID: <423710.patch.2fe3473ff167@nixpkgs.nixlore.dev>
In-Reply-To: <423710@nixpkgs.nixlore.dev>
References: <423710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423710/commits/2fe3473ff1675622188e36a6d8aac43864d6e5fc
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3e46bcb29dbaa2762be726b9db6be04060bd25b3.
---
 pkgs/by-name/th/theia/package.nix | 290 +-----------------------------
 1 file changed, 1 insertion(+), 289 deletions(-)

diff --git a/pkgs/by-name/th/theia/package.nix b/pkgs/by-name/th/theia/package.nix
index 4336e15a0e80..34e94b900720 100644
--- a/pkgs/by-name/th/theia/package.nix
+++ b/pkgs/by-name/th/theia/package.nix
@@ -1,73 +1,13 @@
 {
-  ## Helpers to Nix packaging
-  fetchFromGitHub,
-  fetchYarnDeps,
   lib,
-
-  ## Nix packaging tooling
   stdenv,
-  yarnBuildHook,
-  yarnConfigHook,
-  yarnInstallHook,
-
-  ## Needed for Executing package.json scripts
-  nodejs_22,
-  python3,
-  electron_36,
-
-  ## Needed for Compiling the native modules
-  pkg-config,
-  libsecret,
-  libX11,
-  libxkbfile,
-
-  ## Needed for Distribution
-  makeWrapper,
-  autoPatchelfHook,
-  makeDesktopItem,
-  copyDesktopItems,
-
-  ## Needed for autoPatchelf hook
-  nss,
-  nspr,
-  dbus,
-  atk, # at-spi2-atk
-  cups,
-  # libdrm,
-  gtk3,
-  pango,
-  cairo,
-
-  # xorg one's
-  libXcomposite,
-  libXdamage,
-  libXext,
-  libXfixes,
-  libXrandr,
-  libxcb,
-
-  libgbm,
-  expat,
-  libxkbcommon,
-  alsa-lib,
-  pulseaudio,
-  flac,
-  libxslt,
+  fetchFromGitHub,
 }:
 
-let
-  nodejs = nodejs_22;
-  electron = electron_36;
-  artifactName = "theia-ide";
-in
-
 stdenv.mkDerivation rec {
-  # Do NOT use this anywhere other than nixpkgs related things
   pname = "theia";
   version = "1.63.2";
 
-  # executableName = artifactName;  # "TheiaIDE" ?
-
   src = fetchFromGitHub {
     owner = "eclipse-theia";
     repo = "theia";
@@ -75,234 +15,6 @@ stdenv.mkDerivation rec {
     hash = "sha256-XMI+QsxXdrNSU+zJe+lOfYGkTimYiUJszYVE/sKfVHk=";
   };
 
-  yarnOfflineCache = fetchYarnDeps {
-    yarnLock = src + "/yarn.lock";
-    hash = "sha256-zbUegHSYrN3fDdlFBGh5DS1ohMuqb6GaaG67uQFDZJc=";
-  };
-
-  env = {
-    # DEBUG = "electron-rebuild";
-    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-
-    ## Error: node-gyp failed to rebuild;  web request failed: getaddrinfo EAI_AGAIN
-    ## Fix: specify node headers for step `gyp verb get node dir`
-    npm_config_nodedir = "${nodejs}";
-  };
-
-  nativeBuildInputs = [
-    ## Nix packaging tooling
-    yarnConfigHook
-    yarnBuildHook
-    yarnInstallHook
-
-    ## Needed for Executing package.json scripts
-    nodejs
-    (python3.withPackages (ps: [ ps.distutils ]))
-
-    ## Needed for Distribution
-    makeWrapper
-    autoPatchelfHook
-    copyDesktopItems
-
-    ## Needed for Compiling the native modules
-    pkg-config
-    libsecret
-    libxkbfile
-    libX11
-  ];
-
-  # Manually tuned using: auto-patchelf --paths . --libs <space-separated-lib-paths>
-  # Paths obtained using: `nix path-lib ./#`, and brace-expansions, printf of bash
-
-  ## Needed for autoPatchelf hook for linking libs with binaries
-  buildInputs = [
-    # ffmpeg-headless.lib # Use bundled one
-    nss # lib{nss3,nssutil3,smime3}
-    nspr
-    dbus
-    atk # lib{atk,atkbridge,atspi}
-    cups.lib
-    # libdrm # Seems to exist already
-    gtk3 # libgtk-3
-    pango
-    cairo
-
-    # These are xorg one's
-    libxcb # DONE ABOVE
-    libX11 # DONE ABOVE
-    libXcomposite
-    libXdamage
-    libXext
-    libXfixes
-    libXrandr
-
-    libgbm
-    expat
-    libxkbcommon
-    alsa-lib # libasound
-    pulseaudio # libpulse
-    flac
-    libxslt
-  ];
-
-  # https://www.electron.build/#quick-setup-guide
-  # yarn --offline electron build:prod  # ENOENT: node_modules/electron/dist/version
-
-  buildPhase = ''
-    runHook preBuild
-
-    # Fix for:  gyp: buildcheck.gypi not found
-    pushd ./node_modules/cpu-features
-    node buildcheck.js > buildcheck.gypi
-    popd
-
-    # Specify Dist etc. as fix for:  ENOENT: ... electron (bin*)
-    yarn --offline electron package:preview \
-      --dir \
-      -c.electronDist=${electron.dist} \
-      -c.electronVersion=${electron.version} \
-      ;
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    # Package directory
-    pushd ./applications/electron/dist/linux-unpacked
-
-    # Create directory
-    install --directory --mode 755 "$out/opt/${artifactName}"
-
-    # Source code (command-line symlinks dereferenced, if any) and plugins
-    cp --recursive -H --no-preserve=ownership --preserve=mode \
-      ./* \
-      "$out/opt/${artifactName}" \
-      ;
-      # lib node_modules package.json \
-      # plugins \
-
-    install --verbose -D --mode 444 \
-      ./resources/app/resources/icons/WindowIcon/512-512.png \
-      "$out/share/pixmaps/${artifactName}.png" \
-      ;
-
-    popd
-
-    install --verbose -D --mode 444 \
-      --target-directory "$out/share/licenses/${artifactName}" \
-      LICENSE* \
-      ;
-
-    makeWrapper '${electron}/bin/electron' "$out/bin/theia-ide" \
-      --add-flags "$out/opt/${artifactName}/resources/app/" \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-      --set-default ELECTRON_RUN_AS_NODE 1 \
-      --set-default ELECTRON_NO_ASAR 1 \
-      --inherit-argv0 \
-      ;
-
-    ln --verbose --symbolic \
-      --target-directory $out/bin/ \
-      $out/opt/${artifactName}/theia-ide-electron-app{,.bin} \
-      ;
-
-    runHook postInstall
-  '';
-
-  # Inspiration for abstraction of "names" & content of desktopItems:
-  # https://github.com/NixOS/nixpkgs/blob/382009d711/pkgs/by-name/ku/kuro/package.nix#L49-L82
-  # https://github.com/VSCodium/vscodium/blob/376bde0817/src/stable/resources/linux/code.desktop
-  # https://github.com/NixOS/nixpkgs/blob/382009d711/pkgs/applications/editors/vscode/generic.nix#L154
-  # Full hashes: 382009d711a80a4d6d83752b22b652a51888dcea 376bde08171438978e8c63555805d6c95a8eedf3
-
-  ## Plan:
-  # desktopItems = {...}
-  #   |> (names: { base = {...}; item-list = [{...} {...}]; })
-  #   |> (data: map (item: data.base // item) data.item-list)
-  #   |> map makeDesktopItem;
-
-  # https://noogle.dev/f/lib/pipe
-  # lib.pipe :: value [functions]
-  desktopItems =
-    lib.pipe
-
-      ## value: Abstracted attribute set (attrset) of names
-      {
-        exec = "theia-ide";
-        # artifactName is specified for icon in installPhase, hence same here
-        icon = "${artifactName}";
-        long = "Theia IDE";
-        short = "theia-ide";
-      }
-
-      ## [functions]: Pipeline to operate on above
-      [
-        # Create DRY parts of desktopItems as nix attrsets
-        (names: {
-
-          # Common part in both items
-          base = {
-            icon = names.icon;
-            genericName = "IDE";
-            comment = meta.description;
-            # startupNotify = false; # Arch
-            startupNotify = true;
-            # TODO: Confirm this startupWMClass from artifact / upstream
-            # startupWMClass = electron; # Arch
-            startupWMClass = names.short;
-            categories = [
-              # Theia-IDE / vscode / vscodium are NOT "small Utility applications"
-              # "Utility"
-              "Development"
-              "IDE"
-              "TextEditor"
-            ];
-            keywords = [
-              "eclipse"
-              "vscode"
-              "text editor"
-            ];
-          };
-
-          # 'name': basename-no-ext of .desktop file
-          # 'desktopName': 'Name' field
-          item-list = [
-            {
-              # Item 1: main launcher
-              name = names.exec;
-              exec = "${names.exec} %F";
-              desktopName = names.long;
-              actions.new-empty-window = {
-                name = "New Empty Window";
-                exec = "${names.exec} --new-window %F";
-                icon = names.icon;
-              };
-            }
-            {
-              # Item 2: URL handler
-              name = "${names.exec}-url-handler";
-              exec = "${names.exec} --open-url %U";
-              desktopName = "${names.long} - URL Handler";
-              # TODO: Confirm this mimeTypes from artifact / upstream
-              mimeTypes = [ "x-scheme-handler/${names.icon}" ];
-              noDisplay = true;
-            }
-          ];
-
-        })
-
-        # https://nix.dev/manual/nix/2.28/nix-2.28.html#builtins-map
-        # Signature:  map :: function [items]
-
-        # Merge/update item attrsets into `base` to get two complete items
-        (data: map (item: data.base // item) data.item-list)
-
-        # Make ${name}.desktop files from both items of the list
-        (map makeDesktopItem)
-      ];
-
   # [Long] Description summarised manually from following 3 pages:
   # https://eclipsesource.com/blogs/2018/06/20/welcome-at-eclipse-theia/
   # https://eclipsesource.com/blogs/2024/07/12/vs-code-vs-theia-ide/
