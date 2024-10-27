From: "ssoss" <skyler.soss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recutils: additional feature flags
Date: Sun, 27 Oct 2024 23:07:42 +0000
Message-ID: <351773.patch.77e48f97fb95@nixpkgs.nixlore.dev>
In-Reply-To: <351773@nixpkgs.nixlore.dev>
References: <351773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351773/commits/77e48f97fb95554c12dd059f2960a4e25aac8a18
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds feature flags to the Nix derivation that enable support for
encrypted record fields and the uuid record type within the recutils
executables, and builds Bash builtins for working with recfiles.
---
 pkgs/by-name/re/recutils/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/re/recutils/package.nix b/pkgs/by-name/re/recutils/package.nix
index e96375f6a0a4..61f6f60def04 100644
--- a/pkgs/by-name/re/recutils/package.nix
+++ b/pkgs/by-name/re/recutils/package.nix
@@ -4,6 +4,16 @@
 , bc
 , check
 , curl
+
+, withEncryption ? true
+, libgcrypt
+, libgpg-error
+
+, withUuid ? true
+, libuuid
+
+, withBashBuiltins ? true
+, bash
 }:
 
 stdenv.mkDerivation rec {
@@ -17,8 +27,20 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = lib.optional stdenv.cc.isClang "format";
 
+  configureFlags =
+    lib.optionals withBashBuiltins [
+      "--with-bash-headers=${bash.dev}/include/bash"
+    ];
+
   buildInputs = [
     curl
+  ] ++ lib.optionals withEncryption [
+    libgpg-error.dev
+    libgcrypt.dev
+  ] ++ lib.optionals withUuid [
+    libuuid
+  ] ++ lib.optionals withBashBuiltins [
+    bash.dev
   ];
 
   nativeCheckInputs = [
