From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rspamd: 3.8.4 -> 3.9.0
Date: Sat, 13 Jul 2024 13:50:50 +0000
Message-ID: <326829.patch.eda516d4ed24@nixpkgs.nixlore.dev>
In-Reply-To: <326829@nixpkgs.nixlore.dev>
References: <326829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326829/commits/eda516d4ed24c7800fadc72b8f125962a650027a
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/rspamd/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/mail/rspamd/default.nix b/pkgs/servers/mail/rspamd/default.nix
index ecd037fd4967..41074da03471 100644
--- a/pkgs/servers/mail/rspamd/default.nix
+++ b/pkgs/servers/mail/rspamd/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   doctest,
-  fmt,
+  fmt_11,
   perl,
   glib,
   luajit,
@@ -22,6 +22,7 @@
   libsodium,
   xxHash,
   zstd,
+  libarchive,
   withBlas ? true,
   withHyperscan ? stdenv.isx86_64,
   withLuaJIT ? stdenv.isx86_64,
@@ -32,13 +33,13 @@ assert withHyperscan -> stdenv.isx86_64;
 
 stdenv.mkDerivation rec {
   pname = "rspamd";
-  version = "3.8.4";
+  version = "3.9.0";
 
   src = fetchFromGitHub {
     owner = "rspamd";
     repo = "rspamd";
     rev = version;
-    hash = "sha256-3skF+aQv8Y3ATujV+WH4DxwyQ2hXR6CDZz77CkaRso0=";
+    hash = "sha256-PCogHnes3/8qqdcqsiUzuVVEUf8+ze3xiYUmfe6L3IU=";
   };
 
   hardeningEnable = [ "pie" ];
@@ -51,7 +52,7 @@ stdenv.mkDerivation rec {
   buildInputs =
     [
       doctest
-      fmt
+      fmt_11
       glib
       openssl
       pcre
@@ -62,6 +63,7 @@ stdenv.mkDerivation rec {
       libsodium
       xxHash
       zstd
+      libarchive
     ]
     ++ lib.optional withHyperscan hyperscan
     ++ lib.optionals withBlas [
