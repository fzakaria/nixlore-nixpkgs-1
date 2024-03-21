From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] WIP: source build
Date: Thu, 21 Mar 2024 20:34:42 +0000
Message-ID: <297822.patch.0890e4c87f6b@nixpkgs.nixlore.dev>
In-Reply-To: <297822@nixpkgs.nixlore.dev>
References: <297822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297822/commits/0890e4c87f6b852e54e53e38123d9c2571b6999d
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/protonmail-desktop/forge.config.ts     | 166 ++++++++++++++++++
 .../by-name/pr/protonmail-desktop/package.nix |  83 ++++++---
 2 files changed, 228 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/by-name/pr/protonmail-desktop/forge.config.ts

diff --git a/pkgs/by-name/pr/protonmail-desktop/forge.config.ts b/pkgs/by-name/pr/protonmail-desktop/forge.config.ts
new file mode 100644
index 000000000000..e567e872cd99
--- /dev/null
+++ b/pkgs/by-name/pr/protonmail-desktop/forge.config.ts
@@ -0,0 +1,166 @@
+require("dotenv").config();
+
+import { AutoUnpackNativesPlugin } from "@electron-forge/plugin-auto-unpack-natives";
+import { FusesPlugin } from "@electron-forge/plugin-fuses";
+import { WebpackPlugin } from "@electron-forge/plugin-webpack";
+import type { ForgeConfig } from "@electron-forge/shared-types";
+import { getAppTransportSecuity, getExtraResource, getIco, getIcon, getName, isBetaRelease } from "./src/utils/config";
+
+import { FuseV1Options, FuseVersion } from "@electron/fuses";
+import { mainConfig } from "./webpack.main.config";
+import { rendererConfig } from "./webpack.renderer.config";
+
+let currentArch = "";
+const config: ForgeConfig = {
+    hooks: {
+        generateAssets: async (_x, _y, arch) => {
+            if (arch === "all") {
+                currentArch = "universal";
+                return;
+            }
+            currentArch = arch;
+        },
+    },
+    packagerConfig: {
+        electronZipDir: "@ELECTRON_ZIP@",
+        icon: `${__dirname}/assets/icons/${getIcon()}`,
+        asar: true,
+        name: getName(),
+        executableName: getName(),
+        extraResource: getExtraResource(),
+        // Required for macOS mailto protocol
+        protocols: [
+            {
+                name: "mailto",
+                schemes: ["mailto"],
+            },
+        ],
+        // Change category type of the application on macOS
+        appCategoryType: "public.app-category.productivity",
+        appBundleId: "ch.protonmail.desktop",
+        osxSign: {},
+        osxNotarize: {
+            appleId: process.env.APPLE_ID!,
+            appleIdPassword: process.env.APPLE_PASSWORD!,
+            teamId: process.env.APPLE_TEAM_ID!,
+        },
+        extendInfo: {
+            ...getAppTransportSecuity(),
+        },
+    },
+    rebuildConfig: {},
+    makers: [
+        {
+            name: "@electron-forge/maker-squirrel",
+            config: {
+                name: "proton_mail", // Avoids clash with ProtonMail folder used by Bridge in appData
+                iconUrl: `${__dirname}/assets/icons/${getIco()}`,
+                setupIcon: `${__dirname}/assets/icons/${getIco()}`,
+                loadingGif: `${__dirname}/assets/windows/install-spinner.gif`,
+                signWithParams: `/a /d "Proton Mail Desktop" /t "http://timestamp.sectigo.com" /fd SHA256`,
+            },
+        },
+        {
+            name: "@electron-forge/maker-dmg",
+            config: {
+                background: `${__dirname}/assets/macos/background.png`,
+                icon: `${__dirname}/assets/macos/volume.icns`,
+                contents: () => {
+                    return [
+                        {
+                            x: 229,
+                            y: 250,
+                            type: "file",
+                            path: `${process.cwd()}/out/${getName()}-darwin-${currentArch}/${getName()}.app`,
+                        },
+                        { x: 429, y: 250, type: "link", path: "/Applications" },
+                    ];
+                },
+                additionalDMGOptions: {
+                    window: {
+                        size: {
+                            width: 658,
+                            height: 490,
+                        },
+                    },
+                },
+            },
+        },
+        {
+            name: "@electron-forge/maker-rpm",
+            config: {
+                options: {
+                    bin: getName(),
+                    icon: `${__dirname}/assets/linux/${getIcon()}.svg`,
+                    homepage: "https://proton.me/",
+                    categories: ["Utility"],
+                    mimeType: ["x-scheme-handler/mailto"],
+                },
+            },
+        },
+        {
+            name: "@electron-forge/maker-deb",
+            config: {
+                options: {
+                    bin: getName(),
+                    icon: `${__dirname}/assets/linux/${getIcon()}.svg`,
+                    maintainer: "Proton",
+                    homepage: "https://proton.me/",
+                    categories: ["Utility"],
+                    mimeType: ["x-scheme-handler/mailto"],
+                },
+            },
+        },
+        {
+            name: "@electron-forge/maker-zip",
+            platforms: ["win32", "darwin", "linux"],
+            config: {},
+        },
+    ],
+    publishers: [
+        {
+            name: "@electron-forge/publisher-github",
+            config: {
+                prerelase: isBetaRelease,
+                repository: {
+                    owner: "ProtonMail",
+                    name: "inbox-desktop",
+                },
+            },
+        },
+    ],
+    plugins: [
+        new AutoUnpackNativesPlugin({}),
+        new WebpackPlugin({
+            mainConfig,
+            renderer: {
+                config: rendererConfig,
+                entryPoints: [
+                    {
+                        html: "./src/index.html",
+                        js: "./src/renderer.ts",
+                        name: "main_window",
+                        preload: {
+                            js: "./src/preload.ts",
+                        },
+                    },
+                ],
+            },
+        }),
+        new FusesPlugin({
+            version: FuseVersion.V1,
+            // Disables ELECTRON_RUN_AS_NODE
+            [FuseV1Options.RunAsNode]: false,
+            // Disables the NODE_OPTIONS environment variable
+            [FuseV1Options.EnableNodeOptionsEnvironmentVariable]: false,
+            // Disables the --inspect and --inspect-brk family of CLI options
+            [FuseV1Options.EnableNodeCliInspectArguments]: false,
+            // Enables validation of the app.asar archive on macOS
+            [FuseV1Options.EnableEmbeddedAsarIntegrityValidation]: true,
+            // Enforces that Electron will only load your app from "app.asar" instead of its normal search paths
+            [FuseV1Options.OnlyLoadAppFromAsar]: true,
+        }),
+    ],
+};
+
+export default config;
diff --git a/pkgs/by-name/pr/protonmail-desktop/package.nix b/pkgs/by-name/pr/protonmail-desktop/package.nix
index fce6e7bef53e..2bf8c8a5d237 100644
--- a/pkgs/by-name/pr/protonmail-desktop/package.nix
+++ b/pkgs/by-name/pr/protonmail-desktop/package.nix
@@ -1,33 +1,74 @@
 { lib
-, stdenv
+, mkYarnPackage
 , fetchurl
 , makeWrapper
-, dpkg
 , electron
-}:
+, zip
+, unzip
+, runCommandNoCC
+, git
+}: let
+  electronZip = runCommandNoCC "electronZip-${electron.version}" { buildInputs = [ electron zip ]; }
+  ''
+    cp -r ${electron}/libexec/electron/ .
+    chmod -R 777 .
+    mkdir -p $out
+    zip -r $out/electron-v29.0.1-linux-x64.zip .
+  '';
 
