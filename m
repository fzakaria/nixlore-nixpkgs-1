From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] httplib: migrate to by-name
Date: Mon, 23 Sep 2024 13:42:53 +0000
Message-ID: <343963.patch.e8f6b8225ab3@nixpkgs.nixlore.dev>
In-Reply-To: <343963@nixpkgs.nixlore.dev>
References: <343963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343963/commits/e8f6b8225ab3308a0584471125abb9857af3e95a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httplib/package.nix           | 30 +++++++++++++++++++
 .../development/libraries/httplib/default.nix | 30 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 30 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/ht/httplib/package.nix
 delete mode 100644 pkgs/development/libraries/httplib/default.nix

diff --git a/pkgs/by-name/ht/httplib/package.nix b/pkgs/by-name/ht/httplib/package.nix
new file mode 100644
index 000000000000..eb733b4df17b
--- /dev/null
+++ b/pkgs/by-name/ht/httplib/package.nix
@@ -0,0 +1,30 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, openssl
+}:
+
+stdenv.mkDerivation rec {
+  pname = "httplib";
+  version = "0.17.3";
+
+  src = fetchFromGitHub {
+    owner = "yhirose";
+    repo = "cpp-httplib";
+    rev = "v${version}";
+    hash = "sha256-yvaPIbRqJGkiob3Nrv3H1ieFAC5b+h1tTncJWTy4dmk=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ openssl ];
+
+  meta = with lib; {
+    description = "C++ header-only HTTP/HTTPS server and client library";
+    homepage = "https://github.com/yhirose/cpp-httplib";
+    changelog = "https://github.com/yhirose/cpp-httplib/releases/tag/v${version}";
+    maintainers = with maintainers; [ aidalgol ];
+    license = licenses.mit;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/httplib/default.nix b/pkgs/development/libraries/httplib/default.nix
deleted file mode 100644
index eb733b4df17b..000000000000
--- a/pkgs/development/libraries/httplib/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, openssl
-}:
-
-stdenv.mkDerivation rec {
-  pname = "httplib";
-  version = "0.17.3";
-
-  src = fetchFromGitHub {
-    owner = "yhirose";
-    repo = "cpp-httplib";
-    rev = "v${version}";
-    hash = "sha256-yvaPIbRqJGkiob3Nrv3H1ieFAC5b+h1tTncJWTy4dmk=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ openssl ];
-
-  meta = with lib; {
-    description = "C++ header-only HTTP/HTTPS server and client library";
-    homepage = "https://github.com/yhirose/cpp-httplib";
-    changelog = "https://github.com/yhirose/cpp-httplib/releases/tag/v${version}";
-    maintainers = with maintainers; [ aidalgol ];
-    license = licenses.mit;
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eef9ab339bd0..08760e86bb25 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19806,8 +19806,6 @@ with pkgs;
 
   hnswlib = callPackage ../development/libraries/hnswlib { };
 
-  httplib = callPackage ../development/libraries/httplib { };
-
   icon-lang = callPackage ../development/interpreters/icon-lang { };
 
   libgit2 = callPackage ../development/libraries/libgit2 {
