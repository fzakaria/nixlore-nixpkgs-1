From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itch: build from source
Date: Sat, 14 Dec 2024 16:34:38 +0000
Message-ID: <365210.patch.73b4009e7723@nixpkgs.nixlore.dev>
In-Reply-To: <365210@nixpkgs.nixlore.dev>
References: <365210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365210/commits/73b4009e7723f0ab7ebff883fc3b2b7e4afe7311
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

electron-packager was a *pain* to figure out.
Please don't subject me to this ever again.
---
 pkgs/by-name/it/itch/package.nix              | 142 +++++++++++++-----
 .../by-name/it/itch/patch-build-scripts.patch |  69 +++++++++
 2 files changed, 172 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/it/itch/patch-build-scripts.patch

diff --git a/pkgs/by-name/it/itch/package.nix b/pkgs/by-name/it/itch/package.nix
index 5ce46f34f1d8..5b7be4514f65 100644
--- a/pkgs/by-name/it/itch/package.nix
+++ b/pkgs/by-name/it/itch/package.nix
@@ -1,51 +1,105 @@
 {
   lib,
   stdenvNoCC,
-  fetchzip,
   fetchFromGitHub,
+  fetchNpmDeps,
+  fetchzip,
   butler,
-  electron,
+  replaceVars,
+  runCommand,
+  makeDesktopItem,
+
+  nodejs,
+  npmHooks,
   steam-run,
-  makeWrapper,
+  electron,
+  makeBinaryWrapper,
   copyDesktopItems,
-  makeDesktopItem,
-}:
+  zip,
 
+  nix-update-script,
+}:
 let
-  version = "26.1.9";
-
   itch-setup = fetchzip {
-    url = "https://broth.itch.ovh/itch-setup/linux-amd64/1.26.0/itch-setup.zip";
+    url = "https://broth.itch.ovh/itch-setup/linux-amd64/1.27.0/itch-setup.zip";
     stripRoot = false;
-    hash = "sha256-5MP6X33Jfu97o5R1n6Og64Bv4ZMxVM0A8lXeQug+bNA=";
+    hash = "sha256-k2/+ZcToWpjAR8bTHLy13EvJvJNH81CotZ1y6+FnXFU=";
   };
 
-  sparseCheckout = "/release/images/itch-icons";
-  icons =
-    fetchFromGitHub {
-      owner = "itchio";
-      repo = "itch";
-      rev = "v${version}";
-      hash = "sha256-jugg+hdP0y0OkFhdQuEI9neWDuNf2p3+DQuwxe09Zck=";
-      sparseCheckout = [ sparseCheckout ];
-    }
-    + sparseCheckout;
+  # See release/common.js
+  arches = {
+    "x86_64" = {
+      electron = "x64";
+      itch = "amd64";
+    };
+    "i686" = {
+      electron = "ia32";
+      itch = "386";
+    };
+  };
+
+  os = stdenvNoCC.hostPlatform.parsed.kernel.name;
+  arch = arches.${stdenvNoCC.hostPlatform.parsed.cpu.name};
+  outDir = "artifacts/${os}-${arch.itch}";
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "itch";
-  inherit version;
+  version = "26.1.9";
 
-  src = fetchzip {
-    url = "https://broth.itch.ovh/itch/linux-amd64/${finalAttrs.version}/archive/default#.zip";
-    stripRoot = false;
-    hash = "sha256-4k6afBgOKGs7rzXAtIBpmuQeeT/Va8/0bZgNYjuJhgI=";
+  src = fetchFromGitHub {
+    owner = "itchio";
+    repo = "itch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+fjgQDQKeHLGqVKSAgort8fJ2laAKfHkpKAKeQcte4Y=";
+  };
+
+  patches = [
+    (replaceVars ./patch-build-scripts.patch {
+      electronVersion = electron.version;
+
+      # For some reason, electron-packager only allows one to skip downloading Electron
+      # if and only if `electronZipDir` is set to a directory containing a zip file
+      # named `electron-v${electron.version}-${os}-${arch}.zip`. I don't know why,
+      # though it seems unavoidable.
+      electronZipDir = runCommand "electron-zip-dir" { nativeBuildInputs = [ zip ]; } ''
+        cp -r ${electron.dist} electron-dist
+        (cd electron-dist; zip -0Xqr ../electron-v${electron.version}-${os}-${arch.electron}.zip *)
+        install -D *.zip -t $out
+      '';
+    })
+  ];
+
+  npmDeps = fetchNpmDeps {
+    pname = "itch-npm-deps";
+    inherit (finalAttrs) version src;
+    hash = "sha256-mSPoXdKogE+mX6efjW8VcKYwtiXEkKJ00YznsR9jtfs=";
   };
 
   nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
     copyDesktopItems
-    makeWrapper
+    makeBinaryWrapper
   ];
 
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = true;
+    # For proper version identification
+    CI_COMMIT_TAG = finalAttrs.src.tag;
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    # TODO: figure out why electron-packager fails to create this itself
+    mkdir -p build/${finalAttrs.src.tag}/${os}-${arch.electron}-template/{locales,resources}/
+
+    node release/build.js --os ${os} --arch ${arch.itch}
+    node release/package.js --os ${os} --arch ${arch.itch}
+
+    runHook postBuild
+  '';
+
   desktopItems = [
     (makeDesktopItem {
       name = "itch";
@@ -62,19 +116,18 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     })
   ];
 
-  # As taken from https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=itch-bin
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin $out/share/itch/resources/app
-    cp -r resources/app "$out/share/itch/resources/"
+    mkdir -p $out/share/itch
 
