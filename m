From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pkgsMusl.php: disable gettext and opcache extensions for musl
Date: Mon, 22 Jan 2024 14:57:50 +0000
Message-ID: <282919.patch.49e6b6d61642@nixpkgs.nixlore.dev>
In-Reply-To: <282919@nixpkgs.nixlore.dev>
References: <282919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282919/commits/49e6b6d616427536649978d3436f3be811c9b7be
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/8.1.nix | 12 ++++++++----
 pkgs/development/interpreters/php/8.2.nix | 12 ++++++++----
 pkgs/development/interpreters/php/8.3.nix | 12 ++++++++----
 3 files changed, 24 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/interpreters/php/8.1.nix b/pkgs/development/interpreters/php/8.1.nix
index 3082f8b85b62..a11a78e4bd16 100644
--- a/pkgs/development/interpreters/php/8.1.nix
+++ b/pkgs/development/interpreters/php/8.1.nix
@@ -1,4 +1,4 @@
-{ callPackage, ... }@_args:
+{ callPackage, lib, stdenv, ... }@_args:
 
 let
   base = callPackage ./generic.nix (_args // {
@@ -17,7 +17,6 @@ base.withExtensions ({ all, ... }: with all; ([
   filter
   ftp
   gd
-  gettext
   gmp
   iconv
   imap
@@ -26,7 +25,6 @@ base.withExtensions ({ all, ... }: with all; ([
   mbstring
   mysqli
   mysqlnd
-  opcache
   openssl
   pcntl
   pdo
@@ -49,4 +47,10 @@ base.withExtensions ({ all, ... }: with all; ([
   xmlwriter
   zip
   zlib
-]))
+] ++
+  # Broken for Musl: https://github.com/NixOS/nixpkgs/issues/281584
+  lib.optionals stdenv.hostPlatform.isMusl [
+    gettext
+    opcache
+  ]
+))
diff --git a/pkgs/development/interpreters/php/8.2.nix b/pkgs/development/interpreters/php/8.2.nix
index 2d2a705c30e5..73b0921f1c80 100644
--- a/pkgs/development/interpreters/php/8.2.nix
+++ b/pkgs/development/interpreters/php/8.2.nix
@@ -1,4 +1,4 @@
-{ callPackage, ... }@_args:
+{ callPackage, lib, stdenv, ... }@_args:
 
 let
   base = callPackage ./generic.nix (_args // {
@@ -17,7 +17,6 @@ base.withExtensions ({ all, ... }: with all; ([
   filter
   ftp
   gd
-  gettext
   gmp
   iconv
   imap
@@ -26,7 +25,6 @@ base.withExtensions ({ all, ... }: with all; ([
   mbstring
   mysqli
   mysqlnd
-  opcache
   openssl
   pcntl
   pdo
@@ -49,4 +47,10 @@ base.withExtensions ({ all, ... }: with all; ([
   xmlwriter
   zip
   zlib
-]))
+] ++
+  # Broken for Musl: https://github.com/NixOS/nixpkgs/issues/281584
+  lib.optionals stdenv.hostPlatform.isMusl [
+    gettext
+    opcache
+  ]
+))
diff --git a/pkgs/development/interpreters/php/8.3.nix b/pkgs/development/interpreters/php/8.3.nix
index 877bde775262..86a3d05d56c8 100644
--- a/pkgs/development/interpreters/php/8.3.nix
+++ b/pkgs/development/interpreters/php/8.3.nix
@@ -1,4 +1,4 @@
-{ callPackage, ... }@_args:
+{ callPackage, lib, stdenv, ... }@_args:
 
 let
   base = callPackage ./generic.nix (_args // {
@@ -17,7 +17,6 @@ base.withExtensions ({ all, ... }: with all; ([
   filter
   ftp
   gd
-  gettext
   gmp
   iconv
   imap
@@ -26,7 +25,6 @@ base.withExtensions ({ all, ... }: with all; ([
   mbstring
   mysqli
   mysqlnd
-  opcache
   openssl
   pcntl
   pdo
@@ -49,4 +47,10 @@ base.withExtensions ({ all, ... }: with all; ([
   xmlwriter
   zip
   zlib
-]))
+] ++
+  # Broken for Musl: https://github.com/NixOS/nixpkgs/issues/281584
+  lib.optionals stdenv.hostPlatform.isMusl [
+    gettext
+    opcache
+  ]
+))
