From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vid-stab: Move to pkgs/by-name
Date: Sat, 07 Sep 2024 12:34:36 +0000
Message-ID: <340300.patch.0f74b6497d8d@nixpkgs.nixlore.dev>
In-Reply-To: <340300@nixpkgs.nixlore.dev>
References: <340300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340300/commits/0f74b6497d8df61b86cb629953af65d200ee3e2d
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vid-stab/package.nix          | 25 +++++++++++++++++++
 .../libraries/vid-stab/default.nix            | 25 -------------------
 pkgs/top-level/all-packages.nix               |  4 ---
 3 files changed, 25 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/vi/vid-stab/package.nix
 delete mode 100644 pkgs/development/libraries/vid-stab/default.nix

diff --git a/pkgs/by-name/vi/vid-stab/package.nix b/pkgs/by-name/vi/vid-stab/package.nix
new file mode 100644
index 000000000000..24e81bc05a41
--- /dev/null
+++ b/pkgs/by-name/vi/vid-stab/package.nix
@@ -0,0 +1,25 @@
+{ lib, stdenv, fetchFromGitHub, cmake, llvmPackages }:
+
+stdenv.mkDerivation rec {
+  pname = "vid.stab";
+  version = "unstable-2022-05-30";
+
+  src = fetchFromGitHub {
+    owner = "georgmartius";
+    repo = pname;
+    rev = "90c76aca2cb06c3ff6f7476a7cd6851b39436656";
+    sha256 = "sha256-p1VRnkBeUpET3O2FmaJMyN5/EoSOQLdmRIVbzZcQaKY=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  propagatedBuildInputs = lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
+
+  meta = with lib; {
+    description = "Video stabilization library";
+    homepage = "http://public.hronopik.de/vid.stab/";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ codyopel ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/vid-stab/default.nix b/pkgs/development/libraries/vid-stab/default.nix
deleted file mode 100644
index a1eb5cf53e5d..000000000000
--- a/pkgs/development/libraries/vid-stab/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, openmp }:
-
-stdenv.mkDerivation rec {
-  pname = "vid.stab";
-  version = "unstable-2022-05-30";
-
-  src = fetchFromGitHub {
-    owner = "georgmartius";
-    repo = pname;
-    rev = "90c76aca2cb06c3ff6f7476a7cd6851b39436656";
-    sha256 = "sha256-p1VRnkBeUpET3O2FmaJMyN5/EoSOQLdmRIVbzZcQaKY=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  propagatedBuildInputs = lib.optionals stdenv.cc.isClang [ openmp ];
-
-  meta = with lib; {
-    description = "Video stabilization library";
-    homepage = "http://public.hronopik.de/vid.stab/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ codyopel ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 96b015cc65dd..0d2bad84d63e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23977,10 +23977,6 @@ with pkgs;
 
   vencord-web-extension = callPackage ../by-name/ve/vencord/package.nix { buildWebExtension = true; };
 
-  vid-stab = callPackage ../development/libraries/vid-stab {
-    inherit (llvmPackages) openmp;
-  };
-
   vigra = callPackage ../development/libraries/vigra {
     hdf5 = hdf5.override { usev110Api = true; };
   };
