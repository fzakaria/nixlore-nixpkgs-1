From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] kicad.libraries.packages3d: switch to gzip for reproducibility
Date: Wed, 21 Feb 2024 02:12:41 +0000
Message-ID: <290338.patch.a31506a6fc83@nixpkgs.nixlore.dev>
In-Reply-To: <290338@nixpkgs.nixlore.dev>
References: <290338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290338/commits/a31506a6fc8301c3b45c97ce197abcde14b6b931
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/kicad/libraries.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/libraries.nix b/pkgs/applications/science/electronics/kicad/libraries.nix
index c29b72440abc..97b61198bb08 100644
--- a/pkgs/applications/science/electronics/kicad/libraries.nix
+++ b/pkgs/applications/science/electronics/kicad/libraries.nix
@@ -4,7 +4,7 @@
 , libSrc
 , stepreduce
 , parallel
-, zip
+, gzip
 }:
 let
   mkLib = name:
@@ -18,20 +18,20 @@ let
         ++ lib.optionals (name == "packages3d") [
           stepreduce
           parallel
-          zip
+          gzip
         ];
 
-      # stepreduce and zip the .step files (required to make packages3d fit on hydra)
+      # stepreduce and gzip the .step files (required to make packages3d fit on hydra)
       # exclude the 1 step file that is directly referenced by a footprint (on 2024-02-14)
       # can't compress the .wrl files because the footprints references include the extension
       # .stpZ only works because KiCad implicitly looks for a step file when doing a step export
       # and apparently can handle the .stpZ extension and compression in that export
 
-      # and stepreduce that one step file (can't zip this as the footprint doesn't refer to .stpZ)
+      # and stepreduce that one step file (can't gzip this as the footprint doesn't refer to .stpZ)
 
       postInstall = lib.optional (name == "packages3d") ''
         find $out -type f -name '*.step' -not -name 'EasterEgg_EWG1308-2013_ClassA.step' \
-        | parallel 'stepreduce {} {} && zip -9 {.}.stpZ {} && rm {}'
+        | parallel 'stepreduce {} {} && gzip -c9 {} > {.}.stpZ && rm {}'
 
         find $out -type f -name 'EasterEgg_EWG1308-2013_ClassA.step' -exec stepreduce {} {} \;
       '';
