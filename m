From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] kicad.libraries.packages3d: handle the 1 .step
Date: Wed, 21 Feb 2024 02:12:40 +0000
Message-ID: <290338.patch.59cb7c416857@nixpkgs.nixlore.dev>
In-Reply-To: <290338@nixpkgs.nixlore.dev>
References: <290338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290338/commits/59cb7c416857e42afa165758c43556cacc0f17b9
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/kicad/libraries.nix         | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/kicad/libraries.nix b/pkgs/applications/science/electronics/kicad/libraries.nix
index 327f77d1c42f..c29b72440abc 100644
--- a/pkgs/applications/science/electronics/kicad/libraries.nix
+++ b/pkgs/applications/science/electronics/kicad/libraries.nix
@@ -21,8 +21,19 @@ let
           zip
         ];
 
+      # stepreduce and zip the .step files (required to make packages3d fit on hydra)
+      # exclude the 1 step file that is directly referenced by a footprint (on 2024-02-14)
+      # can't compress the .wrl files because the footprints references include the extension
+      # .stpZ only works because KiCad implicitly looks for a step file when doing a step export
+      # and apparently can handle the .stpZ extension and compression in that export
+
+      # and stepreduce that one step file (can't zip this as the footprint doesn't refer to .stpZ)
+
       postInstall = lib.optional (name == "packages3d") ''
-        find $out -type f -name '*.step' | parallel 'stepreduce {} {} && zip -9 {.}.stpZ {} && rm {}'
+        find $out -type f -name '*.step' -not -name 'EasterEgg_EWG1308-2013_ClassA.step' \
+        | parallel 'stepreduce {} {} && zip -9 {.}.stpZ {} && rm {}'
+
+        find $out -type f -name 'EasterEgg_EWG1308-2013_ClassA.step' -exec stepreduce {} {} \;
       '';
 
       meta = rec {
