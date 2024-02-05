From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] appium: init at 2.4.1
Date: Mon, 05 Feb 2024 10:47:07 +0000
Message-ID: <286471.patch.2cab3e220220@nixpkgs.nixlore.dev>
In-Reply-To: <286471@nixpkgs.nixlore.dev>
References: <286471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286471/commits/2cab3e22022065755f4895aa641b0eb432f24d52
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

appium-unwrapped: init at 2.4.1
---
 .../appium-unwrapped/Disable-writable.patch   | 22 ++++++++
 pkgs/by-name/ap/appium-unwrapped/package.nix  | 43 +++++++++++++++
 .../ap/appium/build-extensions-yaml.mjs       | 54 +++++++++++++++++++
 pkgs/by-name/ap/appium/package.nix            | 47 ++++++++++++++++
 pkgs/by-name/ap/appium/test.nix               | 54 +++++++++++++++++++
 5 files changed, 220 insertions(+)
 create mode 100644 pkgs/by-name/ap/appium-unwrapped/Disable-writable.patch
 create mode 100644 pkgs/by-name/ap/appium-unwrapped/package.nix
 create mode 100755 pkgs/by-name/ap/appium/build-extensions-yaml.mjs
 create mode 100644 pkgs/by-name/ap/appium/package.nix
 create mode 100644 pkgs/by-name/ap/appium/test.nix

