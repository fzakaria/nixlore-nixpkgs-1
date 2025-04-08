From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] nixVersions.{nix_2_28,nix_2_26}: switch simplified meson build
Date: Tue, 08 Apr 2025 19:29:38 +0000
Message-ID: <397199.patch.f42cb78dd6ce@nixpkgs.nixlore.dev>
In-Reply-To: <397199@nixpkgs.nixlore.dev>
References: <397199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397199/commits/f42cb78dd6ce82895b2589258f9fd7f677b3d3f4
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we are adding a simplified version that builds a monolithic nix binary to get finished
in time for the release. Afterwards we will switch to the modular build again.

(cherry picked from commit abd52dd8723a8b0293d25603769205cefeacab50)
---
 lib/tests/nix-for-tests.nix                   |   2 +-
 .../nix/common-autoconf.nix                   | 370 ++++++++++++++++++
 .../package-management/nix/common-meson.nix   | 287 ++++++++++++++
 pkgs/tools/package-management/nix/common.nix  | 370 ------------------
 pkgs/tools/package-management/nix/default.nix |  88 +++--
 .../tools/package-management/nix/nix-perl.nix |  25 +-
 6 files changed, 718 insertions(+), 424 deletions(-)
 create mode 100644 pkgs/tools/package-management/nix/common-autoconf.nix
 create mode 100644 pkgs/tools/package-management/nix/common-meson.nix
 delete mode 100644 pkgs/tools/package-management/nix/common.nix

