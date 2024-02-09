From: "Jeremy Baxter" <jtbx@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tilix: modernize
Date: Fri, 09 Feb 2024 21:41:28 +0000
Message-ID: <287587.patch.e03b63cdaf4f@nixpkgs.nixlore.dev>
In-Reply-To: <287587@nixpkgs.nixlore.dev>
References: <287587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287587/commits/e03b63cdaf4fc6655089116582bebfb8369ff581
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 o  use the finalAttrs pattern over the rec expression
 o  use hash over sha256 in the call to fetchFromGitHub
 o  put the stdenv function argument on its own line
---
 pkgs/by-name/ti/tilix/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ti/tilix/package.nix b/pkgs/by-name/ti/tilix/package.nix
index df050dfdaddf..fba1e51a1a33 100644
--- a/pkgs/by-name/ti/tilix/package.nix
+++ b/pkgs/by-name/ti/tilix/package.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv
+{ lib
+, stdenv
 , fetchFromGitHub
 , meson
 , ninja
@@ -19,15 +20,15 @@
 , fetchpatch
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tilix";
   version = "1.9.5";
 
   src = fetchFromGitHub {
     owner = "gnunn1";
     repo = "tilix";
-    rev = version;
-    sha256 = "sha256-sPVL5oYDOmloRVm/nONKkC20vZc907c7ixBF6E2PQ8Y=";
+    rev = finalAttrs.version;
+    hash = "sha256-sPVL5oYDOmloRVm/nONKkC20vZc907c7ixBF6E2PQ8Y=";
   };
 
   # Default upstream else LDC fails to link
@@ -85,4 +86,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     mainProgram = "tilix";
   };
-}
+})
