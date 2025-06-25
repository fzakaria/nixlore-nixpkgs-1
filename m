From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mrtrix: 3.0.4-unstable-2025-04-09 -> 3.0.6
Date: Wed, 25 Jun 2025 16:51:56 +0000
Message-ID: <419964.patch.84764c0ffbaa@nixpkgs.nixlore.dev>
In-Reply-To: <419964@nixpkgs.nixlore.dev>
References: <419964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419964/commits/84764c0ffbaa3a7128cee0132062158226ee5f00
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mr/mrtrix/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mr/mrtrix/package.nix b/pkgs/by-name/mr/mrtrix/package.nix
index 0f75daf9c657..5d0c7674d8e0 100644
--- a/pkgs/by-name/mr/mrtrix/package.nix
+++ b/pkgs/by-name/mr/mrtrix/package.nix
@@ -20,15 +20,15 @@
   withGui ? true,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mrtrix";
-  version = "3.0.4-unstable-2025-04-09";
+  version = "3.0.6";
 
   src = fetchFromGitHub {
     owner = "MRtrix3";
     repo = "mrtrix3";
-    rev = "7843bfc53a75f465901804ccf3fd6797d77531dd";
-    hash = "sha256-C4Io3VkX10eWia4djrYvN12fWmwm0j1G60I8lmFH49w=";
+    rev = finalAttrs.version;
+    hash = "sha256-5GcQVZaRV7A6aA/ES6qR0dNBrToJiUXt/LyLYmnpvlQ=";
     fetchSubmodules = true;
   };
 
@@ -134,4 +134,4 @@ stdenv.mkDerivation {
     platforms = platforms.linux;
     license = licenses.mpl20;
   };
-}
+})
