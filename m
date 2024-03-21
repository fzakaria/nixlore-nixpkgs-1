From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Updated stash
Date: Thu, 21 Mar 2024 20:34:43 +0000
Message-ID: <297822.patch.fffa676fe76e@nixpkgs.nixlore.dev>
In-Reply-To: <297822@nixpkgs.nixlore.dev>
References: <297822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297822/commits/fffa676fe76e7df32dd0ee0a3ec39d5589c4edc6
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/protonmail-desktop/forge.config.ts     | 22 +++--
 .../by-name/pr/protonmail-desktop/package.nix | 84 ++++++++++---------
 2 files changed, 58 insertions(+), 48 deletions(-)

diff --git a/pkgs/by-name/pr/protonmail-desktop/forge.config.ts b/pkgs/by-name/pr/protonmail-desktop/forge.config.ts
index e567e872cd99..f361e98311ca 100644
--- a/pkgs/by-name/pr/protonmail-desktop/forge.config.ts
+++ b/pkgs/by-name/pr/protonmail-desktop/forge.config.ts
@@ -1,3 +1,4 @@
+// eslint-disable-next-line @typescript-eslint/no-var-requires
 require("dotenv").config();
 
 import { AutoUnpackNativesPlugin } from "@electron-forge/plugin-auto-unpack-natives";
