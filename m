From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ripasso-cursive: move to by-name
Date: Wed, 04 Dec 2024 12:04:10 +0000
Message-ID: <361736.patch.7376feb6bb23@nixpkgs.nixlore.dev>
In-Reply-To: <361736@nixpkgs.nixlore.dev>
References: <361736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361736/commits/7376feb6bb2312d952e80ec5c996218d0c382476
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ri/ripasso-cursive/fix-tests.patch        | 12 +++
 pkgs/by-name/ri/ripasso-cursive/package.nix   | 68 +++++++++++++++++
 pkgs/tools/security/ripasso/cursive.nix       | 76 -------------------
 pkgs/tools/security/ripasso/fix-tests.patch   | 12 ---
 pkgs/top-level/all-packages.nix               |  4 -
 5 files changed, 80 insertions(+), 92 deletions(-)
 create mode 100644 pkgs/by-name/ri/ripasso-cursive/fix-tests.patch
 create mode 100644 pkgs/by-name/ri/ripasso-cursive/package.nix
 delete mode 100644 pkgs/tools/security/ripasso/cursive.nix
 delete mode 100644 pkgs/tools/security/ripasso/fix-tests.patch

diff --git a/pkgs/by-name/ri/ripasso-cursive/fix-tests.patch b/pkgs/by-name/ri/ripasso-cursive/fix-tests.patch
new file mode 100644
index 000000000000..dbb4b2dfd318
--- /dev/null
+++ b/pkgs/by-name/ri/ripasso-cursive/fix-tests.patch
@@ -0,0 +1,12 @@
+diff --git a/src/tests/test_helpers.rs b/src/tests/test_helpers.rs
+index 73e4175..d2ed70b 100644
+--- a/src/tests/test_helpers.rs
++++ b/src/tests/test_helpers.rs
+@@ -53,6 +53,7 @@ fn get_testres_path() -> PathBuf {
+     base_path.pop();
+     base_path.pop();
+     base_path.pop();
++    base_path.pop();
+     base_path.push("testres");
+ 
+     base_path
diff --git a/pkgs/by-name/ri/ripasso-cursive/package.nix b/pkgs/by-name/ri/ripasso-cursive/package.nix
new file mode 100644
index 000000000000..a595a724de2b
--- /dev/null
+++ b/pkgs/by-name/ri/ripasso-cursive/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  python3,
+  openssl,
+  libgpg-error,
+  gpgme,
+  xorg,
+  nettle,
+  clang,
+  installShellFiles,
+}:
+
+rustPlatform.buildRustPackage rec {
+  version = "0.7.0";
+  pname = "ripasso-cursive";
+
+  src = fetchFromGitHub {
+    owner = "cortex";
+    repo = "ripasso";
+    rev = "release-${version}";
+    hash = "sha256-j98X/+UTea4lCtFfMpClnfcKlvxm4DpOujLc0xc3VUY=";
+  };
+
+  cargoHash = "sha256-dP8H4OOgtQEBEJxpbaR3KnXFtgBdX4r+dCpBJjBK1MM=";
+
+  patches = [
+    ./fix-tests.patch
+  ];
+
+  cargoBuildFlags = [ "-p ripasso-cursive" ];
+
+  nativeBuildInputs = [
+    pkg-config
+    gpgme
+    python3
+    installShellFiles
+    clang
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    openssl
+    libgpg-error
+    gpgme
+    xorg.libxcb
+    nettle
+  ];
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  postInstall = ''
+    installManPage target/man-page/cursive/ripasso-cursive.1
+  '';
+
+  meta = with lib; {
+    description = "Simple password manager written in Rust";
+    mainProgram = "ripasso-cursive";
+    homepage = "https://github.com/cortex/ripasso";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ sgo ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/tools/security/ripasso/cursive.nix b/pkgs/tools/security/ripasso/cursive.nix
deleted file mode 100644
index 21641754374b..000000000000
--- a/pkgs/tools/security/ripasso/cursive.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  stdenv,
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  python3,
-  openssl,
-  libgpg-error,
-  gpgme,
-  xorg,
-  nettle,
-  clang,
-  AppKit,
-  Security,
-  installShellFiles,
-}:
-
-rustPlatform.buildRustPackage rec {
-  version = "0.7.0";
-  pname = "ripasso-cursive";
-
-  src = fetchFromGitHub {
-    owner = "cortex";
-    repo = "ripasso";
-    rev = "release-${version}";
-    hash = "sha256-j98X/+UTea4lCtFfMpClnfcKlvxm4DpOujLc0xc3VUY=";
-  };
-
-  cargoHash = "sha256-dP8H4OOgtQEBEJxpbaR3KnXFtgBdX4r+dCpBJjBK1MM=";
-
-  patches = [
-    ./fix-tests.patch
-  ];
-
-  cargoBuildFlags = [ "-p ripasso-cursive" ];
-
-  nativeBuildInputs = [
-    pkg-config
-    gpgme
-    python3
-    installShellFiles
-    clang
-    rustPlatform.bindgenHook
-  ];
-
-  buildInputs =
-    [
-      openssl
-      libgpg-error
-      gpgme
-      xorg.libxcb
-      nettle
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      AppKit
-      Security
-    ];
-
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
-  postInstall = ''
-    installManPage target/man-page/cursive/ripasso-cursive.1
-  '';
-
-  meta = with lib; {
-    description = "Simple password manager written in Rust";
-    mainProgram = "ripasso-cursive";
-    homepage = "https://github.com/cortex/ripasso";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ sgo ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/tools/security/ripasso/fix-tests.patch b/pkgs/tools/security/ripasso/fix-tests.patch
deleted file mode 100644
index dbb4b2dfd318..000000000000
--- a/pkgs/tools/security/ripasso/fix-tests.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/tests/test_helpers.rs b/src/tests/test_helpers.rs
-index 73e4175..d2ed70b 100644
---- a/src/tests/test_helpers.rs
-+++ b/src/tests/test_helpers.rs
-@@ -53,6 +53,7 @@ fn get_testres_path() -> PathBuf {
-     base_path.pop();
-     base_path.pop();
-     base_path.pop();
-+    base_path.pop();
-     base_path.push("testres");
- 
-     base_path
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7c3a0a6b7b0..8926c2fe0980 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2696,10 +2696,6 @@ with pkgs;
 
   razergenie = libsForQt5.callPackage ../applications/misc/razergenie { };
 
-  ripasso-cursive = callPackage ../tools/security/ripasso/cursive.nix {
-    inherit (darwin.apple_sdk.frameworks) AppKit Security;
-  };
-
   roundcube = callPackage ../servers/roundcube { };
 
   roundcubePlugins = dontRecurseIntoAttrs (callPackage ../servers/roundcube/plugins { });
