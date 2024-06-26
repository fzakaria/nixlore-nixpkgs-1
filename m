From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] remove wikipedia reference for lucida License & misc fixes
Date: Wed, 26 Jun 2024 00:28:18 +0000
Message-ID: <322521.patch.544871ea734c@nixpkgs.nixlore.dev>
In-Reply-To: <322521@nixpkgs.nixlore.dev>
References: <322521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322521/commits/544871ea734c76d60aef27f16f914b0cdfdcff1b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                    |  1 -
 pkgs/servers/x11/xorg/overrides.nix | 12 +++++-------
 2 files changed, 5 insertions(+), 8 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index f3565ce12077..004054c371de 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -879,7 +879,6 @@ in mkLicense lset) ({
     # - SPDX Lists the license (meaning it is free according to their inclusion policy)
     # - Fedora and other Linux Distributions allow this License:
     # - https://docs.fedoraproject.org/en-US/legal/allowed-licenses/#_allowed_font_licenses (accessed 2024-06-27)
-    # - Wikipedia says the license is "commercial": https://en.wikipedia.org/w/index.php?title=Lucida&oldid=1182121399
     free = true;
   };
 
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index d4c127060e71..7d1c0b3c001f 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -205,14 +205,14 @@ final: prev: {
 
   fontbhlucidatypewriter75dpi = prev.fontbhlucidatypewriter75dpi.overrideAttrs (attrs: {
     meta = attrs.meta // {
-      # only include a copyright
+      # only includes a copyright
       license = lib.licenses.unfree;
     };
   });
 
   fontbhlucidatypewriter100dpi = prev.fontbhlucidatypewriter100dpi.overrideAttrs (attrs: {
     meta = attrs.meta // {
-      # only include a copyright
+      # only includes a copyright
       license = lib.licenses.unfree;
     };
   });
@@ -364,9 +364,9 @@ final: prev: {
 
   fontmiscmeltho = prev.fontmiscmeltho.overrideAttrs (attrs: {
     meta = attrs.meta // {
-      # modified version of the Lucida Bigelow & Holmes Font License
-      # still unfree tho  :(
-      license = lib.licenses.unfree;
+      # modified version of the Luxi Bigelow & Holmes Font License
+      # no license relevant changes only Luxi -> Meltho
+      license = lib.licenses.unfreeRedistributable;
     };
   });
 
@@ -395,7 +395,6 @@ final: prev: {
 
   fontscreencyrillic = prev.fontscreencyrillic.overrideAttrs (attrs: {
     meta = attrs.meta // {
-      # unknown permission notice that grants all 4 freedoms
       license = lib.licenses.cronyx;
     };
   });
@@ -701,7 +700,6 @@ final: prev: {
         smlnj
         ntp
         # some unknown permission notices that grant all 4 freedoms
-        # may also be known, but i couldn't find a license that matches
         free
       ];
     };
