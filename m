From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] argtable: migrate to by-name
Date: Sat, 21 Oct 2023 03:25:40 +0000
Message-ID: <262446.patch.5807d7f79e6c@nixpkgs.nixlore.dev>
In-Reply-To: <262446@nixpkgs.nixlore.dev>
References: <262446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262446/commits/5807d7f79e6c3fd6c4daf26532c53afb8015e250
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argtable/package.nix          | 48 +++++++++++++++++++
 .../libraries/argtable/default.nix            | 48 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 48 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/ar/argtable/package.nix
 delete mode 100644 pkgs/development/libraries/argtable/default.nix

diff --git a/pkgs/by-name/ar/argtable/package.nix b/pkgs/by-name/ar/argtable/package.nix
new file mode 100644
index 000000000000..9752b9600397
--- /dev/null
+++ b/pkgs/by-name/ar/argtable/package.nix
@@ -0,0 +1,48 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "argtable";
+  version = "3.2.1";
+  srcVersion = "v${version}.52f24e5";
+
+  src = fetchFromGitHub {
+    owner = "argtable";
+    repo = "argtable3";
+    rev = srcVersion;
+    hash = "sha256-HFsk91uJXQ0wpvAQxP4/yZwRQx9kLH7KgB3Y/+zcZC0=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+  ];
+
+  postPatch = ''
+    patchShebangs tools/build
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/argtable/argtable3";
+    description = "A single-file, ANSI C command-line parsing library";
+    longDescription = ''
+      Argtable is an open source ANSI C library that parses GNU-style
+      command-line options. It simplifies command-line parsing by defining a
+      declarative-style API that you can use to specify what your command-line
+      syntax looks like. Argtable will automatically generate consistent error
+      handling logic and textual descriptions of the command line syntax, which
+      are essential but tedious to implement for a robust CLI program.
+    '';
+    license = with licenses; bsd3;
+    maintainers = with maintainers; [ AndersonTorres artuuge ];
+    platforms = with platforms; all;
+  };
+}
+# TODO: a NixOS test suite
+# TODO: multiple outputs
+# TODO: documentation
+# TODO: build both shared and static libs
diff --git a/pkgs/development/libraries/argtable/default.nix b/pkgs/development/libraries/argtable/default.nix
deleted file mode 100644
index 9752b9600397..000000000000
--- a/pkgs/development/libraries/argtable/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-}:
-
-stdenv.mkDerivation rec {
-  pname = "argtable";
-  version = "3.2.1";
-  srcVersion = "v${version}.52f24e5";
-
-  src = fetchFromGitHub {
-    owner = "argtable";
-    repo = "argtable3";
-    rev = srcVersion;
-    hash = "sha256-HFsk91uJXQ0wpvAQxP4/yZwRQx9kLH7KgB3Y/+zcZC0=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
-  ];
-
-  postPatch = ''
-    patchShebangs tools/build
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/argtable/argtable3";
-    description = "A single-file, ANSI C command-line parsing library";
-    longDescription = ''
-      Argtable is an open source ANSI C library that parses GNU-style
-      command-line options. It simplifies command-line parsing by defining a
-      declarative-style API that you can use to specify what your command-line
-      syntax looks like. Argtable will automatically generate consistent error
-      handling logic and textual descriptions of the command line syntax, which
-      are essential but tedious to implement for a robust CLI program.
-    '';
-    license = with licenses; bsd3;
-    maintainers = with maintainers; [ AndersonTorres artuuge ];
-    platforms = with platforms; all;
-  };
-}
-# TODO: a NixOS test suite
-# TODO: multiple outputs
-# TODO: documentation
-# TODO: build both shared and static libs
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cddd16b593c7..9d0f40421050 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3267,8 +3267,6 @@ with pkgs;
 
   apitrace = libsForQt5.callPackage ../applications/graphics/apitrace { };
 
-  argtable = callPackage ../development/libraries/argtable { };
-
   arguments = callPackage ../development/libraries/arguments { };
 
   argus = callPackage ../tools/networking/argus { };