@@ -9,6 +10,7 @@ import { getAppTransportSecuity, getExtraResource, getIco, getIcon, getName, isB
 import { FuseV1Options, FuseVersion } from "@electron/fuses";
 import { mainConfig } from "./webpack.main.config";
 import { rendererConfig } from "./webpack.renderer.config";
+import pkg from "./package.json";
 
 let currentArch = "";
 const config: ForgeConfig = {
@@ -22,12 +24,14 @@ const config: ForgeConfig = {
         },
     },
     packagerConfig: {
-        electronZipDir: "@ELECTRON_ZIP@",
+        electronZipDir: process.env.electron_zip_dir,
         icon: `${__dirname}/assets/icons/${getIcon()}`,
         asar: true,
         name: getName(),
         executableName: getName(),
         extraResource: getExtraResource(),
+        appVersion: pkg.version,
+        appCopyright: pkg.config.copyright,
         // Required for macOS mailto protocol
         protocols: [
             {
@@ -37,7 +41,7 @@ const config: ForgeConfig = {
         ],
         // Change category type of the application on macOS
         appCategoryType: "public.app-category.productivity",
-        appBundleId: "ch.protonmail.desktop",
+        appBundleId: pkg.config.appBundleId,
         osxSign: {},
         osxNotarize: {
             appleId: process.env.APPLE_ID!,
@@ -92,8 +96,8 @@ const config: ForgeConfig = {
                 options: {
                     bin: getName(),
                     icon: `${__dirname}/assets/linux/${getIcon()}.svg`,
-                    homepage: "https://proton.me/",
-                    categories: ["Utility"],
+                    homepage: pkg.author.url,
+                    categories: ["Network", "Email"],
                     mimeType: ["x-scheme-handler/mailto"],
                 },
             },
@@ -104,9 +108,9 @@ const config: ForgeConfig = {
                 options: {
                     bin: getName(),
                     icon: `${__dirname}/assets/linux/${getIcon()}.svg`,
-                    maintainer: "Proton",
-                    homepage: "https://proton.me/",
-                    categories: ["Utility"],
+                    maintainer: pkg.author.name,
+                    homepage: pkg.author.url,
+                    categories: ["Network", "Email"],
                     mimeType: ["x-scheme-handler/mailto"],
                 },
             },
@@ -123,8 +127,8 @@ const config: ForgeConfig = {
             config: {
                 prerelase: isBetaRelease,
                 repository: {
-                    owner: "ProtonMail",
-                    name: "inbox-desktop",
+                    owner: pkg.config.githubUser,
+                    name: pkg.config.githubRepo,
                 },
             },
         },
diff --git a/pkgs/by-name/pr/protonmail-desktop/package.nix b/pkgs/by-name/pr/protonmail-desktop/package.nix
index 2bf8c8a5d237..dc8728845c67 100644
--- a/pkgs/by-name/pr/protonmail-desktop/package.nix
+++ b/pkgs/by-name/pr/protonmail-desktop/package.nix
@@ -2,67 +2,73 @@
 , mkYarnPackage
 , fetchurl
 , makeWrapper
-, electron
 , zip
 , unzip
-, runCommandNoCC
 , git
+, stdenv
+, linkFarm
 }: let
-  electronZip = runCommandNoCC "electronZip-${electron.version}" { buildInputs = [ electron zip ]; }
-  ''
-    cp -r ${electron}/libexec/electron/ .
-    chmod -R 777 .
-    mkdir -p $out
-    zip -r $out/electron-v29.0.1-linux-x64.zip .
-  '';
+  electron = {
+    build = fetchurl {
+      url = "https://github.com/electron/electron/releases/download/v${electron.version}/electron-v${electron.version}-linux-x64.zip";
+      sha256 = "sha256-cVj/KmkLOGumZePcbedB8MjnJAihbF6eo3Th3BEb8EI=";
+    };
+    version = "29.0.1";
+    zip = linkFarm "electron-zip-dir" [
+      {
+        name = "${electron.build.name}";
+        path = electron.build;
+      }
+    ];
+  };
+
+  src = stdenv.mkDerivation {
+    pname = "pmd-source";
+    inherit version;
+
+    src = fetchurl {
+      url = "https://github.com/ProtonMail/inbox-desktop/releases/download/v${version}/desktop-release-${version}.zip";
+      hash = "sha256-VVpX1gfPUIQKGkA6Eg9krJKvL8H8h+9TsctrSm5se5k=";
+    };
+
+    nativeBuildInputs = [ unzip ];
+
+    dontUnpack = true;
+    dontConfigure = true;
+    dontBuild = true;
+
+    installPhase = ''
+      unzip -d $out $src
+      cp ${./forge.config.ts} $out
+    '';
+  };
 
   mainProgram = "proton-mail";
   version = "1.0.2";
 
 in mkYarnPackage {
   pname = "protonmail-desktop";
-  inherit version;
-
-  src = fetchurl {
-    url = "https://github.com/ProtonMail/inbox-desktop/releases/download/v${version}/desktop-release-${version}.zip";
-    hash = lib.fakeHash;
-  };
+  inherit version src;
 
   nativeBuildInputs = [
-    electron
-    # fakeroot
-    makeWrapper
-    zip
-    unzip
     git
-
-    # nodePackages."@electron-forge/cli"
+    zip
   ];
 
   env = {
-    DEBUG = "electron-forge:electron-packager";
-    # ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
-    ELECTRON_OVERRIDE_DIST_PATH = "${electron}/bin/";
+    DEBUG = "*";
+    ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
+    electron_zip_dir = electron.zip;
   };
 
-  /*packageJSON = "$src/package.json";
-
-  offlineCache = fetchYarnDeps {
-    yarnLock = "$/yarn.lock";
-    hash = lib.fakeHash;
-  };
-
-  # yarnPreBuild = "";
-  # yarnPostBuild = "";*/
-
   buildPhase = ''
     # set -x
 
     pushd deps/proton-mail
     rm proton-mail
 
-    substituteInPlace forge.config.ts \
-      --replace-fail "@ELECTRON_ZIP@" "${electronZip}"
+    # substituteInPlace forge.config.ts \
+    #   --replace-fail "@ELECTRON_ZIP@" "${electron.zip}"
 
     popd
 
@@ -71,14 +77,14 @@ in mkYarnPackage {
     yarn --offline run package -a x64 -p linux
   '';
 
-  preFixup = ''
+  /*preFixup = ''
     makeWrapper ${lib.getExe electron} $out/bin/${mainProgram} \
       --add-flags $out/share/app.asar \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
       --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
       --set-default ELECTRON_IS_DEV 0 \
       --inherit-argv0
-  '';
+  '';*/
 
   meta = {
     description = "Desktop application for Mail and Calendar, made with Electron";
