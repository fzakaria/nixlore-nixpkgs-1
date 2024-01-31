From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cpython: build with our own libmpdecimal
Date: Wed, 31 Jan 2024 03:18:41 +0000
Message-ID: <285158.patch.9b516e4288f0@nixpkgs.nixlore.dev>
In-Reply-To: <285158@nixpkgs.nixlore.dev>
References: <285158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285158/commits/9b516e4288f09374e1426e4ec0a606169db1d52b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index ed507e3baf9c..aa7f25ead9cd 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -16,6 +16,7 @@
 , expat
 , libffi
 , libxcrypt
+, mpdecimal
 , ncurses
 , openssl
 , sqlite
@@ -165,6 +166,7 @@ let
     expat
     libffi
     libxcrypt
+    mpdecimal
     ncurses
     openssl
     sqlite
@@ -384,6 +386,7 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--without-ensurepip"
     "--with-system-expat"
+    "--with-system-libmpdec"
   ] ++ optionals (openssl != null) [
     "--with-openssl=${openssl.dev}"
   ] ++ optionals tzdataSupport [
