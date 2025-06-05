From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] bcunit: linphone-4.4.1 -> 5.3.79
Date: Thu, 05 Jun 2025 22:40:04 +0000
Message-ID: <414360.patch.0e3a518140c2@nixpkgs.nixlore.dev>
In-Reply-To: <414360@nixpkgs.nixlore.dev>
References: <414360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414360/commits/0e3a518140c2df8167b291720a100935c522848f
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/bc/bcunit/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bc/bcunit/package.nix b/pkgs/by-name/bc/bcunit/package.nix
index 67eda14c47c9..ea3958b83a50 100644
--- a/pkgs/by-name/bc/bcunit/package.nix
+++ b/pkgs/by-name/bc/bcunit/package.nix
@@ -5,9 +5,9 @@
   stdenv,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "bcunit";
-  version = "linphone-4.4.1";
+  version = "5.3.79";
 
   nativeBuildInputs = [ cmake ];
   src = fetchFromGitLab {
@@ -15,8 +15,8 @@ stdenv.mkDerivation {
     owner = "public";
     group = "BC";
     repo = "bcunit";
-    rev = "c5eebcc7f794e9567d3c72d15d3f28bffe6bfd0f";
-    sha256 = "sha256-8DSfqHerx/V00SJjTSQaG9Rjqx330iG6sGivBDUvQfA=";
+    rev = finalAttrs.version;
+    sha256 = "sha256-awfkUvhJAfX5Ls93V5ttU/2AyEp3Ze3KBWc4Kldi82Y=";
   };
 
   meta = with lib; {
@@ -29,4 +29,4 @@ stdenv.mkDerivation {
     ];
     platforms = platforms.all;
   };
-}
+})