-let
   mainProgram = "proton-mail";
-in stdenv.mkDerivation rec {
-  pname = "protonmail-desktop";
   version = "1.0.2";
 
+in mkYarnPackage {
+  pname = "protonmail-desktop";
+  inherit version;
+
   src = fetchurl {
-    url = "https://github.com/ProtonMail/inbox-desktop/releases/download/v${version}/proton-mail_${version}_amd64.deb";
-    hash = "sha256-c+0iFBpcg+t983oOttPokA5sLGsIQFIsC+GbsVY6hmI=";
+    url = "https://github.com/ProtonMail/inbox-desktop/releases/download/v${version}/desktop-release-${version}.zip";
+    hash = lib.fakeHash;
   };
 
-  dontConfigure = true;
-  dontBuild = true;
+  nativeBuildInputs = [
+    electron
+    # fakeroot
+    makeWrapper
+    zip
+    unzip
+    git
 
-  nativeBuildInputs = [ dpkg makeWrapper ];
+    # nodePackages."@electron-forge/cli"
+  ];
 
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out
-    cp -r usr/share/ $out/
-    cp -r usr/lib/proton-mail/resources/app.asar $out/share/
-    runHook postInstall
+  env = {
+    DEBUG = "electron-forge:electron-packager";
+    # ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
+    ELECTRON_OVERRIDE_DIST_PATH = "${electron}/bin/";
+  };
+
+  /*packageJSON = "$src/package.json";
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = "$/yarn.lock";
+    hash = lib.fakeHash;
+  };
+
+  # yarnPreBuild = "";
+  # yarnPostBuild = "";*/
+
+  buildPhase = ''
+    # set -x
+
+    pushd deps/proton-mail
+    rm proton-mail
+
+    substituteInPlace forge.config.ts \
+      --replace-fail "@ELECTRON_ZIP@" "${electronZip}"
+
+    popd
+
+    export HOME=$(mktemp -d)
+    # ./node_modules/.bin/electron-forge package -a x64 -p linux
+    yarn --offline run package -a x64 -p linux
   '';
 
   preFixup = ''
@@ -39,13 +80,13 @@ in stdenv.mkDerivation rec {
       --inherit-argv0
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Desktop application for Mail and Calendar, made with Electron";
     homepage = "https://github.com/ProtonMail/inbox-desktop";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ rsniezek sebtm ];
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ rsniezek sebtm ];
     platforms = [ "x86_64-linux" ];
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     inherit mainProgram;
   };
 }
