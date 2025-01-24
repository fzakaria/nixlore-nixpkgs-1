From: "hellwolf" <hellwolf@freehell.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] echidna: 2.2.3 -> 2.2.6
Date: Fri, 24 Jan 2025 22:19:11 +0000
Message-ID: <376526.patch.38c5d6a1a752@nixpkgs.nixlore.dev>
In-Reply-To: <376526@nixpkgs.nixlore.dev>
References: <376526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376526/commits/38c5d6a1a75272e480383d3dd7dbba1410dc3fc5
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- move to by-name folder
- fix: runtime depends on slither-analyzer through wrapProgram
---
 pkgs/by-name/ec/echidna/package.nix     | 120 +++++++++++++++++++++++
 pkgs/tools/security/echidna/default.nix | 121 ------------------------
 pkgs/top-level/all-packages.nix         |   2 -
 3 files changed, 120 insertions(+), 123 deletions(-)
 create mode 100644 pkgs/by-name/ec/echidna/package.nix
 delete mode 100644 pkgs/tools/security/echidna/default.nix

diff --git a/pkgs/by-name/ec/echidna/package.nix b/pkgs/by-name/ec/echidna/package.nix
new file mode 100644
index 000000000000..9d551e510535
--- /dev/null
+++ b/pkgs/by-name/ec/echidna/package.nix
@@ -0,0 +1,120 @@
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  haskellPackages,
+  fetchFromGitHub,
+  # dependencies
+  slither-analyzer,
+}:
+
+haskellPackages.mkDerivation rec {
+  pname = "echidna";
+  version = "2.2.6";
+
+  src = fetchFromGitHub {
+    owner = "crytic";
+    repo = "echidna";
+    tag = "v${version}";
+    sha256 = "sha256-5nzis7MXOqs0bhx2jrEexjZYZI2qY6D0D7AWO+SPs+A=";
+  };
+
+  isExecutable = true;
+
+  buildTools = with haskellPackages; [
+    hpack
+  ];
+
+  executableHaskellDepends = with haskellPackages; [
+    # base dependencies
+    aeson
+    base
+    containers
+    directory
+    hevm
+    MonadRandom
+    mtl
+    text
+    # library dependencies
+    ansi-terminal
+    async
+    base16-bytestring
+    binary
+    brick
+    bytestring
+    data-bword
+    data-dword
+    deepseq
+    exceptions
+    extra
+    filepath
+    hashable
+    html-conduit
+    html-entities
+    http-conduit
+    ListLike
+    optics
+    optics-core
+    process
+    random
+    rosezipper
+    semver
+    signal
+    split
+    strip-ansi-escape
+    time
+    unliftio
+    utf8-string
+    vector
+    vty
+    vty-crossplatform
+    wai-extra
+    warp
+    word-wrap
+    xml-conduit
+    yaml
+    # executable dependencies
+    code-page
+    filepath
+    hashable
+    optparse-applicative
+    time
+    with-utf8
+  ];
+
+  executableToolDepends = [
+    makeWrapper
+  ];
+
+  preConfigure = ''
+    hpack
+  '';
+
+  postInstall =
+    with haskellPackages;
+    # https://github.com/NixOS/nixpkgs/pull/304352
+    lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+      remove-references-to -t ${warp.out} "$out/bin/echidna"
+      remove-references-to -t ${wreq.out} "$out/bin/echidna"
+    ''
+    # make slither-analyzer a runtime dependency
+    + ''
+      wrapProgram $out/bin/echidna \
+        --prefix PATH : ${lib.makeBinPath [ slither-analyzer ]}
+    '';
+
+  doHaddock = false;
+
+  # tests depend on a specific version of solc
+  doCheck = false;
+
+  homepage = "https://github.com/crytic/echidna";
+  description = "Ethereum smart contract fuzzer";
+  license = lib.licenses.agpl3Plus;
+  maintainers = with lib.maintainers; [
+    arturcygan
+    hellwolf
+  ];
+  platforms = lib.platforms.unix;
+  mainProgram = "echidna";
+}
diff --git a/pkgs/tools/security/echidna/default.nix b/pkgs/tools/security/echidna/default.nix
deleted file mode 100644
index f3bfb9fbffee..000000000000
--- a/pkgs/tools/security/echidna/default.nix
+++ /dev/null
@@ -1,121 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchpatch,
-  mkDerivation,
-  fetchFromGitHub,
-  haskellPackages,
-  slither-analyzer,
-}:
-
-mkDerivation (
-  rec {
-    pname = "echidna";
-    version = "2.2.3";
-
-    src = fetchFromGitHub {
-      owner = "crytic";
-      repo = "echidna";
-      rev = "v${version}";
-      sha256 = "sha256-NJ2G6EkexYE4P3GD7PZ+lLEs1dqnoqIB2zfAOD5SQ8M=";
-    };
-
-    patches = [
-      # Support cross platform vty 6.x with vty-crossplatform
-      # https://github.com/crytic/echidna/pull/1290
-      (fetchpatch {
-        url = "https://github.com/crytic/echidna/commit/2913b027d7e793390ed489ef6a47d23ec9b3c800.patch";
-        hash = "sha256-5CGD9nDbDUTG869xUybWYSvGRsrm7JP7n0WMBNYfayw=";
-      })
-    ];
-
-    isExecutable = true;
-
-    libraryToolDepends = with haskellPackages; [ haskellPackages.hpack ];
-
-    executableHaskellDepends = with haskellPackages; [
-      # package.yaml - dependencies
-      base
-      aeson
-      async
-      base16-bytestring
-      binary
-      bytestring
-      code-page
-      containers
-      data-bword
-      data-dword
-      deepseq
-      extra
-      directory
-      exceptions
-      filepath
-      hashable
-      hevm
-      html-entities
-      ListLike
-      MonadRandom
-      mtl
-      optparse-applicative
-      optics
-      optics-core
-      process
-      random
-      rosezipper
-      semver
-      split
-      text
-      transformers
-      time
-      unliftio
-      utf8-string
-      vector
-      with-utf8
-      word-wrap
-      yaml
-      http-conduit
-      html-conduit
-      warp
-      wai-extra
-      xml-conduit
-      strip-ansi-escape
-      # package.yaml - dependencies when "!os(windows)"
-      brick
-      unix
-      vty
-    ];
-
-    # Note: there is also a runtime dependency of slither-analyzer. So, let's include it.
-    executableSystemDepends = [ slither-analyzer ];
-
-    preConfigure = ''
-      hpack
-    '';
-
-    shellHook = "hpack";
-
-    doHaddock = false;
-
-    # tests depend on a specific version of solc
-    doCheck = false;
-
-    description = "Ethereum smart contract fuzzer";
-    homepage = "https://github.com/crytic/echidna";
-    license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [
-      arturcygan
-      hellwolf
-    ];
-    platforms = lib.platforms.unix;
-    mainProgram = "echidna-test";
-
-  }
-  // lib.optionalAttrs (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) {
-
-    # https://github.com/NixOS/nixpkgs/pull/304352
-    postInstall = with haskellPackages; ''
-      remove-references-to -t ${warp.out} "$out/bin/echidna"
-      remove-references-to -t ${wreq.out} "$out/bin/echidna"
-    '';
-  }
-)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b9b6e71af37..7a2782350259 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1759,8 +1759,6 @@ with pkgs;
 
   dkimpy = with python3Packages; toPythonApplication dkimpy;
 
-  echidna = haskell.lib.compose.justStaticExecutables (haskellPackages.callPackage ../tools/security/echidna { });
-
   esbuild = callPackage ../development/tools/esbuild { };
 
   esbuild_netlify = callPackage ../development/tools/esbuild/netlify.nix { };
