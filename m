From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ekho: use finalAttrs
Date: Sun, 08 Sep 2024 07:41:57 +0000
Message-ID: <340454.patch.6abda61b0676@nixpkgs.nixlore.dev>
In-Reply-To: <340454@nixpkgs.nixlore.dev>
References: <340454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340454/commits/6abda61b067607e3eaebe0fbb5ed13e9e078af2f
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ek/ekho/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ek/ekho/package.nix b/pkgs/by-name/ek/ekho/package.nix
index 0f691f457d46..043908298266 100644
--- a/pkgs/by-name/ek/ekho/package.nix
+++ b/pkgs/by-name/ek/ekho/package.nix
@@ -13,14 +13,14 @@
 , darwin
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ekho";
   version = "9.0";
 
   src = fetchFromGitHub {
     owner = "hgneng";
     repo = "ekho";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-VYN9tR3BJXd3UA0V5vqQJNItJe1e1knZ+S7tLeaeYYk=";
   };
 
@@ -51,5 +51,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ aaronjheng ];
+    mainProgram = "ekho";
   };
-}
+})