-    install -Dm644 LICENSE -t "$out/share/licenses/$pkgname/"
-    install -Dm644 LICENSES.chromium.html -t "$out/share/licenses/$pkgname/"
+    cp -r ${outDir}/{locales,resources{,.pak}} -t $out/share/itch
+    install -Dm644 ${outDir}/LICENSE -t $out/share/licenses/itch
+    install -Dm644 ${outDir}/LICENSES.chromium.html -t $out/share/licenses/itch
 
-    for icon in ${icons}/icon*.png
+    for icon in release/images/itch-icons/icon*.png
     do
-      iconsize="''${icon#${icons}/icon}"
+      iconsize="''${icon#release/images/itch-icons/icon}"
       iconsize="''${iconsize%.png}"
       icondir="$out/share/icons/hicolor/''${iconsize}x''${iconsize}/apps/"
       install -Dm644 "$icon" "$icondir/itch.png"
@@ -84,22 +137,33 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   postFixup = ''
-    makeWrapper ${steam-run}/bin/steam-run $out/bin/itch \
-      --add-flags ${electron}/bin/electron \
-      --add-flags $out/share/itch/resources/app \
+    makeWrapper ${lib.getExe steam-run} $out/bin/itch \
+      --add-flags ${lib.getExe electron} \
+      --add-flags "$out/share/itch/resources/app.asar" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
       --set BROTH_USE_LOCAL butler,itch-setup \
-      --prefix PATH : ${butler}/bin/:${itch-setup}
+      --prefix PATH : ${butler}/bin:${itch-setup}
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Best way to play itch.io games";
     homepage = "https://github.com/itchio/itch";
-    changelog = "https://github.com/itchio/itch/releases/tag/v${version}-canary";
+    changelog = "https://github.com/itchio/itch/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
+    # https://itchio.itch.io/itch only provides up-to-date binaries for these platforms
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+      "x86_64-windows"
+      "i686-windows"
+    ];
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
-    maintainers = with lib.maintainers; [ pasqui23 ];
+    maintainers = with lib.maintainers; [
+      pasqui23
+      pluiedev
+    ];
     mainProgram = "itch";
   };
 })
diff --git a/pkgs/by-name/it/itch/patch-build-scripts.patch b/pkgs/by-name/it/itch/patch-build-scripts.patch
new file mode 100644
index 000000000000..06a1185d7d6b
--- /dev/null
+++ b/pkgs/by-name/it/itch/patch-build-scripts.patch
@@ -0,0 +1,69 @@
+diff --git a/release/packaging/build.js b/release/packaging/build.js
+index 2315cfa..3c43f4b 100644
+--- a/release/packaging/build.js
++++ b/release/packaging/build.js
+@@ -44,7 +44,6 @@ async function build(cx) {
+     // TODO: legacy-peer-deps is used here due to react-json-inspector having
+     // dependencies set incorrectly locked to old version of react. In the future we should remove it
+     // this flag was added for npm 7 support
+-    $(`npm install --no-save --legacy-peer-deps ${externals.join(" ")}`);
+   });
+ }
+ 
+diff --git a/release/packaging/context.js b/release/packaging/context.js
+index 965b9ca..0a3aa99 100644
+--- a/release/packaging/context.js
++++ b/release/packaging/context.js
+@@ -105,9 +105,7 @@ async function parseContext() {
+     os === "darwin" ? `./${appName}.app/Contents/MacOS` : ".";
+ 
+   const iconsPath = ospath.join("release", "images", `${appName}-icons`);
+-  const electronVersion = JSON.parse(
+-    readFileSync("package.json", { encoding: "utf-8" })
+-  ).devDependencies.electron.replace(/^\^/, "");
++  const electronVersion = "@electronVersion@";
+ 
+   console.log(`| ${chalk.green(appName)} for ${chalk.green(os)}-${chalk.green(arch)}, Electron ${chalk.blue(electronVersion)}, code signing (${shouldSign ? chalk.green("enabled") : chalk.magenta("disabled")})`);
+ 
+diff --git a/release/packaging/do-package.js b/release/packaging/do-package.js
+index e345be6..53389ef 100644
+--- a/release/packaging/do-package.js
++++ b/release/packaging/do-package.js
+@@ -35,9 +35,11 @@ async function doPackage(cx) {
+     appVersion,
+     buildVersion: appVersion,
+     appCopyright: "MIT license, (c) itch corp.",
+-    asar: false,
++    asar: true,
+     overwrite: true,
+     out: outDir,
++    electronZipDir: '@electronZipDir@',
++    tmpdir: false,
+     ...getElectronOptions(cx),
+   };
+ 
+diff --git a/release/packaging/test.js b/release/packaging/test.js
+index d467dd8..451c553 100644
+--- a/release/packaging/test.js
++++ b/release/packaging/test.js
+@@ -9,7 +9,6 @@ const ospath = require("path");
+  */
+ async function test(cx) {
+   await cd("integration-tests", async () => {
+-    $(`go build -o runner -v`);
+   });
+   process.env.ELECTRON_DISABLE_SANDBOX = "1";
+ 
+diff --git a/src/main/broth/formulas.ts b/src/main/broth/formulas.ts
+index f43f174..59adde1 100644
+--- a/src/main/broth/formulas.ts
++++ b/src/main/broth/formulas.ts
+@@ -63,6 +63,7 @@ describeFormula("butler", {
+  * https://github.com/itchio/itch-setup
+  */
+ describeFormula("itch-setup", {
++  requiredAtStartup: false,
+   sanityCheck: async (ctx, logger, versionPrefix) => {
+     await spawn({
+       ctx,
+ 
