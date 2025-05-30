From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gauge{,-unwrapped,Plugins}: move to by-name
Date: Fri, 30 May 2025 08:25:57 +0000
Message-ID: <412282.patch.6153a3da920e@nixpkgs.nixlore.dev>
In-Reply-To: <412282@nixpkgs.nixlore.dev>
References: <412282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412282/commits/6153a3da920e3351e08bdf17e0afb87996a22abd
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ga/gauge-unwrapped/nix-check.patch        |  50 +++++++
 pkgs/by-name/ga/gauge-unwrapped/package.nix   |  41 ++++++
 pkgs/by-name/ga/gauge/package.nix             |  72 ++++++++++
 pkgs/by-name/ga/gauge/plugins/default.nix     |  19 +++
 .../by-name/ga/gauge/plugins/dotnet/data.json |   5 +
 .../ga/gauge/plugins/dotnet/default.nix       |  26 ++++
 pkgs/by-name/ga/gauge/plugins/go/data.json    |  15 +++
 pkgs/by-name/ga/gauge/plugins/go/default.nix  |  24 ++++
 .../ga/gauge/plugins/html-report/data.json    |  19 +++
 .../ga/gauge/plugins/html-report/default.nix  |  25 ++++
 pkgs/by-name/ga/gauge/plugins/java/data.json  |  19 +++
 .../by-name/ga/gauge/plugins/java/default.nix |  30 +++++
 pkgs/by-name/ga/gauge/plugins/js/default.nix  |  43 ++++++
 .../ga/gauge/plugins/make-gauge-plugin.nix    | 126 ++++++++++++++++++
 pkgs/by-name/ga/gauge/plugins/ruby/data.json  |  19 +++
 .../by-name/ga/gauge/plugins/ruby/default.nix |  25 ++++
 .../ga/gauge/plugins/screenshot/data.json     |  19 +++
 .../ga/gauge/plugins/screenshot/default.nix   |  25 ++++
 .../ga/gauge/plugins/test-gauge-plugins.nix   |  35 +++++
 .../ga/gauge/plugins/xml-report/data.json     |  19 +++
 .../ga/gauge/plugins/xml-report/default.nix   |  25 ++++
 pkgs/development/tools/gauge/default.nix      |  41 ------
 pkgs/development/tools/gauge/nix-check.patch  |  50 -------
 .../tools/gauge/plugins/default.nix           |  19 ---
 .../tools/gauge/plugins/dotnet/data.json      |   5 -
 .../tools/gauge/plugins/dotnet/default.nix    |  26 ----
 .../tools/gauge/plugins/go/data.json          |  15 ---
 .../tools/gauge/plugins/go/default.nix        |  24 ----
 .../tools/gauge/plugins/html-report/data.json |  19 ---
 .../gauge/plugins/html-report/default.nix     |  25 ----
 .../tools/gauge/plugins/java/data.json        |  19 ---
 .../tools/gauge/plugins/java/default.nix      |  30 -----
 .../tools/gauge/plugins/js/default.nix        |  43 ------
 .../tools/gauge/plugins/make-gauge-plugin.nix | 126 ------------------
 .../tools/gauge/plugins/ruby/data.json        |  19 ---
 .../tools/gauge/plugins/ruby/default.nix      |  25 ----
 .../tools/gauge/plugins/screenshot/data.json  |  19 ---
 .../gauge/plugins/screenshot/default.nix      |  25 ----
 .../gauge/plugins/test-gauge-plugins.nix      |  35 -----
 .../tools/gauge/plugins/xml-report/data.json  |  19 ---
 .../gauge/plugins/xml-report/default.nix      |  25 ----
 pkgs/development/tools/gauge/wrapper.nix      |  73 ----------
 pkgs/top-level/all-packages.nix               |   4 +-
 43 files changed, 682 insertions(+), 685 deletions(-)
 create mode 100644 pkgs/by-name/ga/gauge-unwrapped/nix-check.patch
 create mode 100644 pkgs/by-name/ga/gauge-unwrapped/package.nix
 create mode 100644 pkgs/by-name/ga/gauge/package.nix
 create mode 100644 pkgs/by-name/ga/gauge/plugins/default.nix
 create mode 100644 pkgs/by-name/ga/gauge/plugins/dotnet/data.json
 create mode 100644 pkgs/by-name/ga/gauge/plugins/dotnet/default.nix
 create mode 100644 pkgs/by-name/ga/gauge/plugins/go/data.json
 create mode 100644 pkgs/by-name/ga/gauge/plugins/go/default.nix
 create mode 100644 pkgs/by-name/ga/gauge/plugins/html-report/data.json
 create mode 100644 pkgs/by-name/ga/gauge/plugins/html-report/default.nix
 create mode 100644 pkgs/by-name/ga/gauge/plugins/java/data.json
 create mode 100644 pkgs/by-name/ga/gauge/plugins/java/default.nix
 create mode 100644 pkgs/by-name/ga/gauge/plugins/js/default.nix
 create mode 100644 pkgs/by-name/ga/gauge/plugins/make-gauge-plugin.nix
 create mode 100644 pkgs/by-name/ga/gauge/plugins/ruby/data.json
 create mode 100644 pkgs/by-name/ga/gauge/plugins/ruby/default.nix
 create mode 100644 pkgs/by-name/ga/gauge/plugins/screenshot/data.json
 create mode 100644 pkgs/by-name/ga/gauge/plugins/screenshot/default.nix
 create mode 100644 pkgs/by-name/ga/gauge/plugins/test-gauge-plugins.nix
 create mode 100644 pkgs/by-name/ga/gauge/plugins/xml-report/data.json
 create mode 100644 pkgs/by-name/ga/gauge/plugins/xml-report/default.nix
 delete mode 100644 pkgs/development/tools/gauge/default.nix
 delete mode 100644 pkgs/development/tools/gauge/nix-check.patch
 delete mode 100644 pkgs/development/tools/gauge/plugins/default.nix
 delete mode 100644 pkgs/development/tools/gauge/plugins/dotnet/data.json
 delete mode 100644 pkgs/development/tools/gauge/plugins/dotnet/default.nix
 delete mode 100644 pkgs/development/tools/gauge/plugins/go/data.json
 delete mode 100644 pkgs/development/tools/gauge/plugins/go/default.nix
 delete mode 100644 pkgs/development/tools/gauge/plugins/html-report/data.json
 delete mode 100644 pkgs/development/tools/gauge/plugins/html-report/default.nix
 delete mode 100644 pkgs/development/tools/gauge/plugins/java/data.json
 delete mode 100644 pkgs/development/tools/gauge/plugins/java/default.nix
 delete mode 100644 pkgs/development/tools/gauge/plugins/js/default.nix
 delete mode 100644 pkgs/development/tools/gauge/plugins/make-gauge-plugin.nix
 delete mode 100644 pkgs/development/tools/gauge/plugins/ruby/data.json
 delete mode 100644 pkgs/development/tools/gauge/plugins/ruby/default.nix
 delete mode 100644 pkgs/development/tools/gauge/plugins/screenshot/data.json
 delete mode 100644 pkgs/development/tools/gauge/plugins/screenshot/default.nix
 delete mode 100644 pkgs/development/tools/gauge/plugins/test-gauge-plugins.nix
 delete mode 100644 pkgs/development/tools/gauge/plugins/xml-report/data.json
 delete mode 100644 pkgs/development/tools/gauge/plugins/xml-report/default.nix
 delete mode 100644 pkgs/development/tools/gauge/wrapper.nix

