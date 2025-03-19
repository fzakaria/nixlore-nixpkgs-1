From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lix: package `nix-eval-jobs`
Date: Wed, 19 Mar 2025 23:19:27 +0000
Message-ID: <391402.patch.89940769e359@nixpkgs.nixlore.dev>
In-Reply-To: <391402@nixpkgs.nixlore.dev>
References: <391402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391402/commits/89940769e359f9d9183c7199099f637c9c41852a
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds packaging for the Lix fork of `nix-eval-jobs`.

`lixVersions.lix_2_91` has been renamed to
`lixPackageSets.lix_2_91.lix`.

The elements of `lixPackageSets` are proper scopes instead of single
packages. This makes it easy to build `nix-eval-jobs` against the
correct version of Lix.
---
 .../package-management/lix/common-lix.nix     | 302 ++++++++++++++++++
 .../lix/common-nix-eval-jobs.nix              |  56 ++++
 pkgs/tools/package-management/lix/common.nix  | 301 -----------------
 pkgs/tools/package-management/lix/default.nix | 150 ++++++---
 pkgs/top-level/aliases.nix                    |   2 +
 pkgs/top-level/all-packages.nix               |   4 +-
 6 files changed, 467 insertions(+), 348 deletions(-)
 create mode 100644 pkgs/tools/package-management/lix/common-lix.nix
 create mode 100644 pkgs/tools/package-management/lix/common-nix-eval-jobs.nix
 delete mode 100644 pkgs/tools/package-management/lix/common.nix

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
new file mode 100644
index 000000000000..2e23c9c9e049
--- /dev/null
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -0,0 +1,302 @@
+{
+  lib,
+  suffix ? "",
+  version,
+  src,
+  docCargoDeps,
+  patches ? [ ],
+  maintainers ? lib.teams.lix.members,
+}@args:
+
+{
+  stdenv,
+  meson,
+  bison,
+  boehmgc,
+  boost,
+  brotli,
+  busybox-sandbox-shell,
+  bzip2,
+  callPackage,
+  curl,
+  cmake,
+  doxygen,
+  editline,
+  flex,
+  git,
+  gtest,
+  jq,
+  lib,
+  libarchive,
+  libcpuid,
+  libsodium,
+  lowdown,
+  lowdown-unsandboxed,
+  lsof,
+  mercurial,
+  mdbook,
+  mdbook-linkcheck,
+  nlohmann_json,
+  ninja,
+  openssl,
+  toml11,
+  pegtl,
+  python3,
+  pkg-config,
+  rapidcheck,
+  Security,
+  sqlite,
+  util-linuxMinimal,
+  xz,
+  nixosTests,
+  lix-doc ? callPackage ./doc {
+    inherit src;
+    version = "${version}${suffix}";
+    cargoDeps = docCargoDeps;
+  },
+
+  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
+  enableStatic ? stdenv.hostPlatform.isStatic,
+  withAWS ? !enableStatic && (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin),
+  aws-sdk-cpp,
+  # RISC-V support in progress https://github.com/seccomp/libseccomp/pull/50
+  withLibseccomp ? lib.meta.availableOn stdenv.hostPlatform libseccomp,
+  libseccomp,
+
+  confDir,
+  stateDir,
+  storeDir,
+}:
+
+let
+  isLegacyParser = lib.versionOlder version "2.91";
+in
+stdenv.mkDerivation {
+  pname = "lix";
+
+  version = "${version}${suffix}";
+  VERSION_SUFFIX = suffix;
+
+  inherit src patches;
+
+  outputs =
+    [
+      "out"
+      "dev"
+    ]
+    ++ lib.optionals enableDocumentation [
+      "man"
+      "doc"
+      "devdoc"
+    ];
+
+  strictDeps = true;
+
+  nativeBuildInputs =
+    [
+      pkg-config
+      flex
+      jq
+      meson
+      ninja
+      cmake
+      python3
+
+      # Tests
+      git
+      mercurial
+      jq
+      lsof
+    ]
+    ++ lib.optionals isLegacyParser [ bison ]
+    ++ lib.optionals enableDocumentation [
+      (lib.getBin lowdown-unsandboxed)
+      mdbook
+      mdbook-linkcheck
+      doxygen
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ util-linuxMinimal ];
+
+  buildInputs =
+    [
+      boost
+      brotli
+      bzip2
+      curl
+      editline
+      libsodium
+      openssl
+      sqlite
+      xz
+      gtest
+      libarchive
+      lowdown
+      rapidcheck
+      toml11
+      lix-doc
+    ]
+    ++ lib.optionals (!isLegacyParser) [ pegtl ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ Security ]
+    ++ lib.optionals (stdenv.hostPlatform.isx86_64) [ libcpuid ]
+    ++ lib.optionals withLibseccomp [ libseccomp ]
+    ++ lib.optionals withAWS [ aws-sdk-cpp ];
+
+  propagatedBuildInputs = [
+    boehmgc
+    nlohmann_json
+  ];
+
+  postPatch = ''
+    patchShebangs --build tests doc/manual
+  '';
+
+  preConfigure =
+    # Copy libboost_context so we don't get all of Boost in our closure.
+    # https://github.com/NixOS/nixpkgs/issues/45462
+    lib.optionalString (!enableStatic) ''
+      mkdir -p $out/lib
+      cp -pd ${boost}/lib/{libboost_context*,libboost_thread*,libboost_system*} $out/lib
+      rm -f $out/lib/*.a
+      ${lib.optionalString stdenv.hostPlatform.isLinux ''
+        chmod u+w $out/lib/*.so.*
+        patchelf --set-rpath $out/lib:${lib.getLib stdenv.cc.cc}/lib $out/lib/libboost_thread.so.*
+      ''}
+      ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+        for LIB in $out/lib/*.dylib; do
+          chmod u+w $LIB
+          install_name_tool -id $LIB $LIB
+          install_name_tool -delete_rpath ${boost}/lib/ $LIB || true
+        done
+        install_name_tool -change ${boost}/lib/libboost_system.dylib $out/lib/libboost_system.dylib $out/lib/libboost_thread.dylib
+      ''}
+    '';
+
+  # -O3 seems to anger a gcc bug and provide no performance benefit.
+  # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=114360
+  # We use -O2 upstream https://gerrit.lix.systems/c/lix/+/554
+  mesonBuildType = "debugoptimized";
+
+  mesonFlags =
+    [
+      # Enable LTO, since it improves eval performance a fair amount
+      # LTO is disabled on static due to strange linking errors
+      (lib.mesonBool "b_lto" (!stdenv.hostPlatform.isStatic && stdenv.cc.isGNU))
+      (lib.mesonEnable "gc" true)
+      (lib.mesonBool "enable-tests" true)
+      (lib.mesonBool "enable-docs" enableDocumentation)
+      (lib.mesonEnable "internal-api-docs" enableDocumentation)
+      (lib.mesonBool "enable-embedded-sandbox-shell" (
+        stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isStatic
+      ))
+      (lib.mesonEnable "seccomp-sandboxing" withLibseccomp)
+
+      (lib.mesonOption "store-dir" storeDir)
+      (lib.mesonOption "state-dir" stateDir)
+      (lib.mesonOption "sysconfdir" confDir)
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      (lib.mesonOption "sandbox-shell" "${busybox-sandbox-shell}/bin/busybox")
+    ];
+
+  ninjaFlags = [ "-v" ];
+
+  postInstall =
+    lib.optionalString enableDocumentation ''
+      mkdir -p $doc/nix-support
+      echo "doc manual $doc/share/doc/nix/manual" >> $doc/nix-support/hydra-build-products
+
+      mkdir -p $devdoc/nix-support
+      echo "devdoc internal-api $devdoc/share/doc/nix/internal-api" >> $devdoc/nix-support/hydra-build-products
+    ''
+    + lib.optionalString stdenv.hostPlatform.isStatic ''
+      mkdir -p $out/nix-support
+      echo "file binary-dist $out/bin/nix" >> $out/nix-support/hydra-build-products
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      for lib in liblixutil.dylib liblixexpr.dylib; do
+        install_name_tool \
+          -change "${lib.getLib boost}/lib/libboost_context.dylib" \
+          "$out/lib/libboost_context.dylib" \
+          "$out/lib/$lib"
+      done
+    '';
+
+  # This needs to run after _multioutDocs moves the docs to $doc
+  postFixup = lib.optionalString enableDocumentation ''
+    mkdir -p $devdoc/share/doc/nix
+    mv $doc/share/doc/nix/internal-api $devdoc/share/doc/nix
+  '';
+
+  doCheck = true;
+  mesonCheckFlags = [
+    "--suite=check"
+    "--print-errorlogs"
+  ];
+  checkInputs = [
+    gtest
+    rapidcheck
+  ];
+
+  doInstallCheck = true;
+  mesonInstallCheckFlags = [
+    "--suite=installcheck"
+    "--print-errorlogs"
+  ];
+
+  preInstallCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # socket path becomes too long otherwise
+    export TMPDIR=$NIX_BUILD_TOP
+    # Prevent crashes in libcurl due to invoking Objective-C `+initialize` methods after `fork`.
+    # See http://sealiesoftware.com/blog/archive/2017/6/5/Objective-C_and_fork_in_macOS_1013.html.
+    export OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES
+  '';
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+    flagsArray=($mesonInstallCheckFlags "''${mesonInstallCheckFlagsArray[@]}")
+    meson test --no-rebuild "''${flagsArray[@]}"
+    runHook postInstallCheck
+  '';
+  hardeningDisable =
+    [
+      "shadowstack"
+      # strictoverflow is disabled because we trap on signed overflow instead
+      "strictoverflow"
+    ]
+    # fortify breaks the build with lto and musl for some reason
+    ++ lib.optional stdenv.hostPlatform.isMusl "fortify";
+
+  # hardeningEnable = lib.optionals (!stdenv.hostPlatform.isDarwin) [ "pie" ];
+  separateDebugInfo = stdenv.hostPlatform.isLinux && !enableStatic;
+  enableParallelBuilding = true;
+
+  # Used by (1) test which has dynamic port assignment.
+  __darwinAllowLocalNetworking = true;
+
+  passthru = {
+    inherit aws-sdk-cpp boehmgc;
+    tests = {
+      misc = nixosTests.nix-misc.lix;
+    };
+  };
+
+  # point 'nix edit' and ofborg at the file that defines the attribute,
+  # not this common file.
+  pos = builtins.unsafeGetAttrPos "version" args;
+  meta = {
+    description = "Powerful package manager that makes package management reliable and reproducible";
+    longDescription = ''
+      Lix (a fork of Nix) is a powerful package manager for Linux and other Unix systems that
+      makes package management reliable and reproducible. It provides atomic
+      upgrades and rollbacks, side-by-side installation of multiple versions of
+      a package, multi-user package management and easy setup of build
+      environments.
+    '';
+    homepage = "https://lix.systems";
+    license = lib.licenses.lgpl21Plus;
+    inherit maintainers;
+    platforms = lib.platforms.unix;
+    outputsToInstall = [ "out" ] ++ lib.optional enableDocumentation "man";
+    mainProgram = "nix";
+  };
+}
diff --git a/pkgs/tools/package-management/lix/common-nix-eval-jobs.nix b/pkgs/tools/package-management/lix/common-nix-eval-jobs.nix
new file mode 100644
index 000000000000..f80353d1754f
--- /dev/null
+++ b/pkgs/tools/package-management/lix/common-nix-eval-jobs.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  suffix ? "",
+  version,
+  src,
+  patches ? [ ],
+  maintainers ? lib.teams.lix.members,
+}@args:
+
+{
+  stdenv,
+  lib,
+  lix,
+  boost,
+  nlohmann_json,
+  meson,
+  pkg-config,
+  ninja,
+  cmake,
+  clang-tools,
+}:
+
+stdenv.mkDerivation {
+  pname = "nix-eval-jobs";
+  version = "${version}${suffix}";
+  inherit src patches;
+  buildInputs = [
+    nlohmann_json
+    lix
+    boost
+  ];
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+    # nlohmann_json can be only discovered via cmake files
+    cmake
+  ] ++ (lib.optional stdenv.cc.isClang [ clang-tools ]);
+
+  # point 'nix edit' and ofborg at the file that defines the attribute,
+  # not this common file.
+  pos = builtins.unsafeGetAttrPos "version" args;
+  meta = {
+    description = "Hydra's builtin `hydra-eval-jobs` as a standalone tool";
+    mainProgram = "nix-eval-jobs";
+    homepage =
+      # Starting with 2.93, `nix-eval-jobs` lives in the `lix` repository.
+      if lib.versionAtLeast version "2.93" then
+        "https://git.lix.systems/lix-project/lix/src/branch/main/subprojects/nix-eval-jobs"
+      else
+        "https://git.lix.systems/lix-project/nix-eval-jobs";
+    license = lib.licenses.gpl3;
+    inherit maintainers;
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
deleted file mode 100644
index 7fb40b11776c..000000000000
--- a/pkgs/tools/package-management/lix/common.nix
+++ /dev/null
@@ -1,301 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  suffix ? "",
-  version,
-  src,
-  docCargoDeps,
-  patches ? [ ],
-  maintainers ? lib.teams.lix.members,
-}@args:
-{
-  stdenv,
-  meson,
-  bison,
-  boehmgc,
-  boost,
-  brotli,
-  busybox-sandbox-shell,
-  bzip2,
-  callPackage,
-  curl,
-  cmake,
-  doxygen,
-  editline,
-  flex,
-  git,
-  gtest,
-  jq,
-  lib,
-  libarchive,
-  libcpuid,
-  libsodium,
-  lowdown,
-  lowdown-unsandboxed,
-  lsof,
-  mercurial,
-  mdbook,
-  mdbook-linkcheck,
-  nlohmann_json,
-  ninja,
-  openssl,
-  toml11,
-  pegtl,
-  python3,
-  pkg-config,
-  rapidcheck,
-  Security,
-  sqlite,
-  util-linuxMinimal,
-  xz,
-  nixosTests,
-  lix-doc ? callPackage ./doc {
-    inherit src;
-    version = "${version}${suffix}";
-    cargoDeps = docCargoDeps;
-  },
-
-  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
-  enableStatic ? stdenv.hostPlatform.isStatic,
-  withAWS ? !enableStatic && (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin),
-  aws-sdk-cpp,
-  # RISC-V support in progress https://github.com/seccomp/libseccomp/pull/50
-  withLibseccomp ? lib.meta.availableOn stdenv.hostPlatform libseccomp,
-  libseccomp,
-
-  confDir,
-  stateDir,
-  storeDir,
-}:
-let
-  isLegacyParser = lib.versionOlder version "2.91";
-in
-stdenv.mkDerivation {
-  pname = "lix";
-
-  version = "${version}${suffix}";
-  VERSION_SUFFIX = suffix;
-
-  inherit src patches;
-
-  outputs =
-    [
-      "out"
-      "dev"
-    ]
-    ++ lib.optionals enableDocumentation [
-      "man"
-      "doc"
-      "devdoc"
-    ];
-
-  strictDeps = true;
-
-  nativeBuildInputs =
-    [
-      pkg-config
-      flex
-      jq
-      meson
-      ninja
-      cmake
-      python3
-
-      # Tests
-      git
-      mercurial
-      jq
-      lsof
-    ]
-    ++ lib.optionals isLegacyParser [ bison ]
-    ++ lib.optionals enableDocumentation [
-      (lib.getBin lowdown-unsandboxed)
-      mdbook
-      mdbook-linkcheck
-      doxygen
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ util-linuxMinimal ];
-
-  buildInputs =
-    [
-      boost
-      brotli
-      bzip2
-      curl
-      editline
-      libsodium
-      openssl
-      sqlite
-      xz
-      gtest
-      libarchive
-      lowdown
-      rapidcheck
-      toml11
-      lix-doc
-    ]
-    ++ lib.optionals (!isLegacyParser) [ pegtl ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ Security ]
-    ++ lib.optionals (stdenv.hostPlatform.isx86_64) [ libcpuid ]
-    ++ lib.optionals withLibseccomp [ libseccomp ]
-    ++ lib.optionals withAWS [ aws-sdk-cpp ];
-
-  propagatedBuildInputs = [
-    boehmgc
-    nlohmann_json
-  ];
-
-  postPatch = ''
-    patchShebangs --build tests doc/manual
-  '';
-
-  preConfigure =
-    # Copy libboost_context so we don't get all of Boost in our closure.
-    # https://github.com/NixOS/nixpkgs/issues/45462
-    lib.optionalString (!enableStatic) ''
-      mkdir -p $out/lib
-      cp -pd ${boost}/lib/{libboost_context*,libboost_thread*,libboost_system*} $out/lib
-      rm -f $out/lib/*.a
-      ${lib.optionalString stdenv.hostPlatform.isLinux ''
-        chmod u+w $out/lib/*.so.*
-        patchelf --set-rpath $out/lib:${lib.getLib stdenv.cc.cc}/lib $out/lib/libboost_thread.so.*
-      ''}
-      ${lib.optionalString stdenv.hostPlatform.isDarwin ''
-        for LIB in $out/lib/*.dylib; do
-          chmod u+w $LIB
-          install_name_tool -id $LIB $LIB
-          install_name_tool -delete_rpath ${boost}/lib/ $LIB || true
-        done
-        install_name_tool -change ${boost}/lib/libboost_system.dylib $out/lib/libboost_system.dylib $out/lib/libboost_thread.dylib
-      ''}
-    '';
-
-  # -O3 seems to anger a gcc bug and provide no performance benefit.
-  # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=114360
-  # We use -O2 upstream https://gerrit.lix.systems/c/lix/+/554
-  mesonBuildType = "debugoptimized";
-
-  mesonFlags =
-    [
-      # Enable LTO, since it improves eval performance a fair amount
-      # LTO is disabled on static due to strange linking errors
-      (lib.mesonBool "b_lto" (!stdenv.hostPlatform.isStatic && stdenv.cc.isGNU))
-      (lib.mesonEnable "gc" true)
-      (lib.mesonBool "enable-tests" true)
-      (lib.mesonBool "enable-docs" enableDocumentation)
-      (lib.mesonEnable "internal-api-docs" enableDocumentation)
-      (lib.mesonBool "enable-embedded-sandbox-shell" (
-        stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isStatic
-      ))
-      (lib.mesonEnable "seccomp-sandboxing" withLibseccomp)
-
-      (lib.mesonOption "store-dir" storeDir)
-      (lib.mesonOption "state-dir" stateDir)
-      (lib.mesonOption "sysconfdir" confDir)
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      (lib.mesonOption "sandbox-shell" "${busybox-sandbox-shell}/bin/busybox")
-    ];
-
-  ninjaFlags = [ "-v" ];
-
-  postInstall =
-    lib.optionalString enableDocumentation ''
-      mkdir -p $doc/nix-support
-      echo "doc manual $doc/share/doc/nix/manual" >> $doc/nix-support/hydra-build-products
-
-      mkdir -p $devdoc/nix-support
-      echo "devdoc internal-api $devdoc/share/doc/nix/internal-api" >> $devdoc/nix-support/hydra-build-products
-    ''
-    + lib.optionalString stdenv.hostPlatform.isStatic ''
-      mkdir -p $out/nix-support
-      echo "file binary-dist $out/bin/nix" >> $out/nix-support/hydra-build-products
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      for lib in liblixutil.dylib liblixexpr.dylib; do
-        install_name_tool \
-          -change "${lib.getLib boost}/lib/libboost_context.dylib" \
-          "$out/lib/libboost_context.dylib" \
-          "$out/lib/$lib"
-      done
-    '';
-
-  # This needs to run after _multioutDocs moves the docs to $doc
-  postFixup = lib.optionalString enableDocumentation ''
-    mkdir -p $devdoc/share/doc/nix
-    mv $doc/share/doc/nix/internal-api $devdoc/share/doc/nix
-  '';
-
-  doCheck = true;
-  mesonCheckFlags = [
-    "--suite=check"
-    "--print-errorlogs"
-  ];
-  checkInputs = [
-    gtest
-    rapidcheck
-  ];
-
-  doInstallCheck = true;
-  mesonInstallCheckFlags = [
-    "--suite=installcheck"
-    "--print-errorlogs"
-  ];
-
-  preInstallCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # socket path becomes too long otherwise
-    export TMPDIR=$NIX_BUILD_TOP
-    # Prevent crashes in libcurl due to invoking Objective-C `+initialize` methods after `fork`.
-    # See http://sealiesoftware.com/blog/archive/2017/6/5/Objective-C_and_fork_in_macOS_1013.html.
-    export OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES
-  '';
-
-  installCheckPhase = ''
-    runHook preInstallCheck
-    flagsArray=($mesonInstallCheckFlags "''${mesonInstallCheckFlagsArray[@]}")
-    meson test --no-rebuild "''${flagsArray[@]}"
-    runHook postInstallCheck
-  '';
-  hardeningDisable =
-    [
-      "shadowstack"
-      # strictoverflow is disabled because we trap on signed overflow instead
-      "strictoverflow"
-    ]
-    # fortify breaks the build with lto and musl for some reason
-    ++ lib.optional stdenv.hostPlatform.isMusl "fortify";
-
-  # hardeningEnable = lib.optionals (!stdenv.hostPlatform.isDarwin) [ "pie" ];
-  separateDebugInfo = stdenv.hostPlatform.isLinux && !enableStatic;
-  enableParallelBuilding = true;
-
-  # Used by (1) test which has dynamic port assignment.
-  __darwinAllowLocalNetworking = true;
-
-  passthru = {
-    inherit aws-sdk-cpp boehmgc;
-    tests = {
-      misc = nixosTests.nix-misc.lix;
-    };
-  };
-
-  # point 'nix edit' and ofborg at the file that defines the attribute,
-  # not this common file.
-  pos = builtins.unsafeGetAttrPos "version" args;
-  meta = {
-    description = "Powerful package manager that makes package management reliable and reproducible";
-    longDescription = ''
-      Lix (a fork of Nix) is a powerful package manager for Linux and other Unix systems that
-      makes package management reliable and reproducible. It provides atomic
-      upgrades and rollbacks, side-by-side installation of multiple versions of
-      a package, multi-user package management and easy setup of build
-      environments.
-    '';
-    homepage = "https://lix.systems";
-    license = lib.licenses.lgpl21Plus;
-    inherit maintainers;
-    platforms = lib.platforms.unix;
-    outputsToInstall = [ "out" ] ++ lib.optional enableDocumentation "man";
-    mainProgram = "nix";
-  };
-}
diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 88cd8bbc70a9..5c351b2542a2 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -3,58 +3,80 @@
   aws-sdk-cpp,
   boehmgc,
   callPackage,
+  fetchgit,
   fetchFromGitHub,
   rustPlatform,
   Security,
+  newScope,
 
   storeDir ? "/nix/store",
   stateDir ? "/nix/var",
   confDir ? "/etc",
 }:
 let
-  boehmgc-nix_2_3 = boehmgc.override { enableLargeConfig = true; };
-
-  boehmgc-nix = boehmgc-nix_2_3.overrideAttrs (drv: {
-    patches = (drv.patches or [ ]) ++ [
-      # Part of the GC solution in https://github.com/NixOS/nix/pull/4944
-      ../nix/patches/boehmgc-coroutine-sp-fallback.patch
-    ];
-  });
-
-  aws-sdk-cpp-nix =
-    (aws-sdk-cpp.override {
-      apis = [
-        "s3"
-        "transfer"
-      ];
-      customMemoryManagement = false;
-    }).overrideAttrs
-      {
-        # only a stripped down version is build which takes a lot less resources to build
-        requiredSystemFeatures = [ ];
-      };
+  makeLixScope =
+    {
+      lix-args,
+      nix-eval-jobs-args,
+    }:
+    lib.makeScope newScope (
+      self:
+      lib.recurseIntoAttrs {
+        inherit
+          Security
+          storeDir
+          stateDir
+          confDir
+          ;
+
+        boehmgc =
+          # TODO: Why is this called `boehmgc-nix_2_3`?
+          let
+            boehmgc-nix_2_3 = boehmgc.override { enableLargeConfig = true; };
+          in
+          # Since Lix 2.91 does not use boost coroutines, it does not need boehmgc patches either.
+          if lib.versionOlder lix-args.version "2.91" then
+            boehmgc-nix_2_3.overrideAttrs (drv: {
+              patches = (drv.patches or [ ]) ++ [
+                # Part of the GC solution in https://github.com/NixOS/nix/pull/4944
+                ../nix/patches/boehmgc-coroutine-sp-fallback.patch
+              ];
+            })
+          else
+            boehmgc-nix_2_3;
+
+        aws-sdk-cpp =
+          (aws-sdk-cpp.override {
+            apis = [
+              "s3"
+              "transfer"
+            ];
+            customMemoryManagement = false;
+          }).overrideAttrs
+            {
+              # only a stripped down version is build which takes a lot less resources to build
+              requiredSystemFeatures = [ ];
+            };
+
+        # NOTE: The `common-*.nix` helpers contain a top-level function which
+        # takes the Lix source to build and version information. We use the
+        # outer `callPackage` for that.
+        #
+        # That *returns* another function which takes the actual build
+        # dependencies, and that uses the new scope's `self.callPackage` so
+        # that `nix-eval-jobs` can be built against the correct `lix` version.
+        lix = self.callPackage (callPackage ./common-lix.nix lix-args) { };
+
+        nix-eval-jobs = self.callPackage (callPackage ./common-nix-eval-jobs.nix nix-eval-jobs-args) { };
+      }
+    );
 
-  # Since Lix 2.91 does not use boost coroutines, it does not need boehmgc patches either.
-  needsBoehmgcPatches = version: lib.versionOlder version "2.91";
-
-  common =
-    args:
-    callPackage (import ./common.nix ({ inherit lib fetchFromGitHub; } // args)) {
-      inherit
-        Security
-        storeDir
-        stateDir
-        confDir
-        ;
-      boehmgc = if needsBoehmgcPatches args.version then boehmgc-nix else boehmgc-nix_2_3;
-      aws-sdk-cpp = aws-sdk-cpp-nix;
-    };
 in
 lib.makeExtensible (self: {
-  buildLix = common;
+  inherit makeLixScope;
 
-  lix_2_90 = (
-    common rec {
+  lix_2_90 = self.makeLixScope {
+    lix-args = rec {
       version = "2.90.0";
 
       src = fetchFromGitHub {
@@ -71,11 +93,21 @@ lib.makeExtensible (self: {
         sourceRoot = "${src.name or src}/lix-doc";
         hash = "sha256-VPcrf78gfLlkTRrcbLkPgLOk0o6lsOJBm6HYLvavpNU=";
       };
-    }
-  );
+    };
 
-  lix_2_91 = (
-    common rec {
+    nix-eval-jobs-args = {
+      version = "2.90.0";
+      src = fetchgit {
+        url = "https://git.lix.systems/lix-project/nix-eval-jobs.git";
+        # https://git.lix.systems/lix-project/nix-eval-jobs/commits/branch/release-2.90
+        rev = "9c23772cf25e0d891bef70b7bcb7df36239672a5";
+        hash = "sha256-oT273pDmYzzI7ACAFUOcsxtT6y34V5KF7VBSqTza7j8=";
+      };
+    };
+  };
+
+  lix_2_91 = self.makeLixScope {
+    lix-args = rec {
       version = "2.91.1";
 
       src = fetchFromGitHub {
@@ -92,9 +124,37 @@ lib.makeExtensible (self: {
         sourceRoot = "${src.name or src}/lix-doc";
         hash = "sha256-U820gvcbQIBaFr2OWPidfFIDXycDFGgXX1NpWDDqENs=";
       };
-    }
-  );
+    };
+
+    nix-eval-jobs-args = {
+      version = "2.91.0";
+      src = fetchgit {
+        url = "https://git.lix.systems/lix-project/nix-eval-jobs.git";
+        # https://git.lix.systems/lix-project/nix-eval-jobs/commits/branch/release-2.91
+        rev = "1f98b0c016a6285f29ad278fa5cd82b8f470d66a";
+        hash = "sha256-ZJKOC/iLuO8qjPi9/ql69Vgh3NIu0tU6CSI0vbiCrKA=";
+      };
+    };
+  };
 
   latest = self.lix_2_91;
   stable = self.lix_2_91;
+
+  # Previously, `nix-eval-jobs` was not packaged here, so we export an
+  # attribute with the previously-expected structure for compatibility. This
+  # is also available (for now) as `pkgs.lixVersions`.
+  renamedDeprecatedLixVersions =
+    let
+      mkAlias =
+        version:
+        lib.warnOnInstantiate "'lixVersions.${version}' has been renamed to 'lixPackageSets.${version}.lix'"
+          self.${version}.lix;
+    in
+    lib.dontRecurseIntoAttrs {
+      lix_2_90 = mkAlias "lix_2_90";
+      lix_2_91 = mkAlias "lix_2_91";
+      # NOTE: Do not add new versions of Lix here.
+      stable = mkAlias "stable";
+      latest = mkAlias "latest";
+    };
 })
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 741dca6e8c2b..e789670131db 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -910,6 +910,8 @@ mapAliases {
 
   linuxstopmotion = stopmotion; # Added 2024-11-01
 
+  lixVersions = lixPackageSets.renamedDeprecatedLixVersions; # Added 2025-03-20, warning in ../tools/package-management/lix/default.nix
+
   llvmPackages_git = (callPackages ../development/compilers/llvm { }).git;
 
   lld_9 = throw "lld_9 has been removed from nixpkgs"; # Added 2024-04-08
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4495b4d2e976..716ed4df0cd8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17497,13 +17497,13 @@ with pkgs;
 
   nixStatic = pkgsStatic.nix;
 
-  lixVersions = recurseIntoAttrs (callPackage ../tools/package-management/lix {
+  lixPackageSets = recurseIntoAttrs (callPackage ../tools/package-management/lix {
     storeDir = config.nix.storeDir or "/nix/store";
     stateDir = config.nix.stateDir or "/nix/var";
     inherit (darwin.apple_sdk.frameworks) Security;
   });
 
-  lix = lixVersions.stable;
+  lix = lixPackageSets.stable.lix;
 
   lixStatic = pkgsStatic.lix;
 
