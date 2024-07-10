From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libarchive: Fix pkg-config file
Date: Wed, 10 Jul 2024 17:59:59 +0000
Message-ID: <326156.patch.b16ed17b6efa@nixpkgs.nixlore.dev>
In-Reply-To: <326156@nixpkgs.nixlore.dev>
References: <326156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326156/commits/b16ed17b6efaef86827e0cacb44aef0c1efa9fc7
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/libarchive/libarchive/issues/1446 for the problem
being fixed

Co-authored-by: tobim <tobim+github@fastmail.fm>
---
 pkgs/development/libraries/libarchive/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/libarchive/default.nix b/pkgs/development/libraries/libarchive/default.nix
index 5e37255d235b..c832ebf981a0 100644
--- a/pkgs/development/libraries/libarchive/default.nix
+++ b/pkgs/development/libraries/libarchive/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , acl
 , attr
 , autoreconfHook
@@ -39,6 +40,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [ "out" "lib" "dev" ];
 
+  patches = [
+    # https://github.com/libarchive/libarchive/pull/2268
+    (fetchpatch {
+      name = "libarchive-fix-pkg-config.patch";
+      url = "https://github.com/libarchive/libarchive/commit/f83fbe078b087e6d29c448227a6becba666685ba.patch";
+      hash = "sha256-C374cKQTn+tjgaLSWkFi8jjm3MNWGT9t89D6g52z2n4=";
+    })
+  ];
+
   postPatch = let
     skipTestPaths = [
       # test won't work in nix sandbox
