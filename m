From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kore: 4.2.3 -> 4.3.0 (#583081)
Date: Sat, 12 Dec 2026 18:49:52 +0000
Message-ID: <601468.patch.01644f163b75@nixpkgs.nixlore.dev>
In-Reply-To: <601468@nixpkgs.nixlore.dev>
References: <601468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601468/commits/01644f163b7509e6b125031ee7a168e5ccccd6de
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit ad5bc4bf76bd1965d9682f97b25897d8201b0513)
---
 pkgs/by-name/ko/kore/package.nix | 22 +++-------------------
 1 file changed, 3 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ko/kore/package.nix b/pkgs/by-name/ko/kore/package.nix
index b04a8ffa16cf..667a7dd73922 100644
--- a/pkgs/by-name/ko/kore/package.nix
+++ b/pkgs/by-name/ko/kore/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   openssl,
   curl,
   libpq,
@@ -11,26 +10,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kore";
-  version = "4.2.3";
+  version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "jorisvink";
     repo = "kore";
-    rev = finalAttrs.version;
-    sha256 = "sha256-p0M2P02xwww5EnT28VnEtj5b+/jkPW3YkJMuK79vp4k=";
+    tag = finalAttrs.version;
+    hash = "sha256-w72p9fvHqAsNTcFyg3B/QynxZsMXTU4D74+Z6jc3gGw=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/jorisvink/kore/commit/978cb0ab79c9c939c35996f34f7d835f9c671831.patch";
-      hash = "sha256-uHTWiliM4m2i9/6GQQfnAo31XBXd/2+fzysPeNo2dQ0=";
-    })
-    (fetchpatch {
-      url = "https://github.com/jorisvink/kore/commit/6122affe22bf676eed0f544e421c53699aa7a2e2.patch";
-      hash = "sha256-xaiUOjBJPEgEwwuseXe6VbOTkOCKdQ5tuwDdL7DojHM=";
-    })
-  ];
-
   buildInputs = [
     openssl
     curl
@@ -52,10 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     "DEBUG=1"
   ];
 
-  preBuild = ''
-    make platform.h
-  '';
-
   env.NIX_CFLAGS_COMPILE = toString (
     [
       "-Wno-error=deprecated-declarations"
