From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stanc: move to by-name, refactor
Date: Thu, 21 Mar 2024 14:08:47 +0000
Message-ID: <297730.patch.2f323d47e33c@nixpkgs.nixlore.dev>
In-Reply-To: <297730@nixpkgs.nixlore.dev>
References: <297730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297730/commits/2f323d47e33c273da8e3609d9cf08904afc9946c
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stanc/package.nix            | 38 +++++++++++++++++
 pkgs/development/compilers/stanc/default.nix | 44 --------------------
 pkgs/top-level/all-packages.nix              |  4 --
 3 files changed, 38 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/st/stanc/package.nix
 delete mode 100644 pkgs/development/compilers/stanc/default.nix

diff --git a/pkgs/by-name/st/stanc/package.nix b/pkgs/by-name/st/stanc/package.nix
new file mode 100644
index 000000000000..e5e6f79eb8cd
--- /dev/null
+++ b/pkgs/by-name/st/stanc/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  ocamlPackages,
+}:
+
+ocamlPackages.buildDunePackage rec {
+  pname = "stanc";
+  version = "2.34.0";
+
+  minimalOCamlVersion = "4.12";
+  duneVersion = "3";
+
+  src = fetchFromGitHub {
+    owner = "stan-dev";
+    repo = "stanc3";
+    rev = "v${version}";
+    hash = "sha256-ixZCix3oLZhzs08JbmbNCO0lhAu1Jf+KnpHNKlU/FaA=";
+  };
+
+  nativeBuildInputs = with ocamlPackages; [ menhir ];
+
+  buildInputs = with ocamlPackages; [
+    core_unix
+    menhirLib
+    ppx_deriving
+    fmt
+    yojson
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/stan-dev/stanc3";
+    description = "The Stan compiler and utilities";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ wegank ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/compilers/stanc/default.nix b/pkgs/development/compilers/stanc/default.nix
deleted file mode 100644
index 66671823d866..000000000000
--- a/pkgs/development/compilers/stanc/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib
-, fetchFromGitHub
-, ocamlPackages
-}:
-
-ocamlPackages.buildDunePackage rec {
-  pname = "stanc";
-  version = "2.34.0";
-
-  minimalOCamlVersion = "4.12";
-  duneVersion = "3";
-
-  src = fetchFromGitHub {
-    owner = "stan-dev";
-    repo = "stanc3";
-    rev = "v${version}";
-    hash = "sha256-ixZCix3oLZhzs08JbmbNCO0lhAu1Jf+KnpHNKlU/FaA=";
-  };
-
-  # Error: This expression has type [ `Use_Sys_unix ]
-  postPatch = ''
-    substituteInPlace test/integration/run_bin_on_args.ml \
-      --replace "if Sys.file_exists (to_windows path) then to_windows cmd else cmd" "cmd"
-  '';
-
-  nativeBuildInputs = with ocamlPackages; [
-    menhir
-  ];
-  buildInputs = with ocamlPackages; [
-    core_unix
-    menhirLib
-    ppx_deriving
-    fmt
-    yojson
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/stan-dev/stanc3";
-    description = "The Stan compiler and utilities";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ wegank ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8fbc09e2afac..c84cda115f47 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17086,10 +17086,6 @@ with pkgs;
 
   stalin = callPackage ../development/compilers/stalin { };
 
-  stanc = callPackage ../development/compilers/stanc {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14_janeStreet_0_15;
-  };
-
   metaBuildEnv = callPackage ../development/compilers/meta-environment/meta-build-env { };
 
   svd2rust = callPackage ../development/tools/rust/svd2rust { };
