From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] aocl-utils: 4.2 -> 5.0
Date: Wed, 16 Oct 2024 06:24:39 +0000
Message-ID: <348969.patch.584765715a1a@nixpkgs.nixlore.dev>
In-Reply-To: <348969@nixpkgs.nixlore.dev>
References: <348969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348969/commits/584765715a1ae4062e20c7922cb8794f18e8f47d
X-GitHub-Login: growler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ao/aocl-utils/package.nix      | 11 +++++++++--
 pkgs/by-name/ao/aocl-utils/pkg-config.patch | 14 ++++++++++++++
 2 files changed, 23 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ao/aocl-utils/pkg-config.patch

diff --git a/pkgs/by-name/ao/aocl-utils/package.nix b/pkgs/by-name/ao/aocl-utils/package.nix
index b4a64d316c65..6bb0dc69601a 100644
--- a/pkgs/by-name/ao/aocl-utils/package.nix
+++ b/pkgs/by-name/ao/aocl-utils/package.nix
@@ -2,17 +2,24 @@
 
 stdenv.mkDerivation rec {
   pname = "aocl-utils";
-  version = "4.2";
+  version = "5.0";
 
   src = fetchFromGitHub {
     owner = "amd";
     repo = "aocl-utils";
     rev = version;
-    hash = "sha256-tjmCgVSU4XjBhbKMUY3hsvj3bvuXvVdf5Bqva5nr1tc=";
+    hash = "sha256-96j3Sw+Ts+CZzjPpUlt8cRYO5z0iASo+W/x1nrrAyQE=";
   };
 
+  patches = [ ./pkg-config.patch ];
+
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "AU_BUILD_STATIC_LIBS" stdenv.hostPlatform.isStatic)
+    (lib.cmakeBool "AU_BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ];
+
   meta = with lib; {
     description = "Interface to all AMD AOCL libraries to access CPU features";
     homepage = "https://github.com/amd/aocl-utils";
diff --git a/pkgs/by-name/ao/aocl-utils/pkg-config.patch b/pkgs/by-name/ao/aocl-utils/pkg-config.patch
new file mode 100644
index 000000000000..ba0cd1848c15
--- /dev/null
+++ b/pkgs/by-name/ao/aocl-utils/pkg-config.patch
@@ -0,0 +1,14 @@
+diff --git a/CMake/aocl-utils.pc.in b/CMake/aocl-utils.pc.in
+index 18ce5eb..bcdc39b 100644
+--- a/CMake/aocl-utils.pc.in
++++ b/CMake/aocl-utils.pc.in
+@@ -1,7 +1,7 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+-libdir=${prefix}/@AU_INSTALL_LIB_DIR@
+-includedir=${prefix}/@AU_INSTALL_INCLUDE_DIR@
++libdir=@AU_INSTALL_LIB_DIR@
++includedir=@AU_INSTALL_INCLUDE_DIR@
+ 
+ Name: @PROJECT_FULL_NAME@
+ Description: @AU_DESCRIPTION@