diff --git a/lib/tests/nix-for-tests.nix b/lib/tests/nix-for-tests.nix
index 96c01241773a..a9a5b2f8de54 100644
--- a/lib/tests/nix-for-tests.nix
+++ b/lib/tests/nix-for-tests.nix
@@ -14,7 +14,7 @@
 
 builtins.mapAttrs (
   attr: pkg:
-  if lib.versionAtLeast pkg.version "2.26" then
+  if lib.versionAtLeast pkg.version "2.29pre" then
     pkg.overrideScope (finalScope: prevScope: { aws-sdk-cpp = null; })
   else
     pkg.override { withAWS = false; }
diff --git a/pkgs/tools/package-management/nix/common-autoconf.nix b/pkgs/tools/package-management/nix/common-autoconf.nix
new file mode 100644
index 000000000000..85eb92805518
--- /dev/null
+++ b/pkgs/tools/package-management/nix/common-autoconf.nix
@@ -0,0 +1,370 @@
+{
+  lib,
+  fetchFromGitHub,
+  version,
+  suffix ? "",
+  hash ? null,
+  src ? fetchFromGitHub {
+    owner = "NixOS";
+    repo = "nix";
+    rev = version;
+    inherit hash;
+  },
+  patches ? [ ],
+  maintainers ? lib.teams.nix.members ++ [
+    lib.maintainers.lovesegfault
+    lib.maintainers.artturin
+  ],
+  self_attribute_name,
+}@args:
+assert (hash == null) -> (src != null);
+let
+  atLeast24 = lib.versionAtLeast version "2.4pre";
+  atLeast25 = lib.versionAtLeast version "2.5pre";
+  atLeast27 = lib.versionAtLeast version "2.7pre";
+  atLeast210 = lib.versionAtLeast version "2.10pre";
+  atLeast213 = lib.versionAtLeast version "2.13pre";
+  atLeast214 = lib.versionAtLeast version "2.14pre";
+  atLeast218 = lib.versionAtLeast version "2.18pre";
+  atLeast219 = lib.versionAtLeast version "2.19pre";
+  atLeast220 = lib.versionAtLeast version "2.20pre";
+  atLeast221 = lib.versionAtLeast version "2.21pre";
+  atLeast224 = lib.versionAtLeast version "2.24pre";
+  # Major.minor versions unaffected by CVE-2024-27297
+  unaffectedByFodSandboxEscape = [
+    "2.3"
+    "2.16"
+    "2.18"
+    "2.19"
+    "2.20"
+  ];
+in
+{
+  stdenv,
+  autoconf-archive,
+  autoreconfHook,
+  bash,
+  bison,
+  boehmgc,
+  boost,
+  brotli,
+  busybox-sandbox-shell,
+  bzip2,
+  callPackage,
+  coreutils,
+  curl,
+  darwin,
+  darwinMinVersionHook,
+  docbook_xsl_ns,
+  docbook5,
+  editline,
+  flex,
+  git,
+  gnutar,
+  gtest,
+  gzip,
+  jq,
+  lib,
+  libarchive,
+  libcpuid,
+  libgit2,
+  libsodium,
+  libxml2,
+  libxslt,
+  lowdown,
+  lowdown-unsandboxed,
+  toml11,
+  man,
+  mdbook,
+  mdbook-linkcheck,
+  nlohmann_json,
+  nixosTests,
+  nixVersions,
+  openssl,
+  perl,
+  pkg-config,
+  rapidcheck,
+  Security,
+  sqlite,
+  util-linuxMinimal,
+  xz,
+  enableDocumentation ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+  enableStatic ? stdenv.hostPlatform.isStatic,
+  withAWS ? !enableStatic && (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin),
+  aws-sdk-cpp,
+  withLibseccomp ? lib.meta.availableOn stdenv.hostPlatform libseccomp,
+  libseccomp,
+
+  confDir,
+  stateDir,
+  storeDir,
+
+  # passthru tests
+  pkgsi686Linux,
+  pkgsStatic,
+  runCommand,
+  pkgs,
+}:
+let
+  self = stdenv.mkDerivation {
+    pname = "nix";
+
+    version = "${version}${suffix}";
+    VERSION_SUFFIX = suffix;
+
+    inherit src patches;
+
+    outputs =
+      [
+        "out"
+        "dev"
+      ]
+      ++ lib.optionals enableDocumentation [
+        "man"
+        "doc"
+      ];
+
+    hardeningEnable = lib.optionals (!stdenv.hostPlatform.isDarwin) [ "pie" ];
+
+    hardeningDisable = [
+      "shadowstack"
+    ] ++ lib.optional stdenv.hostPlatform.isMusl "fortify";
+
+    nativeInstallCheckInputs = lib.optional atLeast221 git ++ lib.optional atLeast219 man;
+
+    nativeBuildInputs =
+      [
+        pkg-config
+        autoconf-archive
+        autoreconfHook
+        bison
+        flex
+        jq
+      ]
+      ++ lib.optionals (enableDocumentation && !atLeast24) [
+        libxslt
+        libxml2
+        docbook_xsl_ns
+        docbook5
+      ]
+      ++ lib.optionals (enableDocumentation && atLeast24) [
+        (lib.getBin lowdown-unsandboxed)
+        mdbook
+      ]
+      ++ lib.optionals (atLeast213 && enableDocumentation) [
+        mdbook-linkcheck
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [
+        util-linuxMinimal
+      ];
+
+    buildInputs =
+      [
+        boost
+        brotli
+        bzip2
+        curl
+        editline
+        libsodium
+        openssl
+        sqlite
+        xz
+        gtest
+        libarchive
+        lowdown
+      ]
+      ++ lib.optionals atLeast220 [
+        libgit2
+      ]
+      ++ lib.optionals (atLeast224 || lib.versionAtLeast version "pre20240626") [
+        toml11
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        Security
+      ]
+      ++ lib.optionals (stdenv.hostPlatform.isx86_64) [
+        libcpuid
+      ]
+      ++ lib.optionals atLeast214 [
+        rapidcheck
+      ]
+      ++ lib.optionals withLibseccomp [
+        libseccomp
+      ]
+      ++ lib.optionals withAWS [
+        aws-sdk-cpp
+      ]
+      ++ lib.optional (atLeast218 && stdenv.hostPlatform.isDarwin) [
+        darwin.apple_sdk.libs.sandbox
+      ];
+
+    propagatedBuildInputs =
+      [
+        boehmgc
+      ]
+      ++ lib.optionals (atLeast27) [
+        nlohmann_json
+      ];
+
+    postPatch = ''
+      patchShebangs --build tests
+    '';
+
+    preConfigure =
+      # Copy libboost_context so we don't get all of Boost in our closure.
+      # https://github.com/NixOS/nixpkgs/issues/45462
+      lib.optionalString (!enableStatic) ''
+        mkdir -p $out/lib
+        cp -pd ${boost}/lib/{libboost_context*,libboost_thread*,libboost_system*} $out/lib
+        rm -f $out/lib/*.a
+        ${lib.optionalString stdenv.hostPlatform.isLinux ''
+          chmod u+w $out/lib/*.so.*
+          patchelf --set-rpath $out/lib:${lib.getLib stdenv.cc.cc}/lib $out/lib/libboost_thread.so.*
+        ''}
+      ''
+      +
+        # On all versions before c9f51e87057652db0013289a95deffba495b35e7, which
+        # removes config.nix entirely and is not present in 2.3.x, we need to
+        # patch around an issue where the Nix configure step pulls in the build
+        # system's bash and other utilities when cross-compiling.
+        lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform && !atLeast24) ''
+          mkdir tmp/
+          substitute corepkgs/config.nix.in tmp/config.nix.in \
+            --subst-var-by bash ${bash}/bin/bash \
+            --subst-var-by coreutils ${coreutils}/bin \
+            --subst-var-by bzip2 ${bzip2}/bin/bzip2 \
+            --subst-var-by gzip ${gzip}/bin/gzip \
+            --subst-var-by xz ${xz}/bin/xz \
+            --subst-var-by tar ${gnutar}/bin/tar \
+            --subst-var-by tr ${coreutils}/bin/tr
+          mv tmp/config.nix.in corepkgs/config.nix.in
+        '';
+
+    configureFlags =
+      [
+        "--with-store-dir=${storeDir}"
+        "--localstatedir=${stateDir}"
+        "--sysconfdir=${confDir}"
+        "--enable-gc"
+      ]
+      ++ lib.optionals (!enableDocumentation) [
+        "--disable-doc-gen"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [
+        "--with-sandbox-shell=${busybox-sandbox-shell}/bin/busybox"
+      ]
+      ++ lib.optionals (atLeast210 && stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isStatic) [
+        "--enable-embedded-sandbox-shell"
+      ]
+      ++
+        lib.optionals
+          (
+            stdenv.hostPlatform != stdenv.buildPlatform
+            && stdenv.hostPlatform ? nix
+            && stdenv.hostPlatform.nix ? system
+          )
+          [
+            "--with-system=${stdenv.hostPlatform.nix.system}"
+          ]
+      ++ lib.optionals (!withLibseccomp) [
+        # RISC-V support in progress https://github.com/seccomp/libseccomp/pull/50
+        "--disable-seccomp-sandboxing"
+      ]
+      ++ lib.optionals (atLeast210 && stdenv.cc.isGNU && !enableStatic) [
+        "--enable-lto"
+      ];
+
+    makeFlags =
+      [
+        # gcc runs multi-threaded LTO using make and does not yet detect the new fifo:/path style
+        # of make jobserver. until gcc adds support for this we have to instruct make to use this
+        # old style or LTO builds will run their linking on only one thread, which takes forever.
+        "--jobserver-style=pipe"
+        "profiledir=$(out)/etc/profile.d"
+      ]
+      ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "PRECOMPILE_HEADERS=0"
+      ++ lib.optional (stdenv.hostPlatform.isDarwin) "PRECOMPILE_HEADERS=1";
+
+    installFlags = [ "sysconfdir=$(out)/etc" ];
+
+    doInstallCheck = true;
+    installCheckTarget = if atLeast210 then "installcheck" else null;
+
+    # socket path becomes too long otherwise
+    preInstallCheck =
+      lib.optionalString stdenv.hostPlatform.isDarwin ''
+        export TMPDIR=$NIX_BUILD_TOP
+      ''
+      # Prevent crashes in libcurl due to invoking Objective-C `+initialize` methods after `fork`.
+      # See http://sealiesoftware.com/blog/archive/2017/6/5/Objective-C_and_fork_in_macOS_1013.html.
+      + lib.optionalString stdenv.hostPlatform.isDarwin ''
+        export OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES
+      ''
+      # See https://github.com/NixOS/nix/issues/5687
+      + lib.optionalString (atLeast25 && stdenv.hostPlatform.isDarwin) ''
+        echo "exit 99" > tests/gc-non-blocking.sh
+      '' # TODO: investigate why this broken
+      + lib.optionalString (atLeast25 && stdenv.hostPlatform.system == "aarch64-linux") ''
+        echo "exit 0" > tests/functional/flakes/show.sh
+      ''
+      + ''
+        # nixStatic otherwise does not find its man pages in tests.
+        export MANPATH=$man/share/man:$MANPATH
+      '';
+
+    separateDebugInfo = stdenv.hostPlatform.isLinux && (atLeast24 -> !enableStatic);
+
+    enableParallelBuilding = true;
+
+    passthru = {
+      inherit aws-sdk-cpp boehmgc;
+
+      perl-bindings = perl.pkgs.toPerlModule (
+        callPackage ./nix-perl.nix {
+          nix = self;
+          inherit Security;
+        }
+      );
+
+      tests = import ./tests.nix {
+        inherit
+          runCommand
+          version
+          src
+          lib
+          stdenv
+          pkgs
+          pkgsi686Linux
+          pkgsStatic
+          nixosTests
+          self_attribute_name
+          ;
+        nix = self;
+      };
+    };
+
+    # point 'nix edit' and ofborg at the file that defines the attribute,
+    # not this common file.
+    pos = builtins.unsafeGetAttrPos "version" args;
+    meta = with lib; {
+      description = "Powerful package manager that makes package management reliable and reproducible";
+      longDescription = ''
+        Nix is a powerful package manager for Linux and other Unix systems that
+        makes package management reliable and reproducible. It provides atomic
+        upgrades and rollbacks, side-by-side installation of multiple versions of
+        a package, multi-user package management and easy setup of build
+        environments.
+      '';
+      homepage = "https://nixos.org/";
+      license = licenses.lgpl21Plus;
+      inherit maintainers;
+      platforms = platforms.unix;
+      outputsToInstall = [ "out" ] ++ optional enableDocumentation "man";
+      mainProgram = "nix";
+      knownVulnerabilities = lib.optional (
+        !builtins.elem (lib.versions.majorMinor version) unaffectedByFodSandboxEscape && !atLeast221
+      ) "CVE-2024-27297";
+    };
+  };
+in
+self
diff --git a/pkgs/tools/package-management/nix/common-meson.nix b/pkgs/tools/package-management/nix/common-meson.nix
new file mode 100644
index 000000000000..d6d27f18ebd4
--- /dev/null
+++ b/pkgs/tools/package-management/nix/common-meson.nix
@@ -0,0 +1,287 @@
+{
+  lib,
+  fetchFromGitHub,
+  version,
+  suffix ? "",
+  hash ? null,
+  src ? fetchFromGitHub {
+    owner = "NixOS";
+    repo = "nix";
+    rev = version;
+    inherit hash;
+  },
+  patches ? [ ],
+  maintainers ? lib.teams.nix.members ++ [
+    lib.maintainers.lovesegfault
+    lib.maintainers.artturin
+  ],
+  self_attribute_name,
+}@args:
+assert (hash == null) -> (src != null);
+{
+  stdenv,
+  bison,
+  boehmgc,
+  boost,
+  brotli,
+  busybox-sandbox-shell,
+  bzip2,
+  callPackage,
+  cmake,
+  curl,
+  darwin,
+  doxygen,
+  editline,
+  flex,
+  git,
+  gtest,
+  jq,
+  lib,
+  libarchive,
+  libblake3,
+  libcpuid,
+  libgit2,
+  libsodium,
+  lowdown,
+  lowdown-unsandboxed,
+  toml11,
+  man,
+  meson,
+  ninja,
+  mdbook,
+  mdbook-linkcheck,
+  nlohmann_json,
+  nixosTests,
+  openssl,
+  perl,
+  python3,
+  pkg-config,
+  rapidcheck,
+  rsync,
+  Security,
+  sqlite,
+  util-linuxMinimal,
+  xz,
+  enableDocumentation ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+  enableStatic ? stdenv.hostPlatform.isStatic,
+  withAWS ? !enableStatic && (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin),
+  aws-sdk-cpp,
+  withLibseccomp ? lib.meta.availableOn stdenv.hostPlatform libseccomp,
+  libseccomp,
+
+  confDir,
+  stateDir,
+  storeDir,
+
+  # passthru tests
+  pkgsi686Linux,
+  pkgsStatic,
+  runCommand,
+  pkgs,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nix";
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
+    ];
+
+  hardeningEnable = lib.optionals (!stdenv.hostPlatform.isDarwin) [ "pie" ];
+
+  hardeningDisable = [
+    "shadowstack"
+  ] ++ lib.optional stdenv.hostPlatform.isMusl "fortify";
+
+  nativeCheckInputs = [
+    git
+    man
+  ];
+
+  nativeBuildInputs =
+    [
+      bison
+      cmake
+      flex
+      jq
+      meson
+      ninja
+      pkg-config
+      rsync
+    ]
+    ++ lib.optionals enableDocumentation [
+      (lib.getBin lowdown-unsandboxed)
+      mdbook
+      mdbook-linkcheck
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      util-linuxMinimal
+    ]
+    ++ lib.optionals enableDocumentation [
+      python3
+      doxygen
+    ];
+
+  buildInputs =
+    [
+      boost
+      brotli
+      bzip2
+      curl
+      editline
+      libgit2
+      libsodium
+      lowdown
+      openssl
+      sqlite
+      toml11
+      xz
+    ]
+    ++ lib.optionals (lib.versionAtLeast version "2.26") [
+      libblake3
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      Security
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isx86_64 [
+      libcpuid
+    ]
+    ++ lib.optionals withLibseccomp [
+      libseccomp
+    ]
+    ++ lib.optionals withAWS [
+      aws-sdk-cpp
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
+      darwin.apple_sdk.libs.sandbox
+    ];
+
+  propagatedBuildInputs = [
+    boehmgc
+    nlohmann_json
+    libarchive
+  ];
+
+  checkInputs = [
+    gtest
+    rapidcheck
+  ];
+
+  postPatch = ''
+    patchShebangs --build tests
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
+    '';
+
+  dontUseCmakeConfigure = true;
+
+  mesonFlags =
+    [
+      (lib.mesonBool "bindings" false)
+      (lib.mesonOption "libstore:store-dir" storeDir)
+      (lib.mesonOption "libstore:localstatedir" stateDir)
+      (lib.mesonOption "libstore:sysconfdir" confDir)
+      (lib.mesonEnable "libutil:cpuid" stdenv.hostPlatform.isx86_64)
+      (lib.mesonEnable "libstore:seccomp-sandboxing" withLibseccomp)
+      (lib.mesonBool "libstore:embedded-sandbox-shell" (
+        stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isStatic
+      ))
+      (lib.mesonBool "doc-gen" enableDocumentation)
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      (lib.mesonOption "libstore:sandbox-shell" "${busybox-sandbox-shell}/bin/busybox")
+      # RISC-V support in progress https://github.com/seccomp/libseccomp/pull/50
+    ]
+    ++ lib.optionals (stdenv.cc.isGNU && !enableStatic) [
+      # TODO: do we still need this?
+      # "--enable-lto"
+    ];
+
+  doCheck = true;
+
+  # socket path becomes too long otherwise
+  preInstallCheck =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      export TMPDIR=$NIX_BUILD_TOP
+    ''
+    # See https://github.com/NixOS/nix/issues/5687
+    + lib.optionalString (stdenv.hostPlatform.system == "aarch64-linux") ''
+      echo "exit 0" > tests/functional/flakes/show.sh
+    ''
+    + ''
+      # nixStatic otherwise does not find its man pages in tests.
+      export MANPATH=$man/share/man:$MANPATH
+    '';
+
+  separateDebugInfo = stdenv.hostPlatform.isLinux && enableStatic;
+
+  passthru = {
+    inherit aws-sdk-cpp boehmgc;
+
+    # TODO:
+    perl-bindings = perl.pkgs.toPerlModule (
+      callPackage ./nix-perl.nix {
+        nix = finalAttrs.finalPackage;
+        inherit Security;
+      }
+    );
+
+    tests = import ./tests.nix {
+      inherit
+        runCommand
+        version
+        src
+        lib
+        stdenv
+        pkgs
+        pkgsi686Linux
+        pkgsStatic
+        nixosTests
+        self_attribute_name
+        ;
+      nix = finalAttrs.finalPackage;
+    };
+  };
+
+  # point 'nix edit' and ofborg at the file that defines the attribute,
+  # not this common file.
+  pos = builtins.unsafeGetAttrPos "version" args;
+  meta = with lib; {
+    description = "Powerful package manager that makes package management reliable and reproducible";
+    longDescription = ''
+      Nix is a powerful package manager for Linux and other Unix systems that
+      makes package management reliable and reproducible. It provides atomic
+      upgrades and rollbacks, side-by-side installation of multiple versions of
+      a package, multi-user package management and easy setup of build
+      environments.
+    '';
+    homepage = "https://nixos.org/";
+    license = licenses.lgpl21Plus;
+    inherit maintainers;
+    platforms = platforms.unix;
+    outputsToInstall = [ "out" ] ++ optional enableDocumentation "man";
+    mainProgram = "nix";
+  };
+})
diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
deleted file mode 100644
index 85eb92805518..000000000000
--- a/pkgs/tools/package-management/nix/common.nix
+++ /dev/null
@@ -1,370 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  version,
-  suffix ? "",
-  hash ? null,
-  src ? fetchFromGitHub {
-    owner = "NixOS";
-    repo = "nix";
-    rev = version;
-    inherit hash;
-  },
-  patches ? [ ],
-  maintainers ? lib.teams.nix.members ++ [
-    lib.maintainers.lovesegfault
-    lib.maintainers.artturin
-  ],
-  self_attribute_name,
-}@args:
-assert (hash == null) -> (src != null);
-let
-  atLeast24 = lib.versionAtLeast version "2.4pre";
-  atLeast25 = lib.versionAtLeast version "2.5pre";
-  atLeast27 = lib.versionAtLeast version "2.7pre";
-  atLeast210 = lib.versionAtLeast version "2.10pre";
-  atLeast213 = lib.versionAtLeast version "2.13pre";
-  atLeast214 = lib.versionAtLeast version "2.14pre";
-  atLeast218 = lib.versionAtLeast version "2.18pre";
-  atLeast219 = lib.versionAtLeast version "2.19pre";
-  atLeast220 = lib.versionAtLeast version "2.20pre";
-  atLeast221 = lib.versionAtLeast version "2.21pre";
-  atLeast224 = lib.versionAtLeast version "2.24pre";
-  # Major.minor versions unaffected by CVE-2024-27297
-  unaffectedByFodSandboxEscape = [
-    "2.3"
-    "2.16"
-    "2.18"
-    "2.19"
-    "2.20"
-  ];
-in
-{
-  stdenv,
-  autoconf-archive,
-  autoreconfHook,
-  bash,
-  bison,
-  boehmgc,
-  boost,
-  brotli,
-  busybox-sandbox-shell,
-  bzip2,
-  callPackage,
-  coreutils,
-  curl,
-  darwin,
-  darwinMinVersionHook,
-  docbook_xsl_ns,
-  docbook5,
-  editline,
-  flex,
-  git,
-  gnutar,
-  gtest,
-  gzip,
-  jq,
-  lib,
-  libarchive,
-  libcpuid,
-  libgit2,
-  libsodium,
-  libxml2,
-  libxslt,
-  lowdown,
-  lowdown-unsandboxed,
-  toml11,
-  man,
-  mdbook,
-  mdbook-linkcheck,
-  nlohmann_json,
-  nixosTests,
-  nixVersions,
-  openssl,
-  perl,
-  pkg-config,
-  rapidcheck,
-  Security,
-  sqlite,
-  util-linuxMinimal,
-  xz,
-  enableDocumentation ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
-  enableStatic ? stdenv.hostPlatform.isStatic,
-  withAWS ? !enableStatic && (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin),
-  aws-sdk-cpp,
-  withLibseccomp ? lib.meta.availableOn stdenv.hostPlatform libseccomp,
-  libseccomp,
-
-  confDir,
-  stateDir,
-  storeDir,
-
-  # passthru tests
-  pkgsi686Linux,
-  pkgsStatic,
-  runCommand,
-  pkgs,
-}:
-let
-  self = stdenv.mkDerivation {
-    pname = "nix";
-
-    version = "${version}${suffix}";
-    VERSION_SUFFIX = suffix;
-
-    inherit src patches;
-
-    outputs =
-      [
-        "out"
-        "dev"
-      ]
-      ++ lib.optionals enableDocumentation [
-        "man"
-        "doc"
-      ];
-
-    hardeningEnable = lib.optionals (!stdenv.hostPlatform.isDarwin) [ "pie" ];
-
-    hardeningDisable = [
-      "shadowstack"
-    ] ++ lib.optional stdenv.hostPlatform.isMusl "fortify";
-
-    nativeInstallCheckInputs = lib.optional atLeast221 git ++ lib.optional atLeast219 man;
-
-    nativeBuildInputs =
-      [
-        pkg-config
-        autoconf-archive
-        autoreconfHook
-        bison
-        flex
-        jq
-      ]
-      ++ lib.optionals (enableDocumentation && !atLeast24) [
-        libxslt
-        libxml2
-        docbook_xsl_ns
-        docbook5
-      ]
-      ++ lib.optionals (enableDocumentation && atLeast24) [
-        (lib.getBin lowdown-unsandboxed)
-        mdbook
-      ]
-      ++ lib.optionals (atLeast213 && enableDocumentation) [
-        mdbook-linkcheck
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isLinux [
-        util-linuxMinimal
-      ];
-
-    buildInputs =
-      [
-        boost
-        brotli
-        bzip2
-        curl
-        editline
-        libsodium
-        openssl
-        sqlite
-        xz
-        gtest
-        libarchive
-        lowdown
-      ]
-      ++ lib.optionals atLeast220 [
-        libgit2
-      ]
-      ++ lib.optionals (atLeast224 || lib.versionAtLeast version "pre20240626") [
-        toml11
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        Security
-      ]
-      ++ lib.optionals (stdenv.hostPlatform.isx86_64) [
-        libcpuid
-      ]
-      ++ lib.optionals atLeast214 [
-        rapidcheck
-      ]
-      ++ lib.optionals withLibseccomp [
-        libseccomp
-      ]
-      ++ lib.optionals withAWS [
-        aws-sdk-cpp
-      ]
-      ++ lib.optional (atLeast218 && stdenv.hostPlatform.isDarwin) [
-        darwin.apple_sdk.libs.sandbox
-      ];
-
-    propagatedBuildInputs =
-      [
-        boehmgc
-      ]
-      ++ lib.optionals (atLeast27) [
-        nlohmann_json
-      ];
-
-    postPatch = ''
-      patchShebangs --build tests
-    '';
-
-    preConfigure =
-      # Copy libboost_context so we don't get all of Boost in our closure.
-      # https://github.com/NixOS/nixpkgs/issues/45462
-      lib.optionalString (!enableStatic) ''
-        mkdir -p $out/lib
-        cp -pd ${boost}/lib/{libboost_context*,libboost_thread*,libboost_system*} $out/lib
-        rm -f $out/lib/*.a
-        ${lib.optionalString stdenv.hostPlatform.isLinux ''
-          chmod u+w $out/lib/*.so.*
-          patchelf --set-rpath $out/lib:${lib.getLib stdenv.cc.cc}/lib $out/lib/libboost_thread.so.*
-        ''}
-      ''
-      +
-        # On all versions before c9f51e87057652db0013289a95deffba495b35e7, which
-        # removes config.nix entirely and is not present in 2.3.x, we need to
-        # patch around an issue where the Nix configure step pulls in the build
-        # system's bash and other utilities when cross-compiling.
-        lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform && !atLeast24) ''
-          mkdir tmp/
-          substitute corepkgs/config.nix.in tmp/config.nix.in \
-            --subst-var-by bash ${bash}/bin/bash \
-            --subst-var-by coreutils ${coreutils}/bin \
-            --subst-var-by bzip2 ${bzip2}/bin/bzip2 \
-            --subst-var-by gzip ${gzip}/bin/gzip \
-            --subst-var-by xz ${xz}/bin/xz \
-            --subst-var-by tar ${gnutar}/bin/tar \
-            --subst-var-by tr ${coreutils}/bin/tr
-          mv tmp/config.nix.in corepkgs/config.nix.in
-        '';
-
-    configureFlags =
-      [
-        "--with-store-dir=${storeDir}"
-        "--localstatedir=${stateDir}"
-        "--sysconfdir=${confDir}"
-        "--enable-gc"
-      ]
-      ++ lib.optionals (!enableDocumentation) [
-        "--disable-doc-gen"
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isLinux [
-        "--with-sandbox-shell=${busybox-sandbox-shell}/bin/busybox"
-      ]
-      ++ lib.optionals (atLeast210 && stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isStatic) [
-        "--enable-embedded-sandbox-shell"
-      ]
-      ++
-        lib.optionals
-          (
-            stdenv.hostPlatform != stdenv.buildPlatform
-            && stdenv.hostPlatform ? nix
-            && stdenv.hostPlatform.nix ? system
-          )
-          [
-            "--with-system=${stdenv.hostPlatform.nix.system}"
-          ]
-      ++ lib.optionals (!withLibseccomp) [
-        # RISC-V support in progress https://github.com/seccomp/libseccomp/pull/50
-        "--disable-seccomp-sandboxing"
-      ]
-      ++ lib.optionals (atLeast210 && stdenv.cc.isGNU && !enableStatic) [
-        "--enable-lto"
-      ];
-
-    makeFlags =
-      [
-        # gcc runs multi-threaded LTO using make and does not yet detect the new fifo:/path style
-        # of make jobserver. until gcc adds support for this we have to instruct make to use this
-        # old style or LTO builds will run their linking on only one thread, which takes forever.
-        "--jobserver-style=pipe"
-        "profiledir=$(out)/etc/profile.d"
-      ]
-      ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "PRECOMPILE_HEADERS=0"
-      ++ lib.optional (stdenv.hostPlatform.isDarwin) "PRECOMPILE_HEADERS=1";
-
-    installFlags = [ "sysconfdir=$(out)/etc" ];
-
-    doInstallCheck = true;
-    installCheckTarget = if atLeast210 then "installcheck" else null;
-
-    # socket path becomes too long otherwise
-    preInstallCheck =
-      lib.optionalString stdenv.hostPlatform.isDarwin ''
-        export TMPDIR=$NIX_BUILD_TOP
-      ''
-      # Prevent crashes in libcurl due to invoking Objective-C `+initialize` methods after `fork`.
-      # See http://sealiesoftware.com/blog/archive/2017/6/5/Objective-C_and_fork_in_macOS_1013.html.
-      + lib.optionalString stdenv.hostPlatform.isDarwin ''
-        export OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES
-      ''
-      # See https://github.com/NixOS/nix/issues/5687
-      + lib.optionalString (atLeast25 && stdenv.hostPlatform.isDarwin) ''
-        echo "exit 99" > tests/gc-non-blocking.sh
-      '' # TODO: investigate why this broken
-      + lib.optionalString (atLeast25 && stdenv.hostPlatform.system == "aarch64-linux") ''
-        echo "exit 0" > tests/functional/flakes/show.sh
-      ''
-      + ''
-        # nixStatic otherwise does not find its man pages in tests.
-        export MANPATH=$man/share/man:$MANPATH
-      '';
-
-    separateDebugInfo = stdenv.hostPlatform.isLinux && (atLeast24 -> !enableStatic);
-
-    enableParallelBuilding = true;
-
-    passthru = {
-      inherit aws-sdk-cpp boehmgc;
-
-      perl-bindings = perl.pkgs.toPerlModule (
-        callPackage ./nix-perl.nix {
-          nix = self;
-          inherit Security;
-        }
-      );
-
-      tests = import ./tests.nix {
-        inherit
-          runCommand
-          version
-          src
-          lib
-          stdenv
-          pkgs
-          pkgsi686Linux
-          pkgsStatic
-          nixosTests
-          self_attribute_name
-          ;
-        nix = self;
-      };
-    };
-
-    # point 'nix edit' and ofborg at the file that defines the attribute,
-    # not this common file.
-    pos = builtins.unsafeGetAttrPos "version" args;
-    meta = with lib; {
-      description = "Powerful package manager that makes package management reliable and reproducible";
-      longDescription = ''
-        Nix is a powerful package manager for Linux and other Unix systems that
-        makes package management reliable and reproducible. It provides atomic
-        upgrades and rollbacks, side-by-side installation of multiple versions of
-        a package, multi-user package management and easy setup of build
-        environments.
-      '';
-      homepage = "https://nixos.org/";
-      license = licenses.lgpl21Plus;
-      inherit maintainers;
-      platforms = platforms.unix;
-      outputsToInstall = [ "out" ] ++ optional enableDocumentation "man";
-      mainProgram = "nix";
-      knownVulnerabilities = lib.optional (
-        !builtins.elem (lib.versions.majorMinor version) unaffectedByFodSandboxEscape && !atLeast221
-      ) "CVE-2024-27297";
-    };
-  };
-in
-self
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 5e0d3118a202..0e3029ae23ef 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -22,21 +22,41 @@
 let
 
   # Called for Nix < 2.26
-  common =
+  commonAutoconf =
     args:
-    nixDependencies.callPackage (import ./common.nix ({ inherit lib fetchFromGitHub; } // args)) {
+    nixDependencies.callPackage
+      (import ./common-autoconf.nix ({ inherit lib fetchFromGitHub; } // args))
+      {
+        inherit
+          Security
+          storeDir
+          stateDir
+          confDir
+          ;
+        boehmgc = nixDependencies.boehmgc-coroutine-patch;
+        aws-sdk-cpp =
+          if lib.versionAtLeast args.version "2.12pre" then
+            nixDependencies.aws-sdk-cpp
+          else
+            nixDependencies.aws-sdk-cpp-old;
+        libgit2 =
+          if lib.versionAtLeast args.version "2.25.0" then
+            nixDependencies.libgit2-thin-packfile
+          else
+            pkgs.libgit2;
+      };
+
+  # Called for Nix == 2.28. Transitional until we always use
+  # per-component packages.
+  commonMeson =
+    args:
+    nixDependencies.callPackage (import ./common-meson.nix ({ inherit lib fetchFromGitHub; } // args)) {
       inherit
         Security
         storeDir
         stateDir
         confDir
         ;
-      boehmgc = nixDependencies.boehmgc-coroutine-patch;
-      aws-sdk-cpp =
-        if lib.versionAtLeast args.version "2.12pre" then
-          nixDependencies.aws-sdk-cpp
-        else
-          nixDependencies.aws-sdk-cpp-old;
       libgit2 =
         if lib.versionAtLeast args.version "2.25.0" then
           nixDependencies.libgit2-thin-packfile
@@ -149,7 +169,7 @@ lib.makeExtensible (
     {
       nix_2_3 =
         (
-          (common {
+          (commonAutoconf {
             version = "2.3.18";
             hash = "sha256-jBz2Ub65eFYG+aWgSI3AJYvLSghio77fWQiIW1svA9U=";
             patches = [
@@ -166,84 +186,66 @@ lib.makeExtensible (
             enableParallelChecking = false;
           };
 
-      nix_2_18 = common {
+      nix_2_18 = commonAutoconf {
         version = "2.18.9";
         hash = "sha256-RrOFlDGmRXcVRV2p2HqHGqvzGNyWoD0Dado/BNlJ1SI=";
         self_attribute_name = "nix_2_18";
       };
 
-      nix_2_19 = common {
+      nix_2_19 = commonAutoconf {
         version = "2.19.7";
         hash = "sha256-CkT1SNwRYYQdN2X4cTt1WX3YZfKZFWf7O1YTEo1APfc=";
         self_attribute_name = "nix_2_19";
       };
 
-      nix_2_20 = common {
+      nix_2_20 = commonAutoconf {
         version = "2.20.9";
         hash = "sha256-b7smrbPLP/wcoBFCJ8j1UDNj0p4jiKT/6mNlDdlrOXA=";
         self_attribute_name = "nix_2_20";
       };
 
-      nix_2_21 = common {
+      nix_2_21 = commonAutoconf {
         version = "2.21.5";
         hash = "sha256-/+TLpd6hvYMJFoeJvVZ+bZzjwY/jP6CxJRGmwKcXbI0=";
         self_attribute_name = "nix_2_21";
       };
 
-      nix_2_22 = common {
+      nix_2_22 = commonAutoconf {
         version = "2.22.4";
         hash = "sha256-JWjJzMA+CeyImMgP2dhSBHQW4CS8wg7fc2zQ4WdKuBo=";
         self_attribute_name = "nix_2_22";
       };
 
-      nix_2_23 = common {
+      nix_2_23 = commonAutoconf {
         version = "2.23.4";
         hash = "sha256-rugH4TUicHEdVfy3UuAobFIutqbuVco8Yg/z81g7clE=";
         self_attribute_name = "nix_2_23";
       };
 
-      nix_2_24 = common {
+      nix_2_24 = commonAutoconf {
         version = "2.24.14";
         hash = "sha256-SthMCsj6POjawLnJq9+lj/UzObX9skaeN1UGmMZiwTY=";
         self_attribute_name = "nix_2_24";
       };
 
-      nix_2_25 = common {
-        version = "2.25.2";
-        hash = "sha256-MZNpb4awWHXU+kGmH58VUB7M9l6UVo33riuQLTbMh4E=";
+      nix_2_25 = commonAutoconf {
+        version = "2.25.5";
+        hash = "sha256-9xrQhrqHCSqWsQveykZvG/ZMu0se66fUQw3xVSg6BpQ=";
         self_attribute_name = "nix_2_25";
       };
 
-      nixComponents_2_26 = nixDependencies.callPackage ./modular/packages.nix rec {
+      nix_2_26 = commonMeson {
         version = "2.26.3";
-        inherit (self.nix_2_24.meta) maintainers;
-        otherSplices = generateSplicesForNixComponents "nixComponents_2_26";
-        src = fetchFromGitHub {
-          owner = "NixOS";
-          repo = "nix";
-          tag = version;
-          hash = "sha256-5ZV8YqU8mfFmoAMiUEuBqNwk0T3vUR//x1D12BiYCeY=";
-        };
+        hash = "sha256-R+HAPvD+AjiyRHZP/elkvka33G499EKT8ntyF/EPPRI=";
+        self_attribute_name = "nix_2_28";
       };
 
-      # Note, this might eventually become an alias, as packages should
-      # depend on the components they need in `nixComponents_2_26`.
-      nix_2_26 = addTests "nix_2_26" self.nixComponents_2_26.nix-everything;
-
-      nixComponents_2_28 = nixDependencies.callPackage ./modular/packages.nix rec {
+      nix_2_28 = commonMeson {
         version = "2.28.1";
-        inherit (self.nix_2_24.meta) maintainers;
-        otherSplices = generateSplicesForNixComponents "nixComponents_2_28";
-        src = fetchFromGitHub {
-          owner = "NixOS";
-          repo = "nix";
-          rev = version;
-          hash = "sha256-R+HAPvD+AjiyRHZP/elkvka33G499EKT8ntyF/EPPRI=";
-        };
+        hash = "sha256-R+HAPvD+AjiyRHZP/elkvka33G499EKT8ntyF/EPPRI=";
+        self_attribute_name = "nix_2_28";
       };
 
-      nix_2_28 = addTests "nix_2_28" self.nixComponents_2_28.nix-everything;
-
       nixComponents_git = nixDependencies.callPackage ./modular/packages.nix rec {
         version = "2.29pre20250407_${lib.substring 0 8 src.rev}";
         inherit (self.nix_2_24.meta) maintainers;
diff --git a/pkgs/tools/package-management/nix/nix-perl.nix b/pkgs/tools/package-management/nix/nix-perl.nix
index 99ce5101265b..f3b42e4c7c2e 100644
--- a/pkgs/tools/package-management/nix/nix-perl.nix
+++ b/pkgs/tools/package-management/nix/nix-perl.nix
@@ -14,11 +14,13 @@
   meson,
   ninja,
   bzip2,
+  libarchive,
 }:
 
 let
   atLeast223 = lib.versionAtLeast nix.version "2.23";
   atLeast224 = lib.versionAtLeast nix.version "2.24";
+  atLeast226 = lib.versionAtLeast nix.version "2.26";
 
   mkConfigureOption =
     {
@@ -39,21 +41,24 @@ stdenv.mkDerivation (finalAttrs: {
   postUnpack = "sourceRoot=$sourceRoot/${lib.optionalString atLeast224 "src"}/perl";
 
   # TODO: Remove this once the nix build also uses meson
-  postPatch = lib.optionalString atLeast224 ''
+  postPatch = lib.optionalString (atLeast224 && lib.versionOlder nix.version "2.27") ''
     substituteInPlace lib/Nix/Store.xs \
       --replace-fail 'config-util.hh' 'nix/config.h' \
       --replace-fail 'config-store.hh' 'nix/config.h'
   '';
 
-  buildInputs = [
-    boost
-    bzip2
-    curl
-    libsodium
-    nix
-    perl
-    xz
-  ] ++ lib.optional (stdenv.hostPlatform.isDarwin) Security;
+  buildInputs =
+    [
+      boost
+      bzip2
+      curl
+      libsodium
+      nix
+      perl
+      xz
+    ]
+    ++ lib.optional (stdenv.hostPlatform.isDarwin) Security
+    ++ lib.optional atLeast226 libarchive;
 
   # Not cross-safe since Nix checks for curl/perl via
   # NEED_PROG/find_program, but both seem to be needed at runtime