diff --git a/pkgs/by-name/ga/gauge-unwrapped/nix-check.patch b/pkgs/by-name/ga/gauge-unwrapped/nix-check.patch
new file mode 100644
index 000000000000..37aec8a51b62
--- /dev/null
+++ b/pkgs/by-name/ga/gauge-unwrapped/nix-check.patch
@@ -0,0 +1,50 @@
+diff --git a/plugin/install/install.go b/plugin/install/install.go
+index 60c61550..d7573c2d 100644
+--- a/plugin/install/install.go
++++ b/plugin/install/install.go
+@@ -151,6 +151,7 @@ func isOSCompatible(zipfile string) bool {
+ 
+ // InstallPluginFromZipFile installs plugin from given zip file
+ func InstallPluginFromZipFile(zipFile string, pluginName string) InstallResult {
++	CheckForNixStore(fmt.Sprintf("Tried to install the plugin `%s`.", pluginName))
+ 	if !isPlatformIndependent(zipFile) && !isOSCompatible(zipFile) {
+ 		err := fmt.Errorf("provided plugin is not compatible with OS %s %s", runtime.GOOS, runtime.GOARCH)
+ 		return installError(err)
+@@ -314,6 +315,7 @@ func runPlatformCommands(commands platformSpecificCommand, workingDir string) er
+ // UninstallPlugin uninstall the given plugin of the given uninstallVersion
+ // If uninstallVersion is not specified, it uninstalls all the versions of given plugin
+ func UninstallPlugin(pluginName string, uninstallVersion string) {
++	CheckForNixStore(fmt.Sprintf("Tried to uninstall the plugin `%s`.", pluginName))
+ 	pluginsHome, err := common.GetPrimaryPluginsInstallDir()
+ 	if err != nil {
+ 		logger.Fatalf(true, "Failed to uninstall plugin %s. %s", pluginName, err.Error())
+@@ -518,6 +520,7 @@ func AllPlugins(silent, languageOnly bool) {
+ 
+ // UpdatePlugins updates all the currently installed plugins to its latest version
+ func UpdatePlugins(silent bool) {
++	CheckForNixStore("Tried to update plugins")
+ 	var failedPlugin []string
+ 	pluginInfos, err := pluginInfo.GetPluginsInfo()
+ 	if err != nil {
+@@ -673,3 +676,21 @@ func AddPluginToProject(pluginName string) error {
+ 	logger.Infof(true, "Plugin %s was successfully added to the project\n", pluginName)
+ 	return nil
+ }
++
++func CheckForNixStore(message string) error {
++	installDir, err := common.GetPrimaryPluginsInstallDir()
++	if err != nil {
++		return err
++	}
++	if strings.HasPrefix(installDir, "/nix/store") {
++
++		// check if we're installing in the sandbox
++		if os.Getenv("NIX_GAUGE_IN_SANDBOX") == "true" {
++			return nil
++		}
++		logger.Errorf(true, "%s\ngauge is installed with nix.\nPlease install plugins using nix or use the `gauge-unwrapped` package.", message)
++		os.Exit(1)
++
++	}
++	return nil
++}
diff --git a/pkgs/by-name/ga/gauge-unwrapped/package.nix b/pkgs/by-name/ga/gauge-unwrapped/package.nix
new file mode 100644
index 000000000000..814c75ee3971
--- /dev/null
+++ b/pkgs/by-name/ga/gauge-unwrapped/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "gauge";
+  version = "1.6.17";
+
+  patches = [
+    # adds a check which adds an error message when trying to
+    # install plugins imperatively when using the wrapper
+    ./nix-check.patch
+  ];
+
+  src = fetchFromGitHub {
+    owner = "getgauge";
+    repo = "gauge";
+    tag = "v${version}";
+    hash = "sha256-2ThnmniL2YQKBBKlBPNdO/xkHTj1JFQ0xZ5mFAjwRMg=";
+  };
+
+  vendorHash = "sha256-bOsuFGxYTxQ2qju4JsXFsk8/SrDxo5/PthwuLZSMfsI=";
+
+  excludedPackages = [
+    "build"
+    "man"
+  ];
+
+  meta = with lib; {
+    description = "Light weight cross-platform test automation";
+    mainProgram = "gauge";
+    homepage = "https://gauge.org";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      vdemeester
+      marie
+    ];
+  };
+}
diff --git a/pkgs/by-name/ga/gauge/package.nix b/pkgs/by-name/ga/gauge/package.nix
new file mode 100644
index 000000000000..cbc37f6d0a2f
--- /dev/null
+++ b/pkgs/by-name/ga/gauge/package.nix
@@ -0,0 +1,72 @@
+{
+  gauge-unwrapped,
+  gauge,
+  makeWrapper,
+  stdenvNoCC,
+  lib,
+  xorg,
+  gaugePlugins,
+  plugins ? [ ],
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "gauge-wrapped";
+  inherit (gauge-unwrapped) version;
+
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir -p $out{bin,/share/gauge/{plugins,config}}
+    export NIX_GAUGE_IN_SANDBOX=true
+    export GAUGE_HOME=$(mktemp -d)
+
+    # run gauge to create config files
+    cd $(mktemp -d)
+    gauge init js || true
+
+    mkdir -p "$out/share/gauge/config"
+    mv "$GAUGE_HOME"/config/{gauge,template}.properties "$out/share/gauge/config"
+
+    export GAUGE_HOME="$out/share/gauge"
+
+    ${lib.concatMapStringsSep "\n" (plugin: ''
+      for plugin in "$(ls ${plugin}/share/gauge-plugins)"; do
+        echo Installing gauge plugin $plugin
+        mkdir -p "$GAUGE_HOME/plugins/$plugin"
+        # Use lndir here
+        # gauge checks for a directory, which fails if it's a symlink
+        # It's easier to link this with lndir, than patching an upstream dependency
+        lndir "${plugin}/share/gauge-plugins/$plugin" "$GAUGE_HOME/plugins/$plugin"
+      done
+    '') plugins}
+
+    makeWrapper ${gauge-unwrapped}/bin/gauge $out/bin/gauge \
+      --set GAUGE_HOME "$GAUGE_HOME"
+  '';
+
+  nativeBuildInputs = [
+    gauge-unwrapped
+    makeWrapper
+    xorg.lndir
+  ];
+
+  passthru = {
+    withPlugins = f: gauge.override { plugins = f gaugePlugins; };
+    fromManifest =
+      path:
+      let
+        manifest = lib.importJSON path;
+        requiredPlugins = with manifest; [ Language ] ++ Plugins;
+        manifestPlugins =
+          plugins:
+          map (name: plugins.${name} or (throw "Gauge plugin ${name} is not available!")) requiredPlugins;
+      in
+      gauge.withPlugins manifestPlugins;
+    # Builds gauge with all plugins and checks for successful installation
+    tests.allPlugins = gaugePlugins.testGaugePlugins {
+      plugins = lib.filter lib.isDerivation (lib.attrValues gaugePlugins);
+    };
+  };
+
+  inherit (gauge-unwrapped) meta;
+}
diff --git a/pkgs/by-name/ga/gauge/plugins/default.nix b/pkgs/by-name/ga/gauge/plugins/default.nix
new file mode 100644
index 000000000000..73dfa06bd04b
--- /dev/null
+++ b/pkgs/by-name/ga/gauge/plugins/default.nix
@@ -0,0 +1,19 @@
+{ lib, pkgs }:
+lib.makeScope pkgs.newScope (
+  final:
+  let
+    inherit (final) callPackage;
+  in
+  {
+    makeGaugePlugin = callPackage ./make-gauge-plugin.nix { };
+    testGaugePlugins = callPackage ./test-gauge-plugins.nix { };
+    dotnet = callPackage ./dotnet { };
+    html-report = callPackage ./html-report { };
+    java = callPackage ./java { };
+    js = callPackage ./js { };
+    ruby = callPackage ./ruby { };
+    go = callPackage ./go { };
+    screenshot = callPackage ./screenshot { };
+    xml-report = callPackage ./xml-report { };
+  }
+)
diff --git a/pkgs/by-name/ga/gauge/plugins/dotnet/data.json b/pkgs/by-name/ga/gauge/plugins/dotnet/data.json
new file mode 100644
index 000000000000..418cf48d555a
--- /dev/null
+++ b/pkgs/by-name/ga/gauge/plugins/dotnet/data.json
@@ -0,0 +1,5 @@
+{
+  "version": "0.7.5",
+  "url": "https://github.com/getgauge/gauge-dotnet/releases/download/v0.7.5/gauge-dotnet-0.7.5.zip",
+  "hash": "sha256-h9dBgtSZ6W6O4VdWEl0y2kOEcSOoXMiBDmEl2VYdT3E="
+}
diff --git a/pkgs/by-name/ga/gauge/plugins/dotnet/default.nix b/pkgs/by-name/ga/gauge/plugins/dotnet/default.nix
new file mode 100644
index 000000000000..26e2efe38f55
--- /dev/null
+++ b/pkgs/by-name/ga/gauge/plugins/dotnet/default.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  makeGaugePlugin,
+  gauge-unwrapped,
+  stdenv,
+}:
+
+makeGaugePlugin {
+  pname = "dotnet";
+  data = lib.importJSON ./data.json;
+
+  repo = "getgauge/gauge-dotnet";
+  releasePrefix = "gauge-dotnet-";
+  isCrossArch = true;
+
+  buildInputs = [ (lib.getLib stdenv.cc.cc) ];
+
+  meta = {
+    description = "Gauge plugin that lets you write tests in C#";
+    homepage = "https://github.com/getgauge/gauge-dotnet/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ marie ];
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    inherit (gauge-unwrapped.meta) platforms;
+  };
+}
diff --git a/pkgs/by-name/ga/gauge/plugins/go/data.json b/pkgs/by-name/ga/gauge/plugins/go/data.json
new file mode 100644
index 000000000000..b4c9904bbea4
--- /dev/null
+++ b/pkgs/by-name/ga/gauge/plugins/go/data.json
@@ -0,0 +1,15 @@
+{
+  "version": "0.4.0",
+  "aarch64-darwin": {
+    "url": "https://github.com/getgauge-contrib/gauge-go/releases/download/v0.4.0/gauge-go-0.4.0-darwin.arm64.zip",
+    "hash": "sha256-tMo3+gQPnldCARm0WB7UYSMwaVpz90N2BiTzmvIFTg0="
+  },
+  "x86_64-darwin": {
+    "url": "https://github.com/getgauge-contrib/gauge-go/releases/download/v0.4.0/gauge-go-0.4.0-darwin.x86_64.zip",
+    "hash": "sha256-zfrEDRyflvvp4Hf2+42RL+5ooY0iBU0bkO2caOAGp74="
+  },
+  "x86_64-linux": {
+    "url": "https://github.com/getgauge-contrib/gauge-go/releases/download/v0.4.0/gauge-go-0.4.0-linux.x86_64.zip",
+    "hash": "sha256-JEHjk51vYCFAcj9xant2vBU3BZI0krYbfZk9ALjdIs0="
+  }
+}
diff --git a/pkgs/by-name/ga/gauge/plugins/go/default.nix b/pkgs/by-name/ga/gauge/plugins/go/default.nix
new file mode 100644
index 000000000000..14be396ef086
--- /dev/null
+++ b/pkgs/by-name/ga/gauge/plugins/go/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  makeGaugePlugin,
+}:
+makeGaugePlugin {
+  pname = "go";
+  data = lib.importJSON ./data.json;
+
+  repo = "getgauge-contrib/gauge-go";
+  releasePrefix = "gauge-go-";
+
+  meta = {
+    description = "Gauge plugin that lets you write tests in Go";
+    homepage = "https://github.com/getgauge-contrib/gauge-go";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ marie ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+      "x86_64-linux"
+    ];
+  };
+}
diff --git a/pkgs/by-name/ga/gauge/plugins/html-report/data.json b/pkgs/by-name/ga/gauge/plugins/html-report/data.json
new file mode 100644
index 000000000000..c307371ca4fd
--- /dev/null
+++ b/pkgs/by-name/ga/gauge/plugins/html-report/data.json
@@ -0,0 +1,19 @@
+{
+  "version": "4.3.2",
+  "aarch64-darwin": {
+    "url": "https://github.com/getgauge/html-report/releases/download/v4.3.2/html-report-4.3.2-darwin.arm64.zip",
+    "hash": "sha256-30RW9I9QTGncnwNTj0/rLlVCQ1wo8oJ2Q0gchHk+ioM="
+  },
+  "x86_64-darwin": {
+    "url": "https://github.com/getgauge/html-report/releases/download/v4.3.2/html-report-4.3.2-darwin.x86_64.zip",
+    "hash": "sha256-6dC1gObS4msHr+KyKZufDpDQ9MgAIfqUPSIW7jWewtU="
+  },
+  "aarch64-linux": {
+    "url": "https://github.com/getgauge/html-report/releases/download/v4.3.2/html-report-4.3.2-linux.arm64.zip",
+    "hash": "sha256-sayeQCuoJbeDWK7s/86ApMhzxHhxsyBB4D9QCMxJ/p8="
+  },
+  "x86_64-linux": {
+    "url": "https://github.com/getgauge/html-report/releases/download/v4.3.2/html-report-4.3.2-linux.x86_64.zip",
+    "hash": "sha256-Dq/GubhDB1RsuK2Rp5T8L+evmImNPN/d5n29ET9n0MI="
+  }
+}
diff --git a/pkgs/by-name/ga/gauge/plugins/html-report/default.nix b/pkgs/by-name/ga/gauge/plugins/html-report/default.nix
new file mode 100644
index 000000000000..8083b1cbd877
--- /dev/null
+++ b/pkgs/by-name/ga/gauge/plugins/html-report/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  makeGaugePlugin,
+}:
+makeGaugePlugin {
+  pname = "html-report";
+  data = lib.importJSON ./data.json;
+
+  repo = "getgauge/html-report";
+  releasePrefix = "html-report-";
+
+  meta = {
+    description = "HTML report generation plugin for Gauge";
+    homepage = "https://github.com/getgauge/html-report/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ marie ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+}
diff --git a/pkgs/by-name/ga/gauge/plugins/java/data.json b/pkgs/by-name/ga/gauge/plugins/java/data.json
new file mode 100644
index 000000000000..1c0861f5cdb6
--- /dev/null
+++ b/pkgs/by-name/ga/gauge/plugins/java/data.json
@@ -0,0 +1,19 @@
+{
+  "version": "0.12.0",
+  "aarch64-darwin": {
+    "url": "https://github.com/getgauge/gauge-java/releases/download/v0.12.0/gauge-java-0.12.0-darwin.arm64.zip",
+    "hash": "sha256-vN0FqYT/73+OPGIYEsPwB+eSQ6n5SrFwlHfFybBDpEo="
+  },
+  "x86_64-darwin": {
+    "url": "https://github.com/getgauge/gauge-java/releases/download/v0.12.0/gauge-java-0.12.0-darwin.x86_64.zip",
+    "hash": "sha256-loKFJzvFshMY206t1z01d4q5jTxKtB0o7nmN4qFWDDQ="
+  },
+  "aarch64-linux": {
+    "url": "https://github.com/getgauge/gauge-java/releases/download/v0.12.0/gauge-java-0.12.0-linux.arm64.zip",
+    "hash": "sha256-z6nclV/gUDR/jTA4DKaP1HVwuM3U3IVljbYzrlGF15A="
+  },
+  "x86_64-linux": {
+    "url": "https://github.com/getgauge/gauge-java/releases/download/v0.12.0/gauge-java-0.12.0-linux.x86_64.zip",
+    "hash": "sha256-raJK4VslnzF53JsywITcBOpCN6dKgctqF3oDwNt9lsI="
+  }
+}
diff --git a/pkgs/by-name/ga/gauge/plugins/java/default.nix b/pkgs/by-name/ga/gauge/plugins/java/default.nix
new file mode 100644
index 000000000000..27a94cdf8aed
--- /dev/null
+++ b/pkgs/by-name/ga/gauge/plugins/java/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  makeGaugePlugin,
+}:
+makeGaugePlugin {
+  pname = "java";
+  data = lib.importJSON ./data.json;
+
+  repo = "getgauge/gauge-java";
+  releasePrefix = "gauge-java-";
+
+  meta = {
+    description = "Gauge plugin that lets you write tests in Java";
+    homepage = "https://github.com/getgauge/gauge-java/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ marie ];
+    sourceProvenance = with lib.sourceTypes; [
+      # Native binary written in go
+      binaryNativeCode
+      # Jar files
+      binaryBytecode
+    ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+}
diff --git a/pkgs/by-name/ga/gauge/plugins/js/default.nix b/pkgs/by-name/ga/gauge/plugins/js/default.nix
new file mode 100644
index 000000000000..db759927a19c
--- /dev/null
+++ b/pkgs/by-name/ga/gauge/plugins/js/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  nodejs,
+  buildNpmPackage,
+  fetchFromGitHub,
+  unzip,
+  gauge-unwrapped,
+}:
+buildNpmPackage rec {
+  pname = "gauge-plugin-js";
+  version = "5.0.1";
+
+  src = fetchFromGitHub {
+    owner = "getgauge";
+    repo = "gauge-js";
+    rev = "v${version}";
+    hash = "sha256-eFXWed/2NQphSPuGIdnpq77ZiYPEGx5bS7g5LAZhkME=";
+    fetchSubmodules = true;
+  };
+
+  npmDepsHash = "sha256-LUwnue1kFxtifRrV8U+IQ74A2/ari75MVyZT0xLaez4=";
+  npmBuildScript = "package";
+
+  buildInputs = [ nodejs ];
+  nativeBuildInputs = [ unzip ];
+
+  postPatch = ''
+    patchShebangs index.js
+  '';
+
+  installPhase = ''
+    mkdir -p $out/share/gauge-plugins/js/${version}
+    unzip deploy/gauge-js-${version}.zip -d $out/share/gauge-plugins/js/${version}
+  '';
+
+  meta = {
+    description = "Gauge plugin that lets you write tests in JavaScript";
+    homepage = "https://github.com/getgauge/gauge-js/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ marie ];
+    inherit (gauge-unwrapped.meta) platforms;
+  };
+}
diff --git a/pkgs/by-name/ga/gauge/plugins/make-gauge-plugin.nix b/pkgs/by-name/ga/gauge/plugins/make-gauge-plugin.nix
new file mode 100644
index 000000000000..1bf16e984bea
--- /dev/null
+++ b/pkgs/by-name/ga/gauge/plugins/make-gauge-plugin.nix
@@ -0,0 +1,126 @@
+{
+  stdenvNoCC,
+  fetchzip,
+  lib,
+  writeScript,
+  autoPatchelfHook,
+  testGaugePlugins,
+}:
+
+{
+  pname,
+  data,
+  repo,
+  releasePrefix,
+  isCrossArch ? false,
+  meta,
+  ...
+}@args:
+let
+  otherArgs = lib.attrsets.removeAttrs args [
+    "pname"
+    "data"
+    "repo"
+    "releasePrefix"
+    "isMultiArch"
+  ];
+  inherit (stdenvNoCC.hostPlatform) system;
+  inherit
+    (
+      if isCrossArch then
+        data
+      else
+        data.${system} or (throw "gaugePlugins.${pname}: No source for system: ${system}")
+    )
+    url
+    hash
+    ;
+  # Upstream uses a different naming scheme for platforms
+  systemMap = {
+    "x86_64-darwin" = "darwin.x86_64";
+    "aarch64-darwin" = "darwin.arm64";
+    "aarch64-linux" = "linux.arm64";
+    "x86_64-linux" = "linux.x86_64";
+  };
+in
+stdenvNoCC.mkDerivation (
+  finalAttrs:
+  (lib.recursiveUpdate {
+    pname = "gauge-plugin-${pname}";
+    inherit (data) version;
+
+    src = fetchzip {
+      inherit url hash;
+      stripRoot = false;
+    };
+
+    nativeBuildInputs = lib.optional stdenvNoCC.hostPlatform.isLinux autoPatchelfHook;
+
+    installPhase = ''
+      mkdir -p "$out/share/gauge-plugins/${pname}/${finalAttrs.version}"
+      cp -r . "$out/share/gauge-plugins/${pname}/${finalAttrs.version}"
+    '';
+
+    passthru = {
+      tests.loadPlugin = testGaugePlugins { plugins = [ finalAttrs.finalPackage ]; };
+      updateScript = writeScript "update-${finalAttrs.pname}" ''
+        #!/usr/bin/env nix-shell
+        #!nix-shell -i bash -p curl nix-prefetch yq-go
+
+        set -e
+
+        dirname="pkgs/development/tools/gauge/plugins/${pname}"
+
+        currentVersion=$(nix eval --raw -f default.nix gaugePlugins.${pname}.version)
+
+        latestTag=$(curl -s ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} https://api.github.com/repos/${repo}/releases/latest | yq ".tag_name")
+        latestVersion="$(expr $latestTag : 'v\(.*\)')"
+
+        tempfile=$(mktemp)
+
+        if [[ "$FORCE_UPDATE" != "true" && "$currentVersion" == "$latestVersion" ]]; then
+            echo "gauge-${pname} is up-to-date: ''${currentVersion}"
+            exit 0
+        fi
+
+        yq -iPoj "{ \"version\": \"$latestVersion\" }" "$tempfile"
+
+        updateSystem() {
+            system=$1
+            url=$2
+
+            echo "Fetching hash for $system"
+            hash=$(nix-prefetch-url --type sha256 $url --unpack)
+            sriHash="$(nix hash to-sri --type sha256 $hash)"
+
+            yq -iPoj ". + { \"$system\": { \"url\": \"$url\", \"hash\": \"$sriHash\" } }" "$tempfile"
+        }
+
+        updateSingle() {
+            url=$1
+
+            echo "Fetching hash"
+            hash=$(nix-prefetch-url --type sha256 $url --unpack)
+            sriHash="$(nix hash to-sri --type sha256 $hash)"
+
+            yq -iPoj ". + { \"url\": \"$url\", \"hash\": \"$sriHash\" }" "$tempfile"
+        }
+
+        baseUrl="https://github.com/${repo}/releases/download/$latestTag/${releasePrefix}$latestVersion"
+
+        ${
+          if isCrossArch then
+            "updateSingle \${baseUrl}.zip"
+          else
+            lib.concatStringsSep "\n" (
+              map (
+                platform: ''updateSystem "${platform}" "''${baseUrl}-${systemMap.${platform}}.zip"''
+              ) meta.platforms
+            )
+        }
+
+        mv "$tempfile" "$dirname/data.json"
+      '';
+    };
+  } otherArgs)
+)
diff --git a/pkgs/by-name/ga/gauge/plugins/ruby/data.json b/pkgs/by-name/ga/gauge/plugins/ruby/data.json
new file mode 100644
index 000000000000..3fb1653b0465
--- /dev/null
+++ b/pkgs/by-name/ga/gauge/plugins/ruby/data.json
@@ -0,0 +1,19 @@
+{
+  "version": "0.9.3",
+  "aarch64-darwin": {
+    "url": "https://github.com/getgauge/gauge-ruby/releases/download/v0.9.3/gauge-ruby-0.9.3-darwin.arm64.zip",
+    "hash": "sha256-s0/hTqVP4Pa1yk474TYUF1dbXy+NbrtJjwBxRXShXqQ="
+  },
+  "x86_64-darwin": {
+    "url": "https://github.com/getgauge/gauge-ruby/releases/download/v0.9.3/gauge-ruby-0.9.3-darwin.x86_64.zip",
+    "hash": "sha256-NNPIR6ZueZ3coavMM9AeqC+O/I/xcfnEo8KTiQivvQs="
+  },
+  "aarch64-linux": {
+    "url": "https://github.com/getgauge/gauge-ruby/releases/download/v0.9.3/gauge-ruby-0.9.3-linux.arm64.zip",
+    "hash": "sha256-vd3KZ1Lc2F81xknc6+tPNxLjZWD8oCMBsCAuw2iJURw="
+  },
+  "x86_64-linux": {
+    "url": "https://github.com/getgauge/gauge-ruby/releases/download/v0.9.3/gauge-ruby-0.9.3-linux.x86_64.zip",
+    "hash": "sha256-Jk9lB+b8Fef+DB/HNgzzKS30wbc2tx3OJTWfGuYCSDk="
+  }
+}
diff --git a/pkgs/by-name/ga/gauge/plugins/ruby/default.nix b/pkgs/by-name/ga/gauge/plugins/ruby/default.nix
new file mode 100644
index 000000000000..017dbf3b6b8c
--- /dev/null
+++ b/pkgs/by-name/ga/gauge/plugins/ruby/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  makeGaugePlugin,
+}:
+makeGaugePlugin {
+  pname = "ruby";
+  data = lib.importJSON ./data.json;
+
+  repo = "getgauge/gauge-ruby";
+  releasePrefix = "gauge-ruby-";
+
+  meta = {
+    description = "Gauge plugin that lets you write tests in Ruby";
+    homepage = "https://github.com/getgauge/gauge-ruby/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ marie ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+}
diff --git a/pkgs/by-name/ga/gauge/plugins/screenshot/data.json b/pkgs/by-name/ga/gauge/plugins/screenshot/data.json
new file mode 100644
index 000000000000..dd06efc09a7a
--- /dev/null
+++ b/pkgs/by-name/ga/gauge/plugins/screenshot/data.json
@@ -0,0 +1,19 @@
+{
+  "version": "0.3.2",
+  "x86_64-darwin": {
+    "url": "https://github.com/getgauge/gauge_screenshot/releases/download/v0.3.2/screenshot-0.3.2-darwin.x86_64.zip",
+    "hash": "sha256-0qOdBQv6TCiwHizvbb47Sj0aUcMtID4qQ3v5D3XGkXg="
+  },
+  "aarch64-darwin": {
+    "url": "https://github.com/getgauge/gauge_screenshot/releases/download/v0.3.2/screenshot-0.3.2-darwin.arm64.zip",
+    "hash": "sha256-hsFevOBgKbUIMpNcEyv/2A/agIuInIjLTdhmg0C54pQ="
+  },
+  "aarch64-linux": {
+    "url": "https://github.com/getgauge/gauge_screenshot/releases/download/v0.3.2/screenshot-0.3.2-linux.arm64.zip",
+    "hash": "sha256-anGbQ3lMDxnPJIuyMjhHUBlcSvI8Cyi867262618AgA="
+  },
+  "x86_64-linux": {
+    "url": "https://github.com/getgauge/gauge_screenshot/releases/download/v0.3.2/screenshot-0.3.2-linux.x86_64.zip",
+    "hash": "sha256-pWNUhCtp4QUQkWYzL+osOdwjN2gfwwXyk6qpec6GA/o="
+  }
+}
diff --git a/pkgs/by-name/ga/gauge/plugins/screenshot/default.nix b/pkgs/by-name/ga/gauge/plugins/screenshot/default.nix
new file mode 100644
index 000000000000..26ac34983776
--- /dev/null
+++ b/pkgs/by-name/ga/gauge/plugins/screenshot/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  makeGaugePlugin,
+}:
+makeGaugePlugin {
+  pname = "screenshot";
+  data = lib.importJSON ./data.json;
+
+  repo = "getgauge/gauge_screenshot";
+  releasePrefix = "screenshot-";
+
+  meta = {
+    description = "Gauge plugin to take screenshots";
+    homepage = "https://github.com/getgauge/gauge_screenshot/";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ marie ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [
+      "x86_64-darwin"
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+}
diff --git a/pkgs/by-name/ga/gauge/plugins/test-gauge-plugins.nix b/pkgs/by-name/ga/gauge/plugins/test-gauge-plugins.nix
new file mode 100644
index 000000000000..3648e87f7b91
--- /dev/null
+++ b/pkgs/by-name/ga/gauge/plugins/test-gauge-plugins.nix
@@ -0,0 +1,35 @@
+{
+  runCommand,
+  gauge,
+  lib,
+}:
+
+/**
+  Creates a gauge install with all given plugins and makes sure every plugin is loaded.
+*/
+{ plugins }:
+
+let
+  gaugeWithPlugins = gauge.withPlugins (_: plugins);
+in
+
+runCommand "gauge-test" { nativeBuildInputs = [ gaugeWithPlugins ]; } ''
+  mkdir $out
+  echo $(gauge install || true) > $out/output.txt
+
+  function checkPlugin() {
+    plugin="$1"
+    version="$2"
+
+    echo Checking for plugin $plugin version $version
+    if ! grep "$plugin ($version)" $out/output.txt
+    then
+      echo "Couldn't find plugin $plugin version $version"
+      exit 1
+    fi
+  }
+
+  ${lib.concatMapStringsSep "\n" (
+    p: "checkPlugin '${lib.removePrefix "gauge-plugin-" p.pname}' '${p.version}'"
+  ) plugins}
+''
diff --git a/pkgs/by-name/ga/gauge/plugins/xml-report/data.json b/pkgs/by-name/ga/gauge/plugins/xml-report/data.json
new file mode 100644
index 000000000000..d3b3daf86634
--- /dev/null
+++ b/pkgs/by-name/ga/gauge/plugins/xml-report/data.json
@@ -0,0 +1,19 @@
+{
+  "version": "0.5.2",
+  "x86_64-darwin": {
+    "url": "https://github.com/getgauge/xml-report/releases/download/v0.5.2/xml-report-0.5.2-darwin.x86_64.zip",
+    "hash": "sha256-YVH9Eh9EVDdJp8F/PXMz4egVpo8ULJmvWjWHH4iH2iI="
+  },
+  "aarch64-darwin": {
+    "url": "https://github.com/getgauge/xml-report/releases/download/v0.5.2/xml-report-0.5.2-darwin.arm64.zip",
+    "hash": "sha256-UW3Axcti8r9dEfiupj2r+mcLGpFBwYQf/7mDNyynReE="
+  },
+  "aarch64-linux": {
+    "url": "https://github.com/getgauge/xml-report/releases/download/v0.5.2/xml-report-0.5.2-linux.arm64.zip",
+    "hash": "sha256-cJ4Pfkmw0ISczvOo/ZOE0bV00gww92S3dscBZtn0G9o="
+  },
+  "x86_64-linux": {
+    "url": "https://github.com/getgauge/xml-report/releases/download/v0.5.2/xml-report-0.5.2-linux.x86_64.zip",
+    "hash": "sha256-00F4MIN9P5QL4PApFl6UG4bU3g0G7y/qGNMqJWyelR4="
+  }
+}
diff --git a/pkgs/by-name/ga/gauge/plugins/xml-report/default.nix b/pkgs/by-name/ga/gauge/plugins/xml-report/default.nix
new file mode 100644
index 000000000000..154c2f3de244
--- /dev/null
+++ b/pkgs/by-name/ga/gauge/plugins/xml-report/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  makeGaugePlugin,
+}:
+makeGaugePlugin {
+  pname = "xml-report";
+  data = lib.importJSON ./data.json;
+
+  repo = "getgauge/xml-report";
+  releasePrefix = "xml-report-";
+
+  meta = {
+    description = "XML report generation plugin for Gauge";
+    homepage = "https://github.com/getgauge/xml-report/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ marie ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [
+      "x86_64-darwin"
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+}
diff --git a/pkgs/development/tools/gauge/default.nix b/pkgs/development/tools/gauge/default.nix
deleted file mode 100644
index c5a45d04ce58..000000000000
--- a/pkgs/development/tools/gauge/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "gauge";
-  version = "1.6.17";
-
-  patches = [
-    # adds a check which adds an error message when trying to
-    # install plugins imperatively when using the wrapper
-    ./nix-check.patch
-  ];
-
-  src = fetchFromGitHub {
-    owner = "getgauge";
-    repo = "gauge";
-    rev = "v${version}";
-    hash = "sha256-2ThnmniL2YQKBBKlBPNdO/xkHTj1JFQ0xZ5mFAjwRMg=";
-  };
-
-  vendorHash = "sha256-bOsuFGxYTxQ2qju4JsXFsk8/SrDxo5/PthwuLZSMfsI=";
-
-  excludedPackages = [
-    "build"
-    "man"
-  ];
-
-  meta = with lib; {
-    description = "Light weight cross-platform test automation";
-    mainProgram = "gauge";
-    homepage = "https://gauge.org";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      vdemeester
-      marie
-    ];
-  };
-}
diff --git a/pkgs/development/tools/gauge/nix-check.patch b/pkgs/development/tools/gauge/nix-check.patch
deleted file mode 100644
index 37aec8a51b62..000000000000
--- a/pkgs/development/tools/gauge/nix-check.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-diff --git a/plugin/install/install.go b/plugin/install/install.go
-index 60c61550..d7573c2d 100644
---- a/plugin/install/install.go
-+++ b/plugin/install/install.go
-@@ -151,6 +151,7 @@ func isOSCompatible(zipfile string) bool {
- 
- // InstallPluginFromZipFile installs plugin from given zip file
- func InstallPluginFromZipFile(zipFile string, pluginName string) InstallResult {
-+	CheckForNixStore(fmt.Sprintf("Tried to install the plugin `%s`.", pluginName))
- 	if !isPlatformIndependent(zipFile) && !isOSCompatible(zipFile) {
- 		err := fmt.Errorf("provided plugin is not compatible with OS %s %s", runtime.GOOS, runtime.GOARCH)
- 		return installError(err)
-@@ -314,6 +315,7 @@ func runPlatformCommands(commands platformSpecificCommand, workingDir string) er
- // UninstallPlugin uninstall the given plugin of the given uninstallVersion
- // If uninstallVersion is not specified, it uninstalls all the versions of given plugin
- func UninstallPlugin(pluginName string, uninstallVersion string) {
-+	CheckForNixStore(fmt.Sprintf("Tried to uninstall the plugin `%s`.", pluginName))
- 	pluginsHome, err := common.GetPrimaryPluginsInstallDir()
- 	if err != nil {
- 		logger.Fatalf(true, "Failed to uninstall plugin %s. %s", pluginName, err.Error())
-@@ -518,6 +520,7 @@ func AllPlugins(silent, languageOnly bool) {
- 
- // UpdatePlugins updates all the currently installed plugins to its latest version
- func UpdatePlugins(silent bool) {
-+	CheckForNixStore("Tried to update plugins")
- 	var failedPlugin []string
- 	pluginInfos, err := pluginInfo.GetPluginsInfo()
- 	if err != nil {
-@@ -673,3 +676,21 @@ func AddPluginToProject(pluginName string) error {
- 	logger.Infof(true, "Plugin %s was successfully added to the project\n", pluginName)
- 	return nil
- }
-+
-+func CheckForNixStore(message string) error {
-+	installDir, err := common.GetPrimaryPluginsInstallDir()
-+	if err != nil {
-+		return err
-+	}
-+	if strings.HasPrefix(installDir, "/nix/store") {
-+
-+		// check if we're installing in the sandbox
-+		if os.Getenv("NIX_GAUGE_IN_SANDBOX") == "true" {
-+			return nil
-+		}
-+		logger.Errorf(true, "%s\ngauge is installed with nix.\nPlease install plugins using nix or use the `gauge-unwrapped` package.", message)
-+		os.Exit(1)
-+
-+	}
-+	return nil
-+}
diff --git a/pkgs/development/tools/gauge/plugins/default.nix b/pkgs/development/tools/gauge/plugins/default.nix
deleted file mode 100644
index 73dfa06bd04b..000000000000
--- a/pkgs/development/tools/gauge/plugins/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ lib, pkgs }:
-lib.makeScope pkgs.newScope (
-  final:
-  let
-    inherit (final) callPackage;
-  in
-  {
-    makeGaugePlugin = callPackage ./make-gauge-plugin.nix { };
-    testGaugePlugins = callPackage ./test-gauge-plugins.nix { };
-    dotnet = callPackage ./dotnet { };
-    html-report = callPackage ./html-report { };
-    java = callPackage ./java { };
-    js = callPackage ./js { };
-    ruby = callPackage ./ruby { };
-    go = callPackage ./go { };
-    screenshot = callPackage ./screenshot { };
-    xml-report = callPackage ./xml-report { };
-  }
-)
diff --git a/pkgs/development/tools/gauge/plugins/dotnet/data.json b/pkgs/development/tools/gauge/plugins/dotnet/data.json
deleted file mode 100644
index 418cf48d555a..000000000000
--- a/pkgs/development/tools/gauge/plugins/dotnet/data.json
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  "version": "0.7.5",
-  "url": "https://github.com/getgauge/gauge-dotnet/releases/download/v0.7.5/gauge-dotnet-0.7.5.zip",
-  "hash": "sha256-h9dBgtSZ6W6O4VdWEl0y2kOEcSOoXMiBDmEl2VYdT3E="
-}
diff --git a/pkgs/development/tools/gauge/plugins/dotnet/default.nix b/pkgs/development/tools/gauge/plugins/dotnet/default.nix
deleted file mode 100644
index 26e2efe38f55..000000000000
--- a/pkgs/development/tools/gauge/plugins/dotnet/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  makeGaugePlugin,
-  gauge-unwrapped,
-  stdenv,
-}:
-
-makeGaugePlugin {
-  pname = "dotnet";
-  data = lib.importJSON ./data.json;
-
-  repo = "getgauge/gauge-dotnet";
-  releasePrefix = "gauge-dotnet-";
-  isCrossArch = true;
-
-  buildInputs = [ (lib.getLib stdenv.cc.cc) ];
-
-  meta = {
-    description = "Gauge plugin that lets you write tests in C#";
-    homepage = "https://github.com/getgauge/gauge-dotnet/";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ marie ];
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    inherit (gauge-unwrapped.meta) platforms;
-  };
-}
diff --git a/pkgs/development/tools/gauge/plugins/go/data.json b/pkgs/development/tools/gauge/plugins/go/data.json
deleted file mode 100644
index b4c9904bbea4..000000000000
--- a/pkgs/development/tools/gauge/plugins/go/data.json
+++ /dev/null
@@ -1,15 +0,0 @@
-{
-  "version": "0.4.0",
-  "aarch64-darwin": {
-    "url": "https://github.com/getgauge-contrib/gauge-go/releases/download/v0.4.0/gauge-go-0.4.0-darwin.arm64.zip",
-    "hash": "sha256-tMo3+gQPnldCARm0WB7UYSMwaVpz90N2BiTzmvIFTg0="
-  },
-  "x86_64-darwin": {
-    "url": "https://github.com/getgauge-contrib/gauge-go/releases/download/v0.4.0/gauge-go-0.4.0-darwin.x86_64.zip",
-    "hash": "sha256-zfrEDRyflvvp4Hf2+42RL+5ooY0iBU0bkO2caOAGp74="
-  },
-  "x86_64-linux": {
-    "url": "https://github.com/getgauge-contrib/gauge-go/releases/download/v0.4.0/gauge-go-0.4.0-linux.x86_64.zip",
-    "hash": "sha256-JEHjk51vYCFAcj9xant2vBU3BZI0krYbfZk9ALjdIs0="
-  }
-}
diff --git a/pkgs/development/tools/gauge/plugins/go/default.nix b/pkgs/development/tools/gauge/plugins/go/default.nix
deleted file mode 100644
index 14be396ef086..000000000000
--- a/pkgs/development/tools/gauge/plugins/go/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  lib,
-  makeGaugePlugin,
-}:
-makeGaugePlugin {
-  pname = "go";
-  data = lib.importJSON ./data.json;
-
-  repo = "getgauge-contrib/gauge-go";
-  releasePrefix = "gauge-go-";
-
-  meta = {
-    description = "Gauge plugin that lets you write tests in Go";
-    homepage = "https://github.com/getgauge-contrib/gauge-go";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ marie ];
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    platforms = [
-      "aarch64-darwin"
-      "x86_64-darwin"
-      "x86_64-linux"
-    ];
-  };
-}
diff --git a/pkgs/development/tools/gauge/plugins/html-report/data.json b/pkgs/development/tools/gauge/plugins/html-report/data.json
deleted file mode 100644
index c307371ca4fd..000000000000
--- a/pkgs/development/tools/gauge/plugins/html-report/data.json
+++ /dev/null
@@ -1,19 +0,0 @@
-{
-  "version": "4.3.2",
-  "aarch64-darwin": {
-    "url": "https://github.com/getgauge/html-report/releases/download/v4.3.2/html-report-4.3.2-darwin.arm64.zip",
-    "hash": "sha256-30RW9I9QTGncnwNTj0/rLlVCQ1wo8oJ2Q0gchHk+ioM="
-  },
-  "x86_64-darwin": {
-    "url": "https://github.com/getgauge/html-report/releases/download/v4.3.2/html-report-4.3.2-darwin.x86_64.zip",
-    "hash": "sha256-6dC1gObS4msHr+KyKZufDpDQ9MgAIfqUPSIW7jWewtU="
-  },
-  "aarch64-linux": {
-    "url": "https://github.com/getgauge/html-report/releases/download/v4.3.2/html-report-4.3.2-linux.arm64.zip",
-    "hash": "sha256-sayeQCuoJbeDWK7s/86ApMhzxHhxsyBB4D9QCMxJ/p8="
-  },
-  "x86_64-linux": {
-    "url": "https://github.com/getgauge/html-report/releases/download/v4.3.2/html-report-4.3.2-linux.x86_64.zip",
-    "hash": "sha256-Dq/GubhDB1RsuK2Rp5T8L+evmImNPN/d5n29ET9n0MI="
-  }
-}
diff --git a/pkgs/development/tools/gauge/plugins/html-report/default.nix b/pkgs/development/tools/gauge/plugins/html-report/default.nix
deleted file mode 100644
index 8083b1cbd877..000000000000
--- a/pkgs/development/tools/gauge/plugins/html-report/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  lib,
-  makeGaugePlugin,
-}:
-makeGaugePlugin {
-  pname = "html-report";
-  data = lib.importJSON ./data.json;
-
-  repo = "getgauge/html-report";
-  releasePrefix = "html-report-";
-
-  meta = {
-    description = "HTML report generation plugin for Gauge";
-    homepage = "https://github.com/getgauge/html-report/";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ marie ];
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    platforms = [
-      "aarch64-darwin"
-      "x86_64-darwin"
-      "aarch64-linux"
-      "x86_64-linux"
-    ];
-  };
-}
diff --git a/pkgs/development/tools/gauge/plugins/java/data.json b/pkgs/development/tools/gauge/plugins/java/data.json
deleted file mode 100644
index 1c0861f5cdb6..000000000000
--- a/pkgs/development/tools/gauge/plugins/java/data.json
+++ /dev/null
@@ -1,19 +0,0 @@
-{
-  "version": "0.12.0",
-  "aarch64-darwin": {
-    "url": "https://github.com/getgauge/gauge-java/releases/download/v0.12.0/gauge-java-0.12.0-darwin.arm64.zip",
-    "hash": "sha256-vN0FqYT/73+OPGIYEsPwB+eSQ6n5SrFwlHfFybBDpEo="
-  },
-  "x86_64-darwin": {
-    "url": "https://github.com/getgauge/gauge-java/releases/download/v0.12.0/gauge-java-0.12.0-darwin.x86_64.zip",
-    "hash": "sha256-loKFJzvFshMY206t1z01d4q5jTxKtB0o7nmN4qFWDDQ="
-  },
-  "aarch64-linux": {
-    "url": "https://github.com/getgauge/gauge-java/releases/download/v0.12.0/gauge-java-0.12.0-linux.arm64.zip",
-    "hash": "sha256-z6nclV/gUDR/jTA4DKaP1HVwuM3U3IVljbYzrlGF15A="
-  },
-  "x86_64-linux": {
-    "url": "https://github.com/getgauge/gauge-java/releases/download/v0.12.0/gauge-java-0.12.0-linux.x86_64.zip",
-    "hash": "sha256-raJK4VslnzF53JsywITcBOpCN6dKgctqF3oDwNt9lsI="
-  }
-}
diff --git a/pkgs/development/tools/gauge/plugins/java/default.nix b/pkgs/development/tools/gauge/plugins/java/default.nix
deleted file mode 100644
index 27a94cdf8aed..000000000000
--- a/pkgs/development/tools/gauge/plugins/java/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  makeGaugePlugin,
-}:
-makeGaugePlugin {
-  pname = "java";
-  data = lib.importJSON ./data.json;
-
-  repo = "getgauge/gauge-java";
-  releasePrefix = "gauge-java-";
-
-  meta = {
-    description = "Gauge plugin that lets you write tests in Java";
-    homepage = "https://github.com/getgauge/gauge-java/";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ marie ];
-    sourceProvenance = with lib.sourceTypes; [
-      # Native binary written in go
-      binaryNativeCode
-      # Jar files
-      binaryBytecode
-    ];
-    platforms = [
-      "aarch64-darwin"
-      "x86_64-darwin"
-      "aarch64-linux"
-      "x86_64-linux"
-    ];
-  };
-}
diff --git a/pkgs/development/tools/gauge/plugins/js/default.nix b/pkgs/development/tools/gauge/plugins/js/default.nix
deleted file mode 100644
index db759927a19c..000000000000
--- a/pkgs/development/tools/gauge/plugins/js/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  nodejs,
-  buildNpmPackage,
-  fetchFromGitHub,
-  unzip,
-  gauge-unwrapped,
-}:
-buildNpmPackage rec {
-  pname = "gauge-plugin-js";
-  version = "5.0.1";
-
-  src = fetchFromGitHub {
-    owner = "getgauge";
-    repo = "gauge-js";
-    rev = "v${version}";
-    hash = "sha256-eFXWed/2NQphSPuGIdnpq77ZiYPEGx5bS7g5LAZhkME=";
-    fetchSubmodules = true;
-  };
-
-  npmDepsHash = "sha256-LUwnue1kFxtifRrV8U+IQ74A2/ari75MVyZT0xLaez4=";
-  npmBuildScript = "package";
-
-  buildInputs = [ nodejs ];
-  nativeBuildInputs = [ unzip ];
-
-  postPatch = ''
-    patchShebangs index.js
-  '';
-
-  installPhase = ''
-    mkdir -p $out/share/gauge-plugins/js/${version}
-    unzip deploy/gauge-js-${version}.zip -d $out/share/gauge-plugins/js/${version}
-  '';
-
-  meta = {
-    description = "Gauge plugin that lets you write tests in JavaScript";
-    homepage = "https://github.com/getgauge/gauge-js/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ marie ];
-    inherit (gauge-unwrapped.meta) platforms;
-  };
-}
diff --git a/pkgs/development/tools/gauge/plugins/make-gauge-plugin.nix b/pkgs/development/tools/gauge/plugins/make-gauge-plugin.nix
deleted file mode 100644
index 1bf16e984bea..000000000000
--- a/pkgs/development/tools/gauge/plugins/make-gauge-plugin.nix
+++ /dev/null
@@ -1,126 +0,0 @@
-{
-  stdenvNoCC,
-  fetchzip,
-  lib,
-  writeScript,
-  autoPatchelfHook,
-  testGaugePlugins,
-}:
-
-{
-  pname,
-  data,
-  repo,
-  releasePrefix,
-  isCrossArch ? false,
-  meta,
-  ...
-}@args:
-let
-  otherArgs = lib.attrsets.removeAttrs args [
-    "pname"
-    "data"
-    "repo"
-    "releasePrefix"
-    "isMultiArch"
-  ];
-  inherit (stdenvNoCC.hostPlatform) system;
-  inherit
-    (
-      if isCrossArch then
-        data
-      else
-        data.${system} or (throw "gaugePlugins.${pname}: No source for system: ${system}")
-    )
-    url
-    hash
-    ;
-  # Upstream uses a different naming scheme for platforms
-  systemMap = {
-    "x86_64-darwin" = "darwin.x86_64";
-    "aarch64-darwin" = "darwin.arm64";
-    "aarch64-linux" = "linux.arm64";
-    "x86_64-linux" = "linux.x86_64";
-  };
-in
-stdenvNoCC.mkDerivation (
-  finalAttrs:
-  (lib.recursiveUpdate {
-    pname = "gauge-plugin-${pname}";
-    inherit (data) version;
-
-    src = fetchzip {
-      inherit url hash;
-      stripRoot = false;
-    };
-
-    nativeBuildInputs = lib.optional stdenvNoCC.hostPlatform.isLinux autoPatchelfHook;
-
-    installPhase = ''
-      mkdir -p "$out/share/gauge-plugins/${pname}/${finalAttrs.version}"
-      cp -r . "$out/share/gauge-plugins/${pname}/${finalAttrs.version}"
-    '';
-
-    passthru = {
-      tests.loadPlugin = testGaugePlugins { plugins = [ finalAttrs.finalPackage ]; };
-      updateScript = writeScript "update-${finalAttrs.pname}" ''
-        #!/usr/bin/env nix-shell
-        #!nix-shell -i bash -p curl nix-prefetch yq-go
-
-        set -e
-
-        dirname="pkgs/development/tools/gauge/plugins/${pname}"
-
-        currentVersion=$(nix eval --raw -f default.nix gaugePlugins.${pname}.version)
-
-        latestTag=$(curl -s ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} https://api.github.com/repos/${repo}/releases/latest | yq ".tag_name")
-        latestVersion="$(expr $latestTag : 'v\(.*\)')"
-
-        tempfile=$(mktemp)
-
-        if [[ "$FORCE_UPDATE" != "true" && "$currentVersion" == "$latestVersion" ]]; then
-            echo "gauge-${pname} is up-to-date: ''${currentVersion}"
-            exit 0
-        fi
-
-        yq -iPoj "{ \"version\": \"$latestVersion\" }" "$tempfile"
-
-        updateSystem() {
-            system=$1
-            url=$2
-
-            echo "Fetching hash for $system"
-            hash=$(nix-prefetch-url --type sha256 $url --unpack)
-            sriHash="$(nix hash to-sri --type sha256 $hash)"
-
-            yq -iPoj ". + { \"$system\": { \"url\": \"$url\", \"hash\": \"$sriHash\" } }" "$tempfile"
-        }
-
-        updateSingle() {
-            url=$1
-
-            echo "Fetching hash"
-            hash=$(nix-prefetch-url --type sha256 $url --unpack)
-            sriHash="$(nix hash to-sri --type sha256 $hash)"
-
-            yq -iPoj ". + { \"url\": \"$url\", \"hash\": \"$sriHash\" }" "$tempfile"
-        }
-
-        baseUrl="https://github.com/${repo}/releases/download/$latestTag/${releasePrefix}$latestVersion"
-
-        ${
-          if isCrossArch then
-            "updateSingle \${baseUrl}.zip"
-          else
-            lib.concatStringsSep "\n" (
-              map (
-                platform: ''updateSystem "${platform}" "''${baseUrl}-${systemMap.${platform}}.zip"''
-              ) meta.platforms
-            )
-        }
-
-        mv "$tempfile" "$dirname/data.json"
-      '';
-    };
-  } otherArgs)
-)
diff --git a/pkgs/development/tools/gauge/plugins/ruby/data.json b/pkgs/development/tools/gauge/plugins/ruby/data.json
deleted file mode 100644
index 3fb1653b0465..000000000000
--- a/pkgs/development/tools/gauge/plugins/ruby/data.json
+++ /dev/null
@@ -1,19 +0,0 @@
-{
-  "version": "0.9.3",
-  "aarch64-darwin": {
-    "url": "https://github.com/getgauge/gauge-ruby/releases/download/v0.9.3/gauge-ruby-0.9.3-darwin.arm64.zip",
-    "hash": "sha256-s0/hTqVP4Pa1yk474TYUF1dbXy+NbrtJjwBxRXShXqQ="
-  },
-  "x86_64-darwin": {
-    "url": "https://github.com/getgauge/gauge-ruby/releases/download/v0.9.3/gauge-ruby-0.9.3-darwin.x86_64.zip",
-    "hash": "sha256-NNPIR6ZueZ3coavMM9AeqC+O/I/xcfnEo8KTiQivvQs="
-  },
-  "aarch64-linux": {
-    "url": "https://github.com/getgauge/gauge-ruby/releases/download/v0.9.3/gauge-ruby-0.9.3-linux.arm64.zip",
-    "hash": "sha256-vd3KZ1Lc2F81xknc6+tPNxLjZWD8oCMBsCAuw2iJURw="
-  },
-  "x86_64-linux": {
-    "url": "https://github.com/getgauge/gauge-ruby/releases/download/v0.9.3/gauge-ruby-0.9.3-linux.x86_64.zip",
-    "hash": "sha256-Jk9lB+b8Fef+DB/HNgzzKS30wbc2tx3OJTWfGuYCSDk="
-  }
-}
diff --git a/pkgs/development/tools/gauge/plugins/ruby/default.nix b/pkgs/development/tools/gauge/plugins/ruby/default.nix
deleted file mode 100644
index 017dbf3b6b8c..000000000000
--- a/pkgs/development/tools/gauge/plugins/ruby/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  lib,
-  makeGaugePlugin,
-}:
-makeGaugePlugin {
-  pname = "ruby";
-  data = lib.importJSON ./data.json;
-
-  repo = "getgauge/gauge-ruby";
-  releasePrefix = "gauge-ruby-";
-
-  meta = {
-    description = "Gauge plugin that lets you write tests in Ruby";
-    homepage = "https://github.com/getgauge/gauge-ruby/";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ marie ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = [
-      "aarch64-darwin"
-      "x86_64-darwin"
-      "aarch64-linux"
-      "x86_64-linux"
-    ];
-  };
-}
diff --git a/pkgs/development/tools/gauge/plugins/screenshot/data.json b/pkgs/development/tools/gauge/plugins/screenshot/data.json
deleted file mode 100644
index dd06efc09a7a..000000000000
--- a/pkgs/development/tools/gauge/plugins/screenshot/data.json
+++ /dev/null
@@ -1,19 +0,0 @@
-{
-  "version": "0.3.2",
-  "x86_64-darwin": {
-    "url": "https://github.com/getgauge/gauge_screenshot/releases/download/v0.3.2/screenshot-0.3.2-darwin.x86_64.zip",
-    "hash": "sha256-0qOdBQv6TCiwHizvbb47Sj0aUcMtID4qQ3v5D3XGkXg="
-  },
-  "aarch64-darwin": {
-    "url": "https://github.com/getgauge/gauge_screenshot/releases/download/v0.3.2/screenshot-0.3.2-darwin.arm64.zip",
-    "hash": "sha256-hsFevOBgKbUIMpNcEyv/2A/agIuInIjLTdhmg0C54pQ="
-  },
-  "aarch64-linux": {
-    "url": "https://github.com/getgauge/gauge_screenshot/releases/download/v0.3.2/screenshot-0.3.2-linux.arm64.zip",
-    "hash": "sha256-anGbQ3lMDxnPJIuyMjhHUBlcSvI8Cyi867262618AgA="
-  },
-  "x86_64-linux": {
-    "url": "https://github.com/getgauge/gauge_screenshot/releases/download/v0.3.2/screenshot-0.3.2-linux.x86_64.zip",
-    "hash": "sha256-pWNUhCtp4QUQkWYzL+osOdwjN2gfwwXyk6qpec6GA/o="
-  }
-}
diff --git a/pkgs/development/tools/gauge/plugins/screenshot/default.nix b/pkgs/development/tools/gauge/plugins/screenshot/default.nix
deleted file mode 100644
index 26ac34983776..000000000000
--- a/pkgs/development/tools/gauge/plugins/screenshot/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  lib,
-  makeGaugePlugin,
-}:
-makeGaugePlugin {
-  pname = "screenshot";
-  data = lib.importJSON ./data.json;
-
-  repo = "getgauge/gauge_screenshot";
-  releasePrefix = "screenshot-";
-
-  meta = {
-    description = "Gauge plugin to take screenshots";
-    homepage = "https://github.com/getgauge/gauge_screenshot/";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ marie ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = [
-      "x86_64-darwin"
-      "aarch64-darwin"
-      "aarch64-linux"
-      "x86_64-linux"
-    ];
-  };
-}
diff --git a/pkgs/development/tools/gauge/plugins/test-gauge-plugins.nix b/pkgs/development/tools/gauge/plugins/test-gauge-plugins.nix
deleted file mode 100644
index 3648e87f7b91..000000000000
--- a/pkgs/development/tools/gauge/plugins/test-gauge-plugins.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  runCommand,
-  gauge,
-  lib,
-}:
-
-/**
-  Creates a gauge install with all given plugins and makes sure every plugin is loaded.
-*/
-{ plugins }:
-
-let
-  gaugeWithPlugins = gauge.withPlugins (_: plugins);
-in
-
-runCommand "gauge-test" { nativeBuildInputs = [ gaugeWithPlugins ]; } ''
-  mkdir $out
-  echo $(gauge install || true) > $out/output.txt
-
-  function checkPlugin() {
-    plugin="$1"
-    version="$2"
-
-    echo Checking for plugin $plugin version $version
-    if ! grep "$plugin ($version)" $out/output.txt
-    then
-      echo "Couldn't find plugin $plugin version $version"
-      exit 1
-    fi
-  }
-
-  ${lib.concatMapStringsSep "\n" (
-    p: "checkPlugin '${lib.removePrefix "gauge-plugin-" p.pname}' '${p.version}'"
-  ) plugins}
-''
diff --git a/pkgs/development/tools/gauge/plugins/xml-report/data.json b/pkgs/development/tools/gauge/plugins/xml-report/data.json
deleted file mode 100644
index d3b3daf86634..000000000000
--- a/pkgs/development/tools/gauge/plugins/xml-report/data.json
+++ /dev/null
@@ -1,19 +0,0 @@
-{
-  "version": "0.5.2",
-  "x86_64-darwin": {
-    "url": "https://github.com/getgauge/xml-report/releases/download/v0.5.2/xml-report-0.5.2-darwin.x86_64.zip",
-    "hash": "sha256-YVH9Eh9EVDdJp8F/PXMz4egVpo8ULJmvWjWHH4iH2iI="
-  },
-  "aarch64-darwin": {
-    "url": "https://github.com/getgauge/xml-report/releases/download/v0.5.2/xml-report-0.5.2-darwin.arm64.zip",
-    "hash": "sha256-UW3Axcti8r9dEfiupj2r+mcLGpFBwYQf/7mDNyynReE="
-  },
-  "aarch64-linux": {
-    "url": "https://github.com/getgauge/xml-report/releases/download/v0.5.2/xml-report-0.5.2-linux.arm64.zip",
-    "hash": "sha256-cJ4Pfkmw0ISczvOo/ZOE0bV00gww92S3dscBZtn0G9o="
-  },
-  "x86_64-linux": {
-    "url": "https://github.com/getgauge/xml-report/releases/download/v0.5.2/xml-report-0.5.2-linux.x86_64.zip",
-    "hash": "sha256-00F4MIN9P5QL4PApFl6UG4bU3g0G7y/qGNMqJWyelR4="
-  }
-}
diff --git a/pkgs/development/tools/gauge/plugins/xml-report/default.nix b/pkgs/development/tools/gauge/plugins/xml-report/default.nix
deleted file mode 100644
index 154c2f3de244..000000000000
--- a/pkgs/development/tools/gauge/plugins/xml-report/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  lib,
-  makeGaugePlugin,
-}:
-makeGaugePlugin {
-  pname = "xml-report";
-  data = lib.importJSON ./data.json;
-
-  repo = "getgauge/xml-report";
-  releasePrefix = "xml-report-";
-
-  meta = {
-    description = "XML report generation plugin for Gauge";
-    homepage = "https://github.com/getgauge/xml-report/";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ marie ];
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    platforms = [
-      "x86_64-darwin"
-      "aarch64-darwin"
-      "aarch64-linux"
-      "x86_64-linux"
-    ];
-  };
-}
diff --git a/pkgs/development/tools/gauge/wrapper.nix b/pkgs/development/tools/gauge/wrapper.nix
deleted file mode 100644
index fcdfcaacb277..000000000000
--- a/pkgs/development/tools/gauge/wrapper.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  gauge-unwrapped,
-  gauge,
-  makeWrapper,
-  stdenvNoCC,
-  lib,
-  xorg,
-  gaugePlugins,
-  plugins ? [ ],
-  runCommand,
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "gauge-wrapped";
-  inherit (gauge-unwrapped) version;
-
-  dontUnpack = true;
-
-  installPhase = ''
-    mkdir -p $out{bin,/share/gauge/{plugins,config}}
-    export NIX_GAUGE_IN_SANDBOX=true
-    export GAUGE_HOME=$(mktemp -d)
-
-    # run gauge to create config files
-    cd $(mktemp -d)
-    gauge init js || true
-
-    mkdir -p "$out/share/gauge/config"
-    mv "$GAUGE_HOME"/config/{gauge,template}.properties "$out/share/gauge/config"
-
-    export GAUGE_HOME="$out/share/gauge"
-
-    ${lib.concatMapStringsSep "\n" (plugin: ''
-      for plugin in "$(ls ${plugin}/share/gauge-plugins)"; do
-        echo Installing gauge plugin $plugin
-        mkdir -p "$GAUGE_HOME/plugins/$plugin"
-        # Use lndir here
-        # gauge checks for a directory, which fails if it's a symlink
-        # It's easier to link this with lndir, than patching an upstream dependency
-        lndir "${plugin}/share/gauge-plugins/$plugin" "$GAUGE_HOME/plugins/$plugin"
-      done
-    '') plugins}
-
-    makeWrapper ${gauge-unwrapped}/bin/gauge $out/bin/gauge \
-      --set GAUGE_HOME "$GAUGE_HOME"
-  '';
-
-  nativeBuildInputs = [
-    gauge-unwrapped
-    makeWrapper
-    xorg.lndir
-  ];
-
-  passthru = {
-    withPlugins = f: gauge.override { plugins = f gaugePlugins; };
-    fromManifest =
-      path:
-      let
-        manifest = lib.importJSON path;
-        requiredPlugins = with manifest; [ Language ] ++ Plugins;
-        manifestPlugins =
-          plugins:
-          map (name: plugins.${name} or (throw "Gauge plugin ${name} is not available!")) requiredPlugins;
-      in
-      gauge.withPlugins manifestPlugins;
-    # Builds gauge with all plugins and checks for successful installation
-    tests.allPlugins = gaugePlugins.testGaugePlugins {
-      plugins = lib.filter lib.isDerivation (lib.attrValues gaugePlugins);
-    };
-  };
-
-  inherit (gauge-unwrapped) meta;
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f588d01d107..62de1823af7b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3050,9 +3050,7 @@ with pkgs;
     garage_1_x
     ;
 
-  gauge-unwrapped = callPackage ../development/tools/gauge { };
-  gauge = callPackage ../development/tools/gauge/wrapper.nix { };
-  gaugePlugins = recurseIntoAttrs (callPackage ../development/tools/gauge/plugins { });
+  gaugePlugins = recurseIntoAttrs (callPackage ../by-name/ga/gauge/plugins { });
 
   gawd = python3Packages.toPythonApplication python3Packages.gawd;
 
