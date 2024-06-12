From: "Zitrone" <nix@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/40] automaticcomponenttoolkit: lowercase pname
Date: Wed, 12 Jun 2024 04:43:13 +0000
Message-ID: <319219.patch.c88a35d32d5b@nixpkgs.nixlore.dev>
In-Reply-To: <319219@nixpkgs.nixlore.dev>
References: <319219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319219/commits/c88a35d32d5b0d3b05889bf4dafdb5248393a80c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/automaticcomponenttoolkit/default.nix   | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/misc/automaticcomponenttoolkit/default.nix b/pkgs/development/tools/misc/automaticcomponenttoolkit/default.nix
index 59a9914891d7..2d3627e1f97c 100644
--- a/pkgs/development/tools/misc/automaticcomponenttoolkit/default.nix
+++ b/pkgs/development/tools/misc/automaticcomponenttoolkit/default.nix
@@ -1,13 +1,13 @@
 { stdenv, lib, fetchFromGitHub, go }:
 
-stdenv.mkDerivation rec {
-  pname = "AutomaticComponentToolkit";
+stdenv.mkDerivation (finalAttrs: {
+  pname = "automaticcomponenttoolkit";
   version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "Autodesk";
-    repo = pname;
-    rev = "v${version}";
+    repo = "AutomaticComponentToolkit";
+    rev = "v${finalAttrs.version}";
     sha256 = "1r0sbw82cf9dbcj3vgnbd4sc1lklzvijic2z5wgkvs21azcm0yzh";
   };
 
@@ -31,4 +31,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ gebner ];
     platforms = platforms.all;
   };
-}
+})
