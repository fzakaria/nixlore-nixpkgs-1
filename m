From: "Rucadi" <Ruben.cano96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Compiler explorer with compilers (#6)
Date: Thu, 22 Feb 2024 20:51:14 +0000
Message-ID: <290706.patch.4a4071eaeb1f@nixpkgs.nixlore.dev>
In-Reply-To: <290706@nixpkgs.nixlore.dev>
References: <290706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290706/commits/4a4071eaeb1f370de1db566c3c5c2ae1c13b7d78
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Separate base module and cpp/gcc module

* stash

* fix build using chdir

* Imitate Python3/Kodi withPacakges to allow wrapping configuration

---------

Co-authored-by: rina <k@rina.fyi>
---
 .../co/compiler-explorer/cfg/c-cpp.nix        | 138 -----------------
 .../cfg/compiler-explorer-execution.nix       |  14 --
 .../cfg/compiler-explorer.nix                 |  89 -----------
 pkgs/by-name/co/compiler-explorer/cfg/go.nix  |  26 ----
 .../co/compiler-explorer/cfg/python3.nix      |  33 ----
 .../by-name/co/compiler-explorer/cfg/rust.nix |  39 -----
 .../co/compiler-explorer/cfg/utils.nix        |  41 -----
 pkgs/by-name/co/compiler-explorer/package.nix | 143 ++----------------
 .../co/compiler-explorer/unwrapped.nix        | 111 ++++++++++++++
 pkgs/by-name/co/compiler-explorer/utils.nix   |  33 ++++
 pkgs/by-name/co/compiler-explorer/wrapper.nix |  31 ++++
 11 files changed, 186 insertions(+), 512 deletions(-)
 delete mode 100644 pkgs/by-name/co/compiler-explorer/cfg/c-cpp.nix
 delete mode 100644 pkgs/by-name/co/compiler-explorer/cfg/compiler-explorer-execution.nix
 delete mode 100644 pkgs/by-name/co/compiler-explorer/cfg/compiler-explorer.nix
 delete mode 100644 pkgs/by-name/co/compiler-explorer/cfg/go.nix
 delete mode 100644 pkgs/by-name/co/compiler-explorer/cfg/python3.nix
 delete mode 100644 pkgs/by-name/co/compiler-explorer/cfg/rust.nix
 delete mode 100644 pkgs/by-name/co/compiler-explorer/cfg/utils.nix
 create mode 100644 pkgs/by-name/co/compiler-explorer/unwrapped.nix
 create mode 100644 pkgs/by-name/co/compiler-explorer/utils.nix
 create mode 100644 pkgs/by-name/co/compiler-explorer/wrapper.nix

diff --git a/pkgs/by-name/co/compiler-explorer/cfg/c-cpp.nix b/pkgs/by-name/co/compiler-explorer/cfg/c-cpp.nix
deleted file mode 100644
index f699f62a9d4c..000000000000
--- a/pkgs/by-name/co/compiler-explorer/cfg/c-cpp.nix
+++ /dev/null
@@ -1,138 +0,0 @@
-{ utils
-, writeText
-, defaultGcc
-, defaultClang
-, gcc48
-, gcc49
-, gcc6
-, gcc7
-, gcc8
-, gcc9
-, gcc10
-, gcc11
-, gcc12
-, gcc13
-, clang_9
-, clang_11
-, clang_12
-, clang_13
-, clang_14
-, clang_15
-, clang_16
-, clang_17
-, lld_17
-, llvmPackages_17
-, isC ? true
-}:
-let
-  gccVersions = [ gcc48 gcc49 gcc6 gcc7 gcc8 gcc9 gcc10 gcc11 gcc12 gcc13 ];
-  clangVersions = [ clang_9 clang_11 clang_12 clang_13 clang_14 clang_15 clang_16 clang_17 ];
-  gccCommand = if isC then "gcc" else "g++";
-  clangCommand = if isC then "clang" else "clang++";
-  compilerType = if isC then "c" else "c++";
-
-  gccEntries = utils.mapCompilerToEntry gccVersions "gcc" gccCommand;
-  clangEntries = utils.mapCompilerToEntry clangVersions "clang" clangCommand;
-
-  c_cpp =
-    {
-      compilers = "&gcc:&clang";
-      group =
-        {
-          gcc = {
-            compilers = utils.ce_configuredCompilersListFromEntries gccEntries;
-            compilerCategories = "gcc";
-          };
-          clang = {
-            compilers = utils.ce_configuredCompilersListFromEntries clangEntries;
-            intelAsm = "-mllvm --x86-asm-syntax=intel";
-            compilerType = "clang";
-            compilerCategories = "clang";
-          };
-        };
-
-      tools =
-        {
-          clangquery =
-            {
-              exe = "${defaultClang}/bin/clang-query";
-              name = "clang-query";
-              type = "independent";
-              class = "clang-query-tool";
-              stdinHint = "Query commands";
-            };
-
-          lld = {
-            name = "ldd";
-            exe = "${lld_17}/bin/lld_17";
-            type = "postcompilation";
-            class = "readelf-tool";
-            exclude = "djggp";
-            stdinHint = "disabled";
-          };
-
-          readelf =
-            {
-              name = "readelf";
-              exe = "${defaultGcc}/bin/readelf";
-              type = "postcompilation";
-              class = "readelf-tool";
-              exclude = "djggp";
-              stdinHint = "disabled";
-            };
-
-          nm =
-            {
-              name = "nm";
-              exe = "${defaultGcc}/bin/nm";
-              type = "postcompilation";
-              class = "nm-tool";
-              exclude = "djggp";
-              stdinHint = "disabled";
-            };
-          strings =
-            {
-              name = "strings";
-              exe = "${defaultGcc}/bin/strings";
-              type = "postcompilation";
-              class = "strings-tool";
-              exclude = "djggp";
-              stdinHint = "disabled";
-            };
-
-          llvmdwarfdumpdefault =
-            {
-              name = "llvm-dwarfdump";
-              exe = "${llvmPackages_17.bintools-unwrapped}/bin/llvm-dwarfdump";
-              type = "postcompilation";
-              class = "llvm-dwarfdump-tool";
-              stdinHint = "disabled";
-            };
-        };
-
-
-      defaultCompiler = "${(utils.compilerEntry defaultGcc "gcc" gccCommand).entry}";
-      postProcess = "";
-      demangler = "${defaultGcc}/bin/c++filt";
-      demanglerType = "cpp";
-      objdumper = "${defaultGcc}/bin/objdump";
-      options = "";
-      supportsBinary = "true";
-      supportsBinaryObject = "true";
-      binaryHideFuncRe = "^(__.*|_(init|start|fini)|(de)?register_tm_clones|call_gmon_start|frame_dummy|\.plt.*|_dl_relocate_static_pie)$";
-      needsMulti = "false";
-      stubRe = ''\bmain\b'';
-      stubText = "int main(void){return 0;/*stub provided by Compiler Explorer*/}";
-      supportsLibraryCodeFilter = "true";
-
-      libs = "";
-
-    };
-
-in
-writeText "${compilerType}.defaults.properties" ''
-  ${utils.attrToDot c_cpp }
-  ${utils.ce_configuredCompilerNameAndBinaryListFromEntries "compiler" gccEntries}
-  ${utils.ce_configuredCompilerNameAndBinaryListFromEntries "compiler" clangEntries}
-  tools=clangquery:lld:readelf:nm:strings:llvmdwarfdumpdefault
-''
diff --git a/pkgs/by-name/co/compiler-explorer/cfg/compiler-explorer-execution.nix b/pkgs/by-name/co/compiler-explorer/cfg/compiler-explorer-execution.nix
deleted file mode 100644
index 7cf19c4829e1..000000000000
--- a/pkgs/by-name/co/compiler-explorer/cfg/compiler-explorer-execution.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ writeText
-, utils
-}:
-let
-  execution = {
-    sandboxType = "none";
-    executionType = "none";
-    cewrapper.config.sandbox = "etc/cewrapper/user-execution.json";
-    cewrapper.config.execute = "etc/cewrapper/compilers-and-tools.json";
-  };
-in
-writeText "execution.defaults.properties" ''
-  ${utils.attrToDot execution}
-''
diff --git a/pkgs/by-name/co/compiler-explorer/cfg/compiler-explorer.nix b/pkgs/by-name/co/compiler-explorer/cfg/compiler-explorer.nix
deleted file mode 100644
index b5289d59dc65..000000000000
--- a/pkgs/by-name/co/compiler-explorer/cfg/compiler-explorer.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{ lib
-, writeText
-, utils
-, defaultGcc
-, cmake
-, coreutils
-, python3Full
-}:
-let
-  settings =
-    {
-      timeouts = {
-        compileTimeoutMs = 20000;
-        binaryExecTimeoutMs = 10000;
-        compilationEnvTimeoutMs = 300000;
-        compilationStaleAfterMs = 100000;
-      };
-
-      cache =
-        {
-          cacheConfig = "InMemory(50)";
-          executableCacheConfig = "InMemory(50)";
-          compilerCacheConfig = "OnDisk(/tmp/compiler-explorer-cache,1024)";
-        };
-
-      storage =
-        {
-          storageSolution = "local";
-          localStorageFolder = "/tmp/compiler-explorer-storage/";
-        };
-
-
-      tools =
-        {
-          python3 = "${lib.getExe python3Full}";
-          cmake = "${cmake}/bin/cmake";
-          useninja = "false";
-          ld = "${defaultGcc}/bin/ld";
-          readElf = "${defaultGcc}/bin/readelf";
-          mkfido = "${coreutils}/bin/mkfifo";
-          headptrackPath = "";
-          ldPath = "\${exePath}/../lib|\${exePath}/../lib32|\${exePath}/../lib64";
-          demanglerType = "default";
-          objdumperType = "default";
-          cvCompilerCountMax = 15;
-          ceToolsPath = "../compiler-explorer-tools";
-        };
-
-      misc =
-        {
-          defaultSource = "builtin";
-          apiMaxAgeSecs = 600;
-          maxConcurrentCompiles = 4;
-          staticMaxAgeSecs = 1;
-          maxUploadSize = "16mb";
-          supportsExecute = "true";
-          optionsAllowedRe = ".*";
-
-          delayCleanup = "false";
-          thirdPartyIntegrationEnabled = "true";
-          statusTrackingEnabled = "false";
-          showSponsors = "false";
-          textBanner = "Compiler Explorer for NIX";
-        };
-
-      privacy = {
-        cookiePolicyEnabled = "false";
-        privacyPolicyEnabled = "false";
-      };
-
-      remote = {
-        allowedShortUrlHostRe = "^([-a-z.]+\.)?(xania|godbolt)\.org$";
-        googleShortLinkRewrite = "^https?://goo.gl/(.*)$|https://godbolt.org/g/$1";
-        urlShortenService = "default";
-        supportsLibraryCodeFilter = "false";
-        remoteStorageServer = "https://godbolt.org";
-      };
-    };
-
-in
-writeText "compiler-explorer.defaults.properties" ''
-  ${utils.attrToDot settings.timeouts}
-  ${utils.attrToDot settings.cache}
-  ${utils.attrToDot settings.storage}
-  ${utils.attrToDot settings.tools}
-  ${utils.attrToDot settings.misc}
-  ${utils.attrToDot settings.privacy}
-  ${utils.attrToDot settings.remote}
-''
diff --git a/pkgs/by-name/co/compiler-explorer/cfg/go.nix b/pkgs/by-name/co/compiler-explorer/cfg/go.nix
deleted file mode 100644
index 52348c617c87..000000000000
--- a/pkgs/by-name/co/compiler-explorer/cfg/go.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ utils
-, writeText
-, defaultGcc
-, gccgo13
-}:
-let
-
-
-  gocfg = {
-    compilers = "&go";
-    group.go.compilers = "godefault";
-    compiler.godefault.exe = "${gccgo13}/bin/gccgo";
-    compiler.godefault.name = "go ${gccgo13.version}";
-    defaultCompiler = "godefault";
-    objdumper = "${defaultGcc}/bin/objdump";
-    supportsBinary = "true";
-    binaryHideFuncRe = ''^(_.*|(de)?register_tm_clones|frame_dummy|.*@plt)$'';
-    stubRe = ''\bfunc\s+main\b'';
-    stubText = "func main() {/*stub provided by Compiler Explorer*/}";
-
-  };
-
-in
-writeText "go.defaults.properties" ''
-  ${utils.attrToDot gocfg }
-''
diff --git a/pkgs/by-name/co/compiler-explorer/cfg/python3.nix b/pkgs/by-name/co/compiler-explorer/cfg/python3.nix
deleted file mode 100644
index e093fb3d8cd2..000000000000
--- a/pkgs/by-name/co/compiler-explorer/cfg/python3.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ utils
-, writeText
-, defaultGcc
-, python3Full
-}:
-let
-
-
-  pythoncfg = {
-    compilers = "&python";
-    group.python.compilers = "pythondefault";
-    compiler.pythondefault.exe = "${python3Full}/bin/python";
-    compiler.pythondefault.name = "python ${python3Full.version}";
-    defaultCompiler = "pythondefault";
-    instructionSet = "python";
-    supportsBinary = "false";
-    interpreted = "true";
-    compilerType = "python";
-    objdumper = "";
-    demangler = "";
-    postProcess = "";
-    options = "";
-    needsMulti = "false";
-    supportsExecute = "true";
-    stubText = "def main():";
-    disasmScript = "";
-  };
-
-in
-writeText "python.defaults.properties" ''
-  ${utils.attrToDot pythoncfg }
-
-''
diff --git a/pkgs/by-name/co/compiler-explorer/cfg/rust.nix b/pkgs/by-name/co/compiler-explorer/cfg/rust.nix
deleted file mode 100644
index 8c7acc9a38d1..000000000000
--- a/pkgs/by-name/co/compiler-explorer/cfg/rust.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ utils
-, writeText
-, defaultGcc
-, rustc
-, rustfilt
-}:
-let
-  rust =
-    {
-      supportsBinary = "true";
-      objdumper = "${defaultGcc}/bin/objdump";
-      stubRe = ''\bmain\b'';
-      stubText = ''pub fn main() {/*stub provided by Compiler Explorer*/}'';
-      binaryHideFuncRe = ''^(_.*|call_gmon_start|(de)?register_tm_clones|frame_dummy|.*@plt.*)$'';
-      versionFlag = "-vV";
-      libs = "";
-
-      compilers = "&rust";
-      linker = "${defaultGcc}/bin/gcc";
-      defaultCompiler = "rust";
-      demangler = "${rustfilt}/bin/rustfilt";
-      group.rust.compilers = "rust";
-      group.rust.compilerType = "rust";
-      group.rust.isSemVer = "true";
-      group.rust.unwiseOptions = "-Ctarget-cpu=native|target-cpu=native";
-      group.rust.baseName = "rustc";
-      group.rust.licenseLink = "https://github.com/rust-lang/rust/blob/master/COPYRIGHT";
-      group.rust.licenseName = "Dual-licensed under Apache 2.0 and MIT terms";
-      group.rust.licensePreamble = "Rust is licensed under the Apache License, Version 2.0 or the MIT license";
-      group.rust.supportsBinary = "true";
-      group.rust.supportsBinaryObject = "true";
-      compiler.rust.exe = "${rustc}/bin/rustc";
-      compiler.rust.semver = "${rustc.version}";
-
-    };
-in
-writeText "rust.defaults.properties" ''
-  ${utils.attrToDot rust }
-''
diff --git a/pkgs/by-name/co/compiler-explorer/cfg/utils.nix b/pkgs/by-name/co/compiler-explorer/cfg/utils.nix
deleted file mode 100644
index 7bd8e9db559c..000000000000
--- a/pkgs/by-name/co/compiler-explorer/cfg/utils.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib, writeText, runCommand, python3Full }:
-rec {
-  attrToDot =
-    let
-      attrToDotHelper = prefix: x:
-        lib.concatStrings
-          (lib.mapAttrsToList
-            (k: v:
-              if builtins.elem (builtins.typeOf v) [ "string" "int" "float" ]
-              then "${prefix}${k}=${toString v}\n"
-              else attrToDotHelper "${prefix}${k}." v)
-            x);
-    in
-    attrToDotHelper "";
-
-  compilerEntry = (compilerPkg: compilerName: compilerBinary:
-    rec {
-      type = compilerName;
-      version = "${compilerPkg.version}";
-      entry = compilerBinary + "-" + compilerName + "-" + version;
-      visibleName = compilerName + " " + version;
-      compilerPath = "${compilerPkg}/bin/${compilerBinary}";
-    }
-  );
-  mapCompilerToEntry = (compilerList: compilerName: compilerBinary:
-    (map (compilerPkg: compilerEntry compilerPkg compilerName compilerBinary) compilerList)
-  );
-
-  ce_configuredCompilersListFromEntries = (entries: builtins.concatStringsSep ":" (map (entry: "${entry.entry}") entries));
-
-  ce_configuredCompilerNameAndBinaryListFromEntries =
-    prefix: lib.concatMapStrings
-      (entry:
-        attrToDot {
-          ${prefix}.${entry.entry} = {
-            exe = entry.compilerPath;
-            name = entry.visibleName;
-          };
-        });
-
-}
diff --git a/pkgs/by-name/co/compiler-explorer/package.nix b/pkgs/by-name/co/compiler-explorer/package.nix
index 2253c6fd1476..c4c88d63c727 100644
--- a/pkgs/by-name/co/compiler-explorer/package.nix
+++ b/pkgs/by-name/co/compiler-explorer/package.nix
@@ -1,134 +1,13 @@
-{ lib
-, stdenv
-, runCommand
-, writeText
-, buildNpmPackage
-, fetchFromGitHub
-, makeWrapper
-, python3Full
-, rsync
-, nodejs_20
-, typescript
-, cmake
-, coreutils
-, gcc48, gcc49, gcc6, gcc7, gcc8, gcc9, gcc10, gcc11, gcc12, gcc13, clang_9
-, clang_11, clang_12, clang_13, clang_14, clang_15, clang_16, clang_17
-, lld_17, llvmPackages_17
-, rustc, rustfilt
-, gccgo13
-}:
+{ callPackage, gcc13, nodejs, ... } @ args:
 let
