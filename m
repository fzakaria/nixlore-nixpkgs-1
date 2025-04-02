From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kstars: 3.7.5 -> 3.7.6
Date: Wed, 02 Apr 2025 16:14:07 +0000
Message-ID: <395532.patch.dca570910c1c@nixpkgs.nixlore.dev>
In-Reply-To: <395532@nixpkgs.nixlore.dev>
References: <395532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395532/commits/dca570910c1c0780fe0801b65a6348be216f750d
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added patch to fix build
Changelog: https://knro.blogspot.com/2025/04/kstars-v376-is-released.html
---
 pkgs/by-name/ks/kstars/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ks/kstars/package.nix b/pkgs/by-name/ks/kstars/package.nix
index 69620c4ad5fc..941b80a262b7 100644
--- a/pkgs/by-name/ks/kstars/package.nix
+++ b/pkgs/by-name/ks/kstars/package.nix
@@ -53,13 +53,20 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kstars";
-  version = "3.7.5";
+  version = "3.7.6";
 
   src = fetchurl {
     url = "mirror://kde/stable/kstars/${finalAttrs.version}/kstars-${finalAttrs.version}.tar.xz";
-    hash = "sha256-L9hyVfdgFlFfM6MyjR4bUa86FHPbVg7xBWPY8YSHUXw=";
+    hash = "sha256-6hwWMmAGKJmldL8eTLQzzBsumk5thFoqGvm2dWk0Jpo=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://invent.kde.org/education/kstars/-/commit/92eb37bdb3e24bd06e6da9977f3bf76218c95339.diff";
+      hash = "sha256-f2m15op48FiPYsKJ7WudlejVwoiGYWGnX2QiCnBINU8=";
+    })
+  ];
+
   nativeBuildInputs = with kdePackages; [
     extra-cmake-modules
     kdoctools