diff --git a/pkgs/by-name/ap/appium-unwrapped/Disable-writable.patch b/pkgs/by-name/ap/appium-unwrapped/Disable-writable.patch
new file mode 100644
index 000000000000..97def2f7354b
--- /dev/null
+++ b/pkgs/by-name/ap/appium-unwrapped/Disable-writable.patch
@@ -0,0 +1,22 @@
+diff --git a/packages/appium/lib/main.js b/packages/appium/lib/main.js
+index 1da121801..66ce1e574 100755
+--- a/packages/appium/lib/main.js
++++ b/packages/appium/lib/main.js
+@@ -257,7 +257,7 @@ async function init(args) {
+     }
+ 
+     if (!serverArgs.noPermsCheck) {
+-      await requireDir(appiumHome, true, appiumHomeSourceName);
++      await requireDir(appiumHome, false, appiumHomeSourceName);
+     }
+ 
+     const appiumDriver = new AppiumDriver(
+@@ -277,7 +277,7 @@ async function init(args) {
+       appiumHome,
+     });
+   } else {
+-    await requireDir(appiumHome, true, appiumHomeSourceName);
++    await requireDir(appiumHome, false, appiumHomeSourceName);
+     if (isExtensionCommandArgs(preConfigArgs)) {
+       // if the user has requested the 'driver' CLI, don't run the normal server,
+       // but instead pass control to the driver CLI
diff --git a/pkgs/by-name/ap/appium-unwrapped/package.nix b/pkgs/by-name/ap/appium-unwrapped/package.nix
new file mode 100644
index 000000000000..0582e6fe945e
--- /dev/null
+++ b/pkgs/by-name/ap/appium-unwrapped/package.nix
@@ -0,0 +1,43 @@
+{ fetchFromGitHub, buildNpmPackage, yq-go, lib, nodejs, fetchpatch }:
+let
+  version = "2.4.1";
+in buildNpmPackage {
+  pname = "appium-unwrapped";
+  inherit version;
+
+  patches = [
+    # appium checks for a writable directory, this fails because the nix store is read-only
+    ./Disable-writable.patch
+    # Lockfile fix backport, remove when upstream has a working lockfile
+    (fetchpatch {
+      url = "https://github.com/NyCodeGHG/appium/commit/db713322d6d7c3de28a2f960f54e0e0b2bfab13c.patch";
+      hash = "sha256-v9fm/MryXxjJ0uAkt2/ZNiD3URvl6ImsuqopgMGWOuI=";
+    })
+  ];
+
+  src = fetchFromGitHub {
+    owner = "appium";
+    repo = "appium";
+    rev = "appium@${version}";
+    hash = "sha256-pJzrnhJRTpMgFOYuSiq7DuTBfNyFGcWw3yUOijY7mhw=";
+  };
+
+  npmDepsHash = "sha256-kTNnjpcYMkxJZ9jDhTYA+mJ7rbmGvo8qqr/OrN/E9vs=";
+
+  nativeBuildInputs = [ yq-go ];
+
+  npmFlags = [ "--ignore-scripts" ];
+
+  preConfigure = ''
+    yq -iPo json '. + {"bin": {"appium":"packages/appium/index.js"}}' ./package.json
+  '';
+
+  meta = {
+    homepage = "https://appium.io";
+    description = "Open-source automation framework that provides WebDriver-based automation possibilities for a wide range of different mobile, desktop and IoT platforms";
+    license = lib.licenses.asl20;
+    mainProgram = "appium";
+    maintainers = with lib.maintainers; [ marie ];
+    inherit (nodejs.meta) platforms;
+  };
+}
diff --git a/pkgs/by-name/ap/appium/build-extensions-yaml.mjs b/pkgs/by-name/ap/appium/build-extensions-yaml.mjs
new file mode 100755
index 000000000000..d4c57ebeff6e
--- /dev/null
+++ b/pkgs/by-name/ap/appium/build-extensions-yaml.mjs
@@ -0,0 +1,54 @@
+import process from 'node:process'
+import { readFileSync, realpathSync } from 'node:fs'
+import { join, resolve } from 'node:path';
+
+// Invoke with node build-extensions-yaml.mjs <drivers...>
+
+function readExtension(path) {
+    const resolvedPath = realpathSync(resolve(path))
+    const manifest = JSON.parse(readFileSync(join(resolvedPath, "package.json")));
+    return {
+        path: resolvedPath,
+        manifest
+    }
+}
+
+const extensions = process.argv.slice(2).map(readExtension);
+
+const extensionsManifest = {
+    drivers: {},
+    plugins: {},
+    schemaRev: 4,
+};
+
+for (const extension of extensions) {
+    const { driverName, pluginName } = extension.manifest.appium
+    if (!driverName && !pluginName) {
+        throw new Error("No driver or plugin name was found")
+    }
+    if (driverName) {
+        extensionsManifest.drivers[driverName] = {
+            pkgName: extension.manifest.name,
+            version: extension.manifest.version,
+            installType: "local",
+            installSpec: driverName,
+            installPath: extension.path,
+            appiumVersion: `^${extension.manifest.peerDependencies.appium}`,
+            ...extension.manifest.appium,
+            driverName: undefined,
+        }
+    }
+
+    if (pluginName) {
+        extensionsManifest.plugins[pluginName] = {
+            pkgName: extension.manifest.name,
+            version: extension.manifest.version,
+            installType: "local",
+            installSpec: pluginName,
+            installPath: extension.path,
+            appiumVersion: `^${extension.manifest.peerDependencies.appium}`,
+        }
+    }
+}
+
+console.log(JSON.stringify(extensionsManifest))
diff --git a/pkgs/by-name/ap/appium/package.nix b/pkgs/by-name/ap/appium/package.nix
new file mode 100644
index 000000000000..7f819b26c3a7
--- /dev/null
+++ b/pkgs/by-name/ap/appium/package.nix
@@ -0,0 +1,47 @@
+{ appium-unwrapped
+, nodePackages
+, stdenvNoCC
+, nodejs
+, makeWrapper
+, yq-go
+, lib
+  # default to the 2 most used drivers
+, drivers ? with nodePackages; [ appium-uiautomator2-driver appium-xcuitest-driver ]
+, plugins ? []
+, callPackage
+}:
+let
+  allExtensions = drivers ++ plugins;
+  extPath = ext: "${ext}/lib/node_modules/${ext.packageName}";
+  extensionPaths = map extPath allExtensions;
+in
+stdenvNoCC.mkDerivation {
+  pname = "appium";
+  inherit (appium-unwrapped) version;
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontPatch = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [ makeWrapper nodejs ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/node_modules/.cache/appium
+
+    # appium stores a "registry" of the installed drivers & plugins in $APPIUM_HOME/node_modules/.cache/appium/extensions.yaml
+    # It would be prettier to let appium generate that file during build, but thats currently not really possible
+    node ${./build-extensions-yaml.mjs} ${lib.concatStringsSep " " extensionPaths} > $out/node_modules/.cache/appium/extensions.yaml
+
+    makeWrapper ${appium-unwrapped}/bin/appium $out/bin/appium \
+      --set APPIUM_HOME $out
+
+    runHook postInstall
+  '';
+
+  passthru.tests.ensure-drivers = callPackage ./test.nix {};
+
+  inherit (appium-unwrapped) meta;
+}
diff --git a/pkgs/by-name/ap/appium/test.nix b/pkgs/by-name/ap/appium/test.nix
new file mode 100644
index 000000000000..beb08293c32e
--- /dev/null
+++ b/pkgs/by-name/ap/appium/test.nix
@@ -0,0 +1,54 @@
+{ runCommand, appium, gnugrep, nodePackages, yq-go }:
+let
+  inherit (appium) pname version;
+  inherit (nodePackages)
+    appium-chromium-driver
+    appium-espresso-driver
+    appium-geckodriver
+    appium-mac2-driver
+    appium-safari-driver
+    appium-uiautomator2-driver
+    appium-xcuitest-driver;
+  appium-with-drivers = appium.override {
+    drivers = [
+      appium-chromium-driver
+      appium-espresso-driver
+      appium-geckodriver
+      appium-mac2-driver
+      appium-safari-driver
+      appium-uiautomator2-driver
+      appium-xcuitest-driver
+    ];
+  };
+in
+runCommand "${pname}-tests" { }
+''
+${appium-with-drivers}/bin/appium driver list --json > $out
+echo Checking for chromium driver
+${yq-go}/bin/yq '.chromium.installed' $out | grep true
+${yq-go}/bin/yq '.chromium.version' $out | grep '${appium-chromium-driver.version}'
+
+echo Checking for espresso driver
+${yq-go}/bin/yq '.espresso.installed' $out | grep true
+${yq-go}/bin/yq '.espresso.version' $out | grep '${appium-espresso-driver.version}'
+
+echo Checking for geckodriver driver
+${yq-go}/bin/yq '.gecko.installed' $out | grep true
+${yq-go}/bin/yq '.gecko.version' $out | grep '${appium-geckodriver.version}'
+
+echo Checking for mac2 driver
+${yq-go}/bin/yq '.mac2.installed' $out | grep true
+${yq-go}/bin/yq '.mac2.version' $out | grep '${appium-mac2-driver.version}'
+
+echo Checking for safari driver
+${yq-go}/bin/yq '.safari.installed' $out | grep true
+${yq-go}/bin/yq '.safari.version' $out | grep '${appium-safari-driver.version}'
+
+echo Checking for uiautomator2 driver
+${yq-go}/bin/yq '.uiautomator2.installed' $out | grep true
+${yq-go}/bin/yq '.uiautomator2.version' $out | grep '${appium-uiautomator2-driver.version}'
+
+echo Checking for xcuitest driver
+${yq-go}/bin/yq '.xcuitest.installed' $out | grep true
+${yq-go}/bin/yq '.xcuitest.version' $out | grep '${appium-xcuitest-driver.version}'
+''