-
-  utils = import ./cfg/utils.nix { inherit lib writeText runCommand python3Full; };
-  defaultGcc = gcc13;
-  defaultClang = clang_17;
-
-  cppConfigFile = import ./cfg/c-cpp.nix {
-    inherit writeText utils defaultGcc defaultClang gcc48 gcc49 gcc6 gcc7 gcc8 gcc9 gcc10 gcc11 gcc12 gcc13 clang_9
-      clang_11 clang_12 clang_13 clang_14 clang_15 clang_16 clang_17 lld_17 llvmPackages_17;
-    isC = false;
-  };
-
-  cConfigFile = import ./cfg/c-cpp.nix {
-    inherit writeText utils defaultGcc defaultClang gcc48 gcc49 gcc6 gcc7 gcc8 gcc9 gcc10 gcc11 gcc12 gcc13 clang_9
-      clang_11 clang_12 clang_13 clang_14 clang_15 clang_16 clang_17 lld_17 llvmPackages_17;
-    isC = true;
-  };
-
-  rustConfigFile = import ./cfg/rust.nix {
-    inherit defaultGcc rustc rustfilt writeText utils;
-  };
-
-  goConfigFile = import ./cfg/go.nix {
-    inherit defaultGcc gccgo13 writeText utils;
-  };
-
-  pythonConfigFile = import ./cfg/python3.nix {
-    inherit defaultGcc python3Full writeText utils;
-  };
-
-  ceConfigFile = import ./cfg/compiler-explorer.nix {
-    inherit lib writeText utils python3Full defaultGcc cmake coreutils;
-  };
-  executionConfigFile = import ./cfg/compiler-explorer-execution.nix {
-    inherit writeText utils;
-  };
-
+  unwrapped = callPackage ./unwrapped.nix (removeAttrs args [ "callPackage" ]);
 in
