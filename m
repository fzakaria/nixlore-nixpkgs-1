From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] joypixels: Add sourceProvenance and prevent building on Hydra
Date: Mon, 22 Apr 2024 11:14:28 +0000
Message-ID: <305975.patch.3317c406d42c@nixpkgs.nixlore.dev>
In-Reply-To: <305975@nixpkgs.nixlore.dev>
References: <305975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305975/commits/3317c406d42ca3cf54bac8ba036d5e8cb742a5d8
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/joypixels/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/data/fonts/joypixels/default.nix b/pkgs/data/fonts/joypixels/default.nix
index b54aaefa10c7..f10ecd0483c7 100644
--- a/pkgs/data/fonts/joypixels/default.nix
+++ b/pkgs/data/fonts/joypixels/default.nix
@@ -93,6 +93,7 @@ stdenv.mkDerivation rec {
       available upon request).
     '';
     homepage = "https://www.joypixels.com/fonts";
+    hydraPlatforms = []; # Just a binary file download, nothing to cache.
     license =
       let
         free-license = joypixels-free-license;
@@ -105,5 +106,8 @@ stdenv.mkDerivation rec {
         free = false;
       };
     maintainers = with maintainers; [ toonn jtojnar ];
+    # Not quite accurate since it's a font, not a program, but clearly
+    # indicates we're not actually building it from source.
+    sourceProvenance = sourceTypes.binaryNativeCode;
   };
 }
