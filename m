From: "melvyn" <melvyn2@dnsense.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] seafile-server: 11.0.12 -> 12.0.11
Date: Tue, 31 Dec 2024 01:55:29 +0000
Message-ID: <369550.patch.dc03a3cffb38@nixpkgs.nixlore.dev>
In-Reply-To: <369550@nixpkgs.nixlore.dev>
References: <369550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369550/commits/dc03a3cffb38d3246b23540bc68d39e5acd7d17c
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seafile-server/package.nix | 50 +++++++++-------------
 1 file changed, 21 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/se/seafile-server/package.nix b/pkgs/by-name/se/seafile-server/package.nix
index c30fa38965a5..6a582f3e682d 100644
--- a/pkgs/by-name/se/seafile-server/package.nix
+++ b/pkgs/by-name/se/seafile-server/package.nix
@@ -2,24 +2,23 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
+  cmake,
+  autoreconfHook,
   pkg-config,
   python3,
-  autoreconfHook,
-  libuuid,
-  libmysqlclient,
-  sqlite,
+  fuse,
   glib,
+  libarchive,
+  libargon2,
   libevent,
+  libjwt,
+  libmysqlclient,
   libsearpc,
+  libuuid,
   openssl,
-  fuse,
-  libarchive,
-  libjwt,
-  curl,
-  which,
+  sqlite,
   vala,
-  cmake,
+  which,
   oniguruma,
   nixosTests,
 }:
@@ -39,13 +38,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "seafile-server";
-  version = "11.0.12";
+  version = "12.0.11";
 
   src = fetchFromGitHub {
     owner = "haiwen";
     repo = "seafile-server";
-    rev = "5e6c0974e6abe5d92b8ba1db41c6ddbc1029f2d5"; # using a fixed revision because upstream may re-tag releases :/
-    hash = "sha256-BVa4QZiHPkqRB5FvDlCSbEVxdnyxVy2KuCDb2orRMuI=";
+    rev = "fde8864542082f00957a2bb82cbe184a49c39161"; # using a fixed revision because upstream may re-tag releases :/
+    hash = "sha256-FJBlNu6vZswN7Rk+14rZuoU+EmeWLwbgj3vrpjBtrBk=";
   };
 
   nativeBuildInputs = [
@@ -58,26 +57,19 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    libuuid
-    libmysqlclient
-    sqlite
-    glib
-    libsearpc
-    libevent
-    python3
     fuse
+    glib
     libarchive
     libjwt
+    libargon2
+    libevent
     libevhtp
+    libjwt
+    libmysqlclient
+    libsearpc
+    libuuid
     oniguruma
-  ];
-
-  patches = [
-    # https://github.com/haiwen/seafile-server/pull/658
-    (fetchpatch {
-      url = "https://github.com/haiwen/seafile-server/commit/8029a11a731bfe142af43f230f47b93811ebaaaa.patch";
-      hash = "sha256-AWNDXIyrKXgqgq3p0m8+s3YH8dKxWnf7uEMYzSsjmX4=";
-    })
+    sqlite
   ];
 
   postInstall = ''
