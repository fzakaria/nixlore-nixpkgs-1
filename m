From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] catnap: init at 2.1.1
Date: Sat, 24 May 2025 17:19:34 +0000
Message-ID: <410591.patch.f869a118acfd@nixpkgs.nixlore.dev>
In-Reply-To: <410591@nixpkgs.nixlore.dev>
References: <410591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410591/commits/f869a118acfde5ae7a39d920342793e5a69884fa
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ca/catnap/fallback-config.patch |  59 ++++++++++
 pkgs/by-name/ca/catnap/package.nix           | 107 +++++++++++++++++++
 2 files changed, 166 insertions(+)
 create mode 100644 pkgs/by-name/ca/catnap/fallback-config.patch
 create mode 100644 pkgs/by-name/ca/catnap/package.nix

diff --git a/pkgs/by-name/ca/catnap/fallback-config.patch b/pkgs/by-name/ca/catnap/fallback-config.patch
new file mode 100644
index 000000000000..15f7d41beef6
--- /dev/null
+++ b/pkgs/by-name/ca/catnap/fallback-config.patch
@@ -0,0 +1,59 @@
+diff --git a/scripts/test_config.toml b/scripts/test_config.toml
+index 08d189c..b074663 100644
+--- a/scripts/test_config.toml
++++ b/scripts/test_config.toml
+@@ -11,8 +11,8 @@ kernel    = {icon = ">", name = "kernel", color = "(MA)"}
+ desktop   = {icon = ">", name = "desktp", color = "(CN)"}
+ terminal  = {icon = ">", name = "term", color = "(RD)"}
+ shell     = {icon = ">", name = "shell", color = "(MA)"}
+-packages  = {icon = ">", name = "packages", color = "(GN)"}
+-weather   = {icon = ">", name = "weather", color = "(BE)"}
++# packages  = {icon = ">", name = "packages", color = "(GN)"}
++# weather   = {icon = ">", name = "weather", color = "(BE)"}
+ gpu       = {icon = ">", name = "gpu", color = "(MA)"}
+ cpu       = {icon = ">", name = "cpu", color = "(RD)"}
+ disk_0    = {icon = ">", name = "disk", color = "(GN)"}
+diff --git a/src/catnaplib/global/config.nim b/src/catnaplib/global/config.nim
+index 0b929fb..e883d5e 100644
+--- a/src/catnaplib/global/config.nim
++++ b/src/catnaplib/global/config.nim
+@@ -18,16 +18,18 @@ proc isImageTerm(): bool =
+         term = getEnv("TERM")
+     return (term in VALID_TERMS or "iTerm" in term or "WezTerm" in term or "mintty" in term or "kitty" in term)
+
+-proc LoadConfig*(cfgPath: string, dstPath: string): Config =
++proc LoadConfig*(cfgArg: string, dstArg: string): Config =
++    var cfgPath = cfgArg
++    var dstPath = dstArg
+     # Lads a config file and validates it
+
+     # Validate the config file
+     if not fileExists(cfgPath):
+-        logError(&"{cfgPath} - file not found!")
+-    
++        cfgPath = "@out@/share/config/config.toml"
++
+     # Validate the art file
+     if not fileExists(dstPath):
+-        logError(&"{dstPath} - file not found!")
++        dstPath = "@out@/share/config/distros.toml"
+
+     let tcfg = parsetoml.parseFile(cfgPath)
+     let tdistros = parsetoml.parseFile(dstPath)
+diff --git a/src/catnaplib/global/definitions.nim b/src/catnaplib/global/definitions.nim
+index 6b30857..a88fb71 100644
+--- a/src/catnaplib/global/definitions.nim
++++ b/src/catnaplib/global/definitions.nim
+@@ -140,9 +140,10 @@ const
+         "homebrew": "brew list | wc -l",
+     }.toOrderedTable
+
++var
+     # Files / Dirs
+-    CONFIGPATH*   = static: joinPath(getConfigDir(), "catnap/config.toml")
+-    DISTROSPATH*  = static: joinPath(getConfigDir(), "catnap/distros.toml")
++    CONFIGPATH*   = joinPath(getConfigDir(), "catnap/config.toml")
++    DISTROSPATH*  = joinPath(getConfigDir(), "catnap/distros.toml")
+
+
+ proc getCachePath*(): string =
diff --git a/pkgs/by-name/ca/catnap/package.nix b/pkgs/by-name/ca/catnap/package.nix
new file mode 100644
index 000000000000..c2b4e563f678
--- /dev/null
+++ b/pkgs/by-name/ca/catnap/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  makeWrapper,
+  nixosTests,
+  installShellFiles,
+  writableTmpDirAsHomeHook,
+
+  nim,
+  curl,
+  gzip,
+  gitMinimal,
+  viu,
+  figlet,
+  pcre2,
+  usbutils,
+  pciutils,
+}:
+# buildNimPackage doesn't work because there is no .nimble file
+stdenv.mkDerivation (finalAttrs: {
+  pname = "catnap";
+  version = "0-unstable-2024-11-19";
+
+  src = fetchFromGitHub {
+    owner = "iinsertNameHere";
+    repo = "catnap";
+    rev = "268e207ab39d217b6768229e371c9520688a3e68";
+    hash = "sha256-Q3Mjo3v9u6Y+CZA/08iTBBq5DmorfiDw1KEHQXvGaJE=";
+    leaveDotGit = true;
+    postFetch = ''
+      pushd $out
+      git rev-parse HEAD | tr -d '\n' > .commit-hash
+      rm -rf .git
+      popd
+    '';
+  };
+
+  postPatch = ''
+    substituteInPlace scripts/git-commit-id.sh \
+    --replace-fail '$(git rev-parse HEAD)' "$(cat .commit-hash)"
+    source ./scripts/git-commit-id.sh
+
+    # As we need the $out reference, we can't use `replaceVars` here.
+    cp ${./fallback-config.patch} fallback-config.patch
+    substituteInPlace fallback-config.patch \
+      --replace-fail '@out@' "$out"
+    patch -p1 < ./fallback-config.patch
+  '';
+
+  nativeBuildInputs = [
+    gzip
+    nim
+    gitMinimal
+    makeWrapper
+    installShellFiles
+    writableTmpDirAsHomeHook
+  ];
+
+  runtimeDependencies = [
+    pcre2
+    usbutils
+    figlet
+    viu
+    curl
+    pciutils
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    mkdir -p $out/bin $out/share $testsout
+    nim release
+    cp bin/catnap $out/bin
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    installManPage docs/catnap.1 docs/catnap.5
+    wrapProgram $out/bin/catnap \
+      --set PATH ${lib.makeBinPath finalAttrs.runtimeDependencies}
+    cp -r config $out/share
+    sed -i "s|./../bin/catnap|$out/bin/catnap|g" scripts/test-commandline-args.sh
+    sed -i "s|../config|$out/share/config|g" scripts/test-commandline-args.sh
+    sed -i "s|./test_config.toml|$testsout/scripts/test_config.toml|g" scripts/test-commandline-args.sh
+    cp -R scripts $testsout
+    runHook postInstall
+  '';
+
+  outputs = [
+    "out"
+    "testsout"
+  ];
+
+  # Tests don't run inside the sandbox they need a nixos system
+  doCheck = false; # false is the default
+  passthru.tests.nixosTest = nixosTests.catnap;
+
+  meta = {
+    description = "A highly customizable systemfetch written in nim";
+    homepage = "https://github.com/iinsertNameHere/catnap";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "catnap";
+    maintainers = with lib.maintainers; [ phanirithvij ];
+  };
+})