-buildNpmPackage rec {
-
-  pname = "compiler-explorer";
-  version = "10723";
-  src = fetchFromGitHub {
-    owner = "compiler-explorer";
-    repo = "compiler-explorer";
-    rev = "gh-${version}";
-    hash = "sha256-e8G1WNII61FWGscxSTlB2GvDP5e3945AslDP2h4jr2k=";
-  };
-  npmDepsHash = "sha256-8e8JtVeJXx1NxwYlN4SRJB2K/RJv9plnAwlRNWHWD1M=";
-
-  nativeBuildInputs = [ nodejs_20 typescript rsync ];
-  dontNpmBuild = true;
-  dontNpmInstall = true;
-  CYPRESS_INSTALL_BINARY = 0;
-  NODE_DIR = "${nodejs_20}";
-  postPatch = ''
-    rm Makefile
-    cp etc/config/sponsors.yaml .
-    cp etc/config/site-templates.conf .
-    rm -rf etc/config/*
-    mv sponsors.yaml etc/config/
-    mv site-templates.conf etc/config/
-  '';
-
-  buildPhase = ''
-    rm -rf out
-    rm -rf lib/storage/data
-    mkdir -p out/dist
-    cp -R etc out/dist/
-    cp -R examples out/dist/
-    cp -R views out/dist/
-    cp -R types out/dist/
-    cp -R package.json out/dist/
-    cp -R package-lock.json  out/dist/
-
-    # Set up and build and webpack everything
-    npm install --no-audit
-    npm run webpack
-    npm run ts-compile
-
-    # Now install only the production dependencies in our output directory
-    cd out/dist
-    npm install --no-audit --ignore-scripts --production
-    cd ../..
-    rsync -av out/dist/ $out/
-    rsync -av out/webpack/static/ $out/static/
-  '';
-
-
-  installPhase = ''
-    cd $out
-    cp ${ceConfigFile} etc/config/compiler-explorer.defaults.properties
-    cp ${executionConfigFile} etc/config/execution.defaults.properties
-    cp ${cConfigFile} etc/config/c.defaults.properties
-    cp ${cppConfigFile} etc/config/c++.defaults.properties
-    cp ${rustConfigFile} etc/config/rust.defaults.properties
-    cp ${pythonConfigFile} etc/config/python.defaults.properties
-    cp ${goConfigFile} etc/config/go.defaults.properties
-
-    makeWrapper ${nodejs_20}/bin/node bin/compiler-explorer \
-        --chdir "$out" \
-        --add-flags ./app.js \
-        --add-flags "--webpackContent ./static" \
-        --set NODE_ENV production
-  '';
-
-  meta = with lib; {
-    description = "Compiler Explorer Is an interactive compiler exploration website. Edit code in C, C++, Rust, python, go and compile it in real time" ;
-    homepage = "https://github.com/compiler-explorer/compiler-explorer";
-    maintainers = with maintainers; [ rucadi ];
-    platforms = platforms.all;
-    license = licenses.bsd2;
-    mainProgram = "compiler-explorer";
-  };
-}
+  unwrapped.overrideAttrs (oldAttrs: {
+    passthru = oldAttrs.passthru // {
+      withCompilers = func: callPackage ./wrapper.nix {
+        compiler-explorer = unwrapped;
+        compiler-explorer-compilers = {gcc = [gcc13];};
+        nodejs = nodejs;
+      };
+    };
+  })
diff --git a/pkgs/by-name/co/compiler-explorer/unwrapped.nix b/pkgs/by-name/co/compiler-explorer/unwrapped.nix
new file mode 100644
index 000000000000..b4c79003b334
--- /dev/null
+++ b/pkgs/by-name/co/compiler-explorer/unwrapped.nix
@@ -0,0 +1,111 @@
+{ lib
+, stdenv
+, runCommandNoCC
+, callPackage
+, writeText
+, writeTextDir
+, buildNpmPackage
+, fetchFromGitHub
+, makeWrapper
+, python3
+, rsync
+, nodejs
+, typescript
+, cmake
+, coreutils
+, binutils
+, ...
+}:
+let
+  utils = callPackage ./utils.nix {};
+
+  /** Defines the configuration files. Within this attrset, each key will create a
+      new properties file at "etc/config/<key>.nix.properties" */
+  base-configs = {
+    execution = {
+      cewrapper.config.sandbox = "etc/cewrapper/user-execution.json";
+      cewrapper.config.execute = "etc/cewrapper/compilers-and-tools.json";
+    };
+
+    compiler-explorer = {
+      compilerCacheConfig = "OnDisk(/tmp/compiler-explorer-cache,1024)";
+
+      storageSolution = "local";
+      localStorageFolder = "/tmp/compiler-explorer-storage/";
+
+      python3 = "${python3.interpreter}";
+      cmake = "${lib.getExe cmake}";
+      ld = "${lib.getBin binutils}/bin/ld";
+      readelf = "${lib.getBin binutils}/bin/readelf";
+      mkfifo = "${lib.getBin coreutils}/bin/mkfifo";
+
+      textBanner = "Compiler Explorer for Nix";
+    };
+  };
+in
+buildNpmPackage rec {
+
+  pname = "compiler-explorer";
+  version = "10945";
+
+  src = fetchFromGitHub {
+    owner = "compiler-explorer";
+    repo = "compiler-explorer";
+    rev = "gh-${version}";
+    hash = "sha256-U0nUYxPzzGt1zrx2k3foRh20I8sPjJMD8eVgHVwMUxk=";
+  };
+
+  npmDepsHash = "sha256-k17w17udlFf+GkGURyadZknSocYp9PTkf+8LiuTLaFk=";
+
+  nativeBuildInputs = [ ];
+
+  CYPRESS_INSTALL_BINARY = 0;
+
+  # see: https://github.com/compiler-explorer/compiler-explorer/blob/main/etc/scripts/build-dist.sh
+  buildPhase = ''
+    runHook preBuild
+
+    npm run webpack
+    npm run ts-compile
+
+    runHook postBuild
+  '';
+
+  preInstall = ''
+    cp -vR ./etc $etc
+    cp -vR -L ${utils.makeConfigs base-configs}/. $etc/.
+
+    for f in $etc/config/*.nix.properties; do
+      substituteAllInPlace $f
+    done
+
+    rm -rf $etc/scripts/util/test
+  '';
+
+  postInstall = ''
+    installed=$out/lib/node_modules/compiler-explorer
+
+    # trim file size, following upstream's build-dist.sh
+    rm -rf $installed/node_modules/.cache/ $installed/node_modules/monaco-editor/
+    find $installed/node_modules -name \*.ts -delete
+
+    cp -rv out $installed
+    ln -sv $installed/examples $installed/out/dist
+    ln -sv $installed/views $installed/out/dist
+    ln -sv $etc $installed/out/dist/etc
+  '';
+
+  # out is for main program files. etc stores the default ./etc/ configuration files.
+  outputs = [ "out" "etc" ];
+
+  passthru.utils = utils;
+
+  meta = with lib; {
+    description = "Compiler Explorer is an interactive compiler exploration website. Edit code in C, C++, Rust, python, go and compile it in real time" ;
+    homepage = "https://github.com/compiler-explorer/compiler-explorer";
+    maintainers = with maintainers; [ rucadi ];
+    platforms = platforms.all;
+    license = licenses.bsd2;
+    mainProgram = "compiler-explorer";
+  };
+}
diff --git a/pkgs/by-name/co/compiler-explorer/utils.nix b/pkgs/by-name/co/compiler-explorer/utils.nix
new file mode 100644
index 000000000000..dbf7ea2b34a5
--- /dev/null
+++ b/pkgs/by-name/co/compiler-explorer/utils.nix
@@ -0,0 +1,33 @@
+{ lib
+, symlinkJoin
+, writeTextDir
+}:
+
+rec {
+  attrToDot =
+    let
+      attrToDotHelper = prefix: x:
+        lib.concatStrings
+          (lib.mapAttrsToList
+            (k: v:
+              if builtins.elem (builtins.typeOf v) [ "string" "int" "float" ]
+              then "${prefix}${k}=${toString v}\n"
+              else attrToDotHelper "${prefix}${k}." v)
+            x);
+    in
+    attrToDotHelper "";
+
+  /** Constructs configuration files from a config attrset.
+      Within this attrset, each key will create a new properties file
+      at "etc/config/<key>.nix.properties" */
+  makeConfigs = configs: symlinkJoin {
+    name = "compiler-explorer-etc-config";
+    paths =
+      lib.mapAttrsToList
+        (k: v: writeTextDir
+          "config/${k}.nix.properties"
+          (attrToDot v))
+        configs;
+  };
+
+}
diff --git a/pkgs/by-name/co/compiler-explorer/wrapper.nix b/pkgs/by-name/co/compiler-explorer/wrapper.nix
new file mode 100644
index 000000000000..4b59b512714c
--- /dev/null
+++ b/pkgs/by-name/co/compiler-explorer/wrapper.nix
@@ -0,0 +1,31 @@
+{ lib, makeWrapper, buildEnv, compiler-explorer, compiler-explorer-compilers, callPackage, nodejs }:
+let
+ 
+ gcc = if builtins.hasAttr "gcc" 
+                 compiler-explorer-compilers
+              then compiler-explorer.compilers.gcc else [];
+ clang = if builtins.hasAttr "clang" 
+                 compiler-explorer-compilers
+              then compiler-explorer.compilers.clang else [];
+
+in
+buildEnv {
+  name = "${compiler-explorer.name}-env";
+
+  nativeBuildInputs = [ makeWrapper ];
+  paths = [ compiler-explorer ];
+  postBuild = ''
+    installed=${compiler-explorer}/lib/node_modules/compiler-explorer
+    mkdir -p $out/bin
+    makeWrapper ${nodejs}/bin/node $out/bin/compiler-explorer \
+      --chdir $installed/out/dist \
+      --set NODE_ENV production \
+      --set-default COMPILER_EXPLORER_ETC ${compiler-explorer}/etc \
+      --add-flags $installed/out/dist/app.js \
+      --add-flags --dist \
+      --add-flags "--webpackContent $installed/out/webpack/static" \
+      --add-flags "--env nix" \
+      --add-flags '--rootDir $COMPILER_EXPLORER_ETC'
+  '';
+
+}
\ No newline at end of file
