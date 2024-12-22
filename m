From: "Charlie B" <charlie@charliebatten.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] prusa-slicer: Remove existing patches
Date: Sun, 22 Dec 2024 13:44:39 +0000
Message-ID: <367376.patch.5056f66b03df@nixpkgs.nixlore.dev>
In-Reply-To: <367376@nixpkgs.nixlore.dev>
References: <367376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367376/commits/5056f66b03df74412e348190b3e9c3b436cb5986
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prusa-slicer/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index 9c9eb35f1037..2ac668050318 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -77,14 +77,6 @@ let
   wxGTK-override' = if wxGTK-override == null then wxGTK-prusa else wxGTK-override;
 
   patches = [
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/gentoo/gentoo/master/media-gfx/prusaslicer/files/prusaslicer-2.8.0-missing-includes.patch";
-      hash = "sha256-/R9jv9zSP1lDW6IltZ8V06xyLdxfaYrk3zD6JRFUxHg=";
-    })
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/gentoo/gentoo/master/media-gfx/prusaslicer/files/prusaslicer-2.8.0-fixed-linking.patch";
-      hash = "sha256-G1JNdVH+goBelag9aX0NctHFVqtoYFnqjwK/43FVgvM=";
-    })
   ];
 in
 stdenv.mkDerivation (finalAttrs: {
