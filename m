From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cbqn: move to by-name
Date: Tue, 25 Mar 2025 13:09:30 +0000
Message-ID: <393072.patch.f28473149655@nixpkgs.nixlore.dev>
In-Reply-To: <393072@nixpkgs.nixlore.dev>
References: <393072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393072/commits/f284731496553ea0ae81b291c071c0b360a5ca34
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cb/cbqn/package.nix              | 161 ++++++++++++++++++
 .../interpreters/bqn/cbqn/default.nix         | 161 ------------------
 pkgs/top-level/all-packages.nix               |  61 +++----
 3 files changed, 193 insertions(+), 190 deletions(-)
 create mode 100644 pkgs/by-name/cb/cbqn/package.nix
 delete mode 100644 pkgs/development/interpreters/bqn/cbqn/default.nix

diff --git a/pkgs/by-name/cb/cbqn/package.nix b/pkgs/by-name/cb/cbqn/package.nix
new file mode 100644
index 000000000000..8232f3a3a17f
--- /dev/null
+++ b/pkgs/by-name/cb/cbqn/package.nix
@@ -0,0 +1,161 @@
+{
+  lib,
+  fetchFromGitHub,
+  fixDarwinDylibNames,
+  libffi,
+  mbqn-source,
+  pkg-config,
+  stdenv,
+  # Boolean flags
+  enableReplxx ? false,
+  enableLibcbqn ? ((stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin) && !enableReplxx),
+  generateBytecode ? false,
+  # "Configurable" options
+  bqn-interpreter,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cbqn" + lib.optionalString (!generateBytecode) "-standalone";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "dzaima";
+    repo = "CBQN";
+    rev = "v${version}";
+    hash = "sha256-ZtajrH9bDIehZhNaKg1BOIXXE1Jo5p60inzlshcS4HU=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs =
+    [
+      pkg-config
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      fixDarwinDylibNames
+    ];
+
+  buildInputs = [
+    libffi
+  ];
+
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+  ];
+
+  buildFlags =
+    [
+      # interpreter binary
+      "o3"
+      "notui=1" # display build progress in a plain-text format
+      "REPLXX=${if enableReplxx then "1" else "0"}"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.avx2Support [
+      "has=avx2"
+    ]
+    ++ lib.optionals enableLibcbqn [
+      # embeddable interpreter as a shared lib
+      "shared-o3"
+    ];
+
+  outputs =
+    [
+      "out"
+    ]
+    ++ lib.optionals enableLibcbqn [
+      "lib"
+      "dev"
+    ];
+
+  dontConfigure = true;
+
+  doInstallCheck = true;
+
+  strictDeps = true;
+
+  postPatch = ''
+    sed -i '/SHELL =.*/ d' makefile
+    patchShebangs build/build
+  '';
+
+  preBuild =
+    ''
+      mkdir -p build/singeliLocal/
+      cp -r build/singeliSubmodule/* build/singeliLocal/
+    ''
+    + (
+      if generateBytecode then
+        ''
+          mkdir -p build/bytecodeLocal/gen
+          ${bqn-interpreter} ./build/genRuntime ${mbqn-source} build/bytecodeLocal/
+        ''
+      else
+        ''
+          mkdir -p build/bytecodeLocal/gen
+          cp -r build/bytecodeSubmodule/* build/bytecodeLocal/
+        ''
+    )
+    + lib.optionalString enableReplxx ''
+      mkdir -p build/replxxLocal/
+      cp -r build/replxxSubmodule/* build/replxxLocal/
+    '';
+
+  installPhase =
+    ''
+      runHook preInstall
+
+      mkdir -p $out/bin/
+      cp BQN -t $out/bin/
+      # note guard condition for case-insensitive filesystems
+      [ -e $out/bin/bqn ] || ln -s $out/bin/BQN $out/bin/bqn
+      [ -e $out/bin/cbqn ] || ln -s $out/bin/BQN $out/bin/cbqn
+    ''
+    + lib.optionalString enableLibcbqn ''
+      install -Dm644 include/bqnffi.h -t "$dev/include"
+      install -Dm755 libcbqn${stdenv.hostPlatform.extensions.sharedLibrary} -t "$lib/lib"
+    ''
+    + ''
+      runHook postInstall
+    '';
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    # main test suite from mlochbaum/BQN
+    $out/bin/BQN ${mbqn-source}/test/this.bqn
+
+    # CBQN tests that do not require compiling with test-only flags
+    $out/bin/BQN test/cmp.bqn
+    $out/bin/BQN test/equal.bqn
+    $out/bin/BQN test/copy.bqn
+    $out/bin/BQN test/bit.bqn
+    $out/bin/BQN test/hash.bqn
+    $out/bin/BQN test/squeezeValid.bqn
+    $out/bin/BQN test/squeezeExact.bqn
+    $out/bin/BQN test/various.bqn
+    $out/bin/BQN test/random.bqn
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    homepage = "https://github.com/dzaima/CBQN/";
+    description = "BQN implementation in C";
+    license = with lib.licenses; [
+      # https://github.com/dzaima/CBQN?tab=readme-ov-file#licensing
+      asl20
+      boost
+      gpl3Only
+      lgpl3Only
+      mit
+      mpl20
+    ];
+    mainProgram = "cbqn";
+    maintainers = with lib.maintainers; [
+      detegr
+      shnarazk
+      sternenseemann
+      synthetica
+    ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
deleted file mode 100644
index 8232f3a3a17f..000000000000
--- a/pkgs/development/interpreters/bqn/cbqn/default.nix
+++ /dev/null
@@ -1,161 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  fixDarwinDylibNames,
-  libffi,
-  mbqn-source,
-  pkg-config,
-  stdenv,
-  # Boolean flags
-  enableReplxx ? false,
-  enableLibcbqn ? ((stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin) && !enableReplxx),
-  generateBytecode ? false,
-  # "Configurable" options
-  bqn-interpreter,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cbqn" + lib.optionalString (!generateBytecode) "-standalone";
-  version = "0.9.0";
-
-  src = fetchFromGitHub {
-    owner = "dzaima";
-    repo = "CBQN";
-    rev = "v${version}";
-    hash = "sha256-ZtajrH9bDIehZhNaKg1BOIXXE1Jo5p60inzlshcS4HU=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs =
-    [
-      pkg-config
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      fixDarwinDylibNames
-    ];
-
-  buildInputs = [
-    libffi
-  ];
-
-  makeFlags = [
-    "CC=${stdenv.cc.targetPrefix}cc"
-  ];
-
-  buildFlags =
-    [
-      # interpreter binary
-      "o3"
-      "notui=1" # display build progress in a plain-text format
-      "REPLXX=${if enableReplxx then "1" else "0"}"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.avx2Support [
-      "has=avx2"
-    ]
-    ++ lib.optionals enableLibcbqn [
-      # embeddable interpreter as a shared lib
-      "shared-o3"
-    ];
-
-  outputs =
-    [
-      "out"
-    ]
-    ++ lib.optionals enableLibcbqn [
-      "lib"
-      "dev"
-    ];
-
-  dontConfigure = true;
-
-  doInstallCheck = true;
-
-  strictDeps = true;
-
-  postPatch = ''
-    sed -i '/SHELL =.*/ d' makefile
-    patchShebangs build/build
-  '';
-
-  preBuild =
-    ''
-      mkdir -p build/singeliLocal/
-      cp -r build/singeliSubmodule/* build/singeliLocal/
-    ''
-    + (
-      if generateBytecode then
-        ''
-          mkdir -p build/bytecodeLocal/gen
-          ${bqn-interpreter} ./build/genRuntime ${mbqn-source} build/bytecodeLocal/
-        ''
-      else
-        ''
-          mkdir -p build/bytecodeLocal/gen
-          cp -r build/bytecodeSubmodule/* build/bytecodeLocal/
-        ''
-    )
-    + lib.optionalString enableReplxx ''
-      mkdir -p build/replxxLocal/
-      cp -r build/replxxSubmodule/* build/replxxLocal/
-    '';
-
-  installPhase =
-    ''
-      runHook preInstall
-
-      mkdir -p $out/bin/
-      cp BQN -t $out/bin/
-      # note guard condition for case-insensitive filesystems
-      [ -e $out/bin/bqn ] || ln -s $out/bin/BQN $out/bin/bqn
-      [ -e $out/bin/cbqn ] || ln -s $out/bin/BQN $out/bin/cbqn
-    ''
-    + lib.optionalString enableLibcbqn ''
-      install -Dm644 include/bqnffi.h -t "$dev/include"
-      install -Dm755 libcbqn${stdenv.hostPlatform.extensions.sharedLibrary} -t "$lib/lib"
-    ''
-    + ''
-      runHook postInstall
-    '';
-
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    # main test suite from mlochbaum/BQN
-    $out/bin/BQN ${mbqn-source}/test/this.bqn
-
-    # CBQN tests that do not require compiling with test-only flags
-    $out/bin/BQN test/cmp.bqn
-    $out/bin/BQN test/equal.bqn
-    $out/bin/BQN test/copy.bqn
-    $out/bin/BQN test/bit.bqn
-    $out/bin/BQN test/hash.bqn
-    $out/bin/BQN test/squeezeValid.bqn
-    $out/bin/BQN test/squeezeExact.bqn
-    $out/bin/BQN test/various.bqn
-    $out/bin/BQN test/random.bqn
-
-    runHook postInstallCheck
-  '';
-
-  meta = {
-    homepage = "https://github.com/dzaima/CBQN/";
-    description = "BQN implementation in C";
-    license = with lib.licenses; [
-      # https://github.com/dzaima/CBQN?tab=readme-ov-file#licensing
-      asl20
-      boost
-      gpl3Only
-      lgpl3Only
-      mit
-      mpl20
-    ];
-    mainProgram = "cbqn";
-    maintainers = with lib.maintainers; [
-      detegr
-      shnarazk
-      sternenseemann
-      synthetica
-    ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1319f5d2667..78cb5d85502c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6764,10 +6764,33 @@ with pkgs;
 
   mbqn = bqn;
 
-  cbqn = cbqn-bootstrap.phase2;
-  cbqn-replxx = cbqn-bootstrap.phase2-replxx;
-  cbqn-standalone = cbqn-bootstrap.phase0;
-  cbqn-standalone-replxx = cbqn-bootstrap.phase0-replxx;
+  cbqn = callPackage ../by-name/cb/cbqn/package.nix {
+    inherit (buildPackages.cbqn-bootstrap) mbqn-source stdenv;
+    generateBytecode = true;
+    bqn-interpreter = "${lib.getExe' buildPackages.cbqn-bootstrap.phase0 "cbqn"}";
+  };
+
+  cbqn-replxx = callPackage ../by-name/cb/cbqn/package.nix {
+    inherit (buildPackages.cbqn-bootstrap) mbqn-source stdenv;
+    generateBytecode = true;
+    enableReplxx = true;
+    bqn-interpreter = "${lib.getExe' buildPackages.cbqn-bootstrap.phase0 "cbqn"}";
+  };
+
+  cbqn-standalone = callPackage ../by-name/cb/cbqn/package.nix {
+    inherit (buildPackages.cbqn-bootstrap) mbqn-source stdenv;
+    generateBytecode = false;
+    # Not really used, but since null can be dangerous...
+    bqn-interpreter = "${lib.getExe' buildPackages.mbqn "bqn"}";
+  };
+
+  cbqn-standalone-replxx = callPackage ../by-name/cb/cbqn/package.nix {
+    inherit (buildPackages.cbqn-bootstrap) mbqn-source stdenv;
+    enableReplxx = true;
+    generateBytecode = false;
+    # Not really used, but since null can be dangerous...
+    bqn-interpreter = "${lib.getExe' buildPackages.mbqn "bqn"}";
+  };
 
   # Below, the classic self-bootstrapping process
   cbqn-bootstrap = lib.dontRecurseIntoAttrs {
@@ -6785,39 +6808,19 @@ with pkgs;
 
     mbqn-source = buildPackages.mbqn.src;
 
-    phase0 = callPackage ../development/interpreters/bqn/cbqn {
-      inherit (cbqn-bootstrap) mbqn-source stdenv;
-      generateBytecode = false;
-      # Not really used, but since null can be dangerous...
-      bqn-interpreter = "${lib.getExe' buildPackages.mbqn "bqn"}";
-    };
+    phase0 = buildPackages.cbqn-standalone;
 
-    phase0-replxx = callPackage ../development/interpreters/bqn/cbqn {
-      inherit (cbqn-bootstrap) mbqn-source stdenv;
-      enableReplxx = true;
-      generateBytecode = false;
-      # Not really used, but since null can be dangerous...
-      bqn-interpreter = "${lib.getExe' buildPackages.mbqn "bqn"}";
-    };
+    phase0-replxx = buildPackages.cbqn-standalone-replxx;
 
-    phase1 = callPackage ../development/interpreters/bqn/cbqn {
+    phase1 = callPackage ../by-name/cb/cbqn/package.nix {
       inherit (cbqn-bootstrap) mbqn-source stdenv;
       generateBytecode = true;
       bqn-interpreter = "${lib.getExe' buildPackages.cbqn-bootstrap.phase0 "cbqn"}";
     };
 
-    phase2 = callPackage ../development/interpreters/bqn/cbqn {
-      inherit (cbqn-bootstrap) mbqn-source stdenv;
-      generateBytecode = true;
-      bqn-interpreter = "${lib.getExe' buildPackages.cbqn-bootstrap.phase0 "cbqn"}";
-    };
+    phase2 = buildPackages.cbqn;
 
-    phase2-replxx = callPackage ../development/interpreters/bqn/cbqn {
-      inherit (cbqn-bootstrap) mbqn-source stdenv;
-      generateBytecode = true;
-      enableReplxx = true;
-      bqn-interpreter = "${lib.getExe' buildPackages.cbqn-bootstrap.phase0 "cbqn"}";
-    };
+    phase2-replxx = buildPackages.cbqn-replxx;
   };
 
   dbqn = callPackage ../by-name/db/dbqn/package.nix {
