From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] editline: use finalAttrs
Date: Thu, 20 Mar 2025 01:14:35 +0000
Message-ID: <391425.patch.a12343d42659@nixpkgs.nixlore.dev>
In-Reply-To: <391425@nixpkgs.nixlore.dev>
References: <391425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391425/commits/a12343d42659a62688e673b115b6ccfa84cbaa35
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/editline/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/editline/package.nix b/pkgs/by-name/ed/editline/package.nix
index c8f7558f62f7..248e416bf9d8 100644
--- a/pkgs/by-name/ed/editline/package.nix
+++ b/pkgs/by-name/ed/editline/package.nix
@@ -7,13 +7,13 @@
   fetchpatch,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "editline";
   version = "1.17.1";
   src = fetchFromGitHub {
     owner = "troglobit";
     repo = "editline";
-    rev = version;
+    rev = finalAttrs.version;
     sha256 = "sha256-0FeDUVCUahbweH24nfaZwa7j7lSfZh1TnQK7KYqO+3g=";
   };
 
@@ -53,4 +53,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ oxalica ];
     platforms = platforms.all;
   };
-}
+})
