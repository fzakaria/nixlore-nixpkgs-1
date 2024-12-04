From: "Emin Karayel" <me@eminkarayel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.argos: Update to more recent revision with support for GNOME 47
Date: Wed, 04 Dec 2024 21:44:37 +0000
Message-ID: <361889.patch.936ce511d53f@nixpkgs.nixlore.dev>
In-Reply-To: <361889@nixpkgs.nixlore.dev>
References: <361889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361889/commits/936ce511d53ff2f6375483ffbdd7e85ecc04f28b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current extensions does not work with GNOME 47, which the new release nixos-24.11 is based. The above is an update to the latest commit which enables support for GNOME 47.

See:
https://github.com/p-e-w/argos/commit/cd0de7c79072979bed41e0ad75741bbd8e113950

I tested on my machine and the extension works.

(cherry picked from commit b803e1b03dc698150dff6e856bf7bb22e8751955)
---
 pkgs/desktops/gnome/extensions/argos/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/argos/default.nix b/pkgs/desktops/gnome/extensions/argos/default.nix
index 66c979bd54af..9f4719a3226e 100644
--- a/pkgs/desktops/gnome/extensions/argos/default.nix
+++ b/pkgs/desktops/gnome/extensions/argos/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "argos";
-  version = "unstable-2024-04-03";
+  version = "unstable-2024-10-28";
 
   src = fetchFromGitHub {
     owner = "p-e-w";
     repo = "argos";
-    rev = "0449229e11bc2bb5c66e6f1d8503635cdf276bcf";
-    hash = "sha256-szBk3zW+HzfxTI34lLB1DFdnwZ3W+BgeVgDkwf0UzQU=";
+    rev = "cd0de7c79072979bed41e0ad75741bbd8e113950";
+    hash = "sha256-rNS2rvHZOpl9mSoERfsX6UfEaAb6lWTI9y6HXKrl81E=";
   };
 
   installPhase = ''
