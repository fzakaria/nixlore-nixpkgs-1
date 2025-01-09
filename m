From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] uutils-coreutils: move to by-name
Date: Thu, 09 Jan 2025 10:57:44 +0000
Message-ID: <372336.patch.9f752d2c084c@nixpkgs.nixlore.dev>
In-Reply-To: <372336@nixpkgs.nixlore.dev>
References: <372336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372336/commits/9f752d2c084ce7cac5fbd29dde8999c00709452a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-coreutils/package.nix | 58 +++++++++++++++++
 pkgs/tools/misc/uutils-coreutils/default.nix | 65 --------------------
 pkgs/top-level/all-packages.nix              |  5 --
 3 files changed, 58 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/uu/uutils-coreutils/package.nix
 delete mode 100644 pkgs/tools/misc/uutils-coreutils/default.nix

diff --git a/pkgs/by-name/uu/uutils-coreutils/package.nix b/pkgs/by-name/uu/uutils-coreutils/package.nix
new file mode 100644
index 000000000000..31bfa78779ae
--- /dev/null
+++ b/pkgs/by-name/uu/uutils-coreutils/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  cargo,
+  python3Packages,
+  prefix ? "uutils-",
+  buildMulticallBinary ? true,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "uutils-coreutils";
+  version = "0.0.28";
+
+  src = fetchFromGitHub {
+    owner = "uutils";
+    repo = "coreutils";
+    tag = version;
+    hash = "sha256-Gwks+xTkwK5dgV9AkSthIrhBNwq/WvM9SNr0wR/SBSM=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    name = "uutils-coreutils-${version}";
+    hash = "sha256-i7RvsgtmkH8og8lkRQURWLrzrhPkxans+KME2Ili0wM=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    python3Packages.sphinx
+  ];
+
+  makeFlags =
+    [
+      "CARGO=${lib.getExe cargo}"
+      "PREFIX=${placeholder "out"}"
+      "PROFILE=release"
+      "INSTALLDIR_MAN=${placeholder "out"}/share/man/man1"
+    ]
+    ++ lib.optionals (prefix != null) [ "PROG_PREFIX=${prefix}" ]
+    ++ lib.optionals buildMulticallBinary [ "MULTICALL=y" ];
+
+  # too many impure/platform-dependent tests
+  doCheck = false;
+
+  meta = {
+    description = "Cross-platform Rust rewrite of the GNU coreutils";
+    longDescription = ''
+      uutils is an attempt at writing universal (as in cross-platform)
+      CLI utils in Rust. This repo is to aggregate the GNU coreutils rewrites.
+    '';
+    homepage = "https://github.com/uutils/coreutils";
+    maintainers = with lib.maintainers; [ siraben ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/tools/misc/uutils-coreutils/default.nix b/pkgs/tools/misc/uutils-coreutils/default.nix
deleted file mode 100644
index 3c0c6aa8738a..000000000000
--- a/pkgs/tools/misc/uutils-coreutils/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  cargo,
-  sphinx,
-  Security,
-  libiconv,
-  prefix ? "uutils-",
-  buildMulticallBinary ? true,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "uutils-coreutils";
-  version = "0.0.28";
-
-  src = fetchFromGitHub {
-    owner = "uutils";
-    repo = "coreutils";
-    tag = version;
-    hash = "sha256-Gwks+xTkwK5dgV9AkSthIrhBNwq/WvM9SNr0wR/SBSM=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoTarball {
-    inherit src;
-    name = "uutils-coreutils-${version}";
-    hash = "sha256-i7RvsgtmkH8og8lkRQURWLrzrhPkxans+KME2Ili0wM=";
-  };
-
-  nativeBuildInputs = [
-    rustPlatform.cargoSetupHook
-    sphinx
-  ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    Security
-    libiconv
-  ];
-
-  makeFlags =
-    [
-      "CARGO=${cargo}/bin/cargo"
-      "PREFIX=${placeholder "out"}"
-      "PROFILE=release"
-      "INSTALLDIR_MAN=${placeholder "out"}/share/man/man1"
-    ]
-    ++ lib.optionals (prefix != null) [ "PROG_PREFIX=${prefix}" ]
-    ++ lib.optionals buildMulticallBinary [ "MULTICALL=y" ];
-
-  # too many impure/platform-dependent tests
-  doCheck = false;
-
-  meta = {
-    description = "Cross-platform Rust rewrite of the GNU coreutils";
-    longDescription = ''
-      uutils is an attempt at writing universal (as in cross-platform)
-      CLI utils in Rust. This repo is to aggregate the GNU coreutils rewrites.
-    '';
-    homepage = "https://github.com/uutils/coreutils";
-    maintainers = with lib.maintainers; [ siraben ];
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 678148fc1606..574c84ca64e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3170,11 +3170,6 @@ with pkgs;
 
   uusi = haskell.lib.compose.justStaticExecutables haskellPackages.uusi;
 
-  uutils-coreutils = callPackage ../tools/misc/uutils-coreutils {
-    inherit (python3Packages) sphinx;
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   uutils-coreutils-noprefix = uutils-coreutils.override { prefix = null; };
 
   vorta = qt6Packages.callPackage ../applications/backup/vorta { };
