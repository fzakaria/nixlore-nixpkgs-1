From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nzportable-quakec: 0-unstable-2024-10-12-12-03-59 -> 0-unstable-2024-11-30-14-44-25
Date: Tue, 19 Nov 2024 08:50:07 +0000
Message-ID: <357199.patch.d48c59b759c9@nixpkgs.nixlore.dev>
In-Reply-To: <357199@nixpkgs.nixlore.dev>
References: <357199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357199/commits/d48c59b759c9285ff8860ce5498ee05cf3eca934
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the current latest commit doesn't compile (see https://github.com/nzp-team/quakec/issues/93)
---
 pkgs/by-name/nz/nzportable-quakec/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nz/nzportable-quakec/package.nix b/pkgs/by-name/nz/nzportable-quakec/package.nix
index 863d76492579..8f730fbd394d 100644
--- a/pkgs/by-name/nz/nzportable-quakec/package.nix
+++ b/pkgs/by-name/nz/nzportable-quakec/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "nzp-quakec";
-  version = "0-unstable-2024-10-12-12-03-59";
+  version = "0-unstable-2024-11-30-14-44-25";
 
   src = fetchFromGitHub {
     owner = "nzp-team";
     repo = "quakec";
-    rev = "01e95c4dab91ce0e8b7387d2726d9ee307792ae7";
-    hash = "sha256-h4llx3tzeoI1aHLokM7NqkZJWuo6rcrmWfb0pDQL+zM=";
+    rev = "81f7179ebff93304ad762dfe73c12129d8975f96";
+    hash = "sha256-MOHmanCSvd9nvoHQcFDhrfE9ssbdxUXok3WQ0h90ev8=";
   };
 
   outputs = [
@@ -39,6 +39,7 @@ stdenvNoCC.mkDerivation {
 
     fteqcc -srcfile progs/csqc.src
     fteqcc -O3 -DFTE -srcfile progs/ssqc.src
+    fteqcc -O3 -DFTE -srcfile progs/menu.src
     fteqcc -O3 -srcfile progs/ssqc.src
 
     runHook postBuild
