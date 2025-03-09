From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] system76-power: refactor
Date: Sun, 09 Mar 2025 18:11:30 +0000
Message-ID: <388493.patch.2ec47a9fed32@nixpkgs.nixlore.dev>
In-Reply-To: <388493@nixpkgs.nixlore.dev>
References: <388493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388493/commits/2ec47a9fed324a9bf94f376690bbf15408565349
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/system76-power/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/system76-power/package.nix b/pkgs/by-name/sy/system76-power/package.nix
index b82c94f50e2c..0ac266c014fd 100644
--- a/pkgs/by-name/sy/system76-power/package.nix
+++ b/pkgs/by-name/sy/system76-power/package.nix
@@ -7,14 +7,14 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "system76-power";
   version = "1.2.3";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "system76-power";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-fyatAoWw/4ORojayA90er+H5weRykg+2ZzTsGThpW5g=";
   };
 
@@ -48,4 +48,4 @@ rustPlatform.buildRustPackage rec {
       ahoneybun
     ];
   };
-}
+})
