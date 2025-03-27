From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frr: 10.2.1 -> 10.3
Date: Thu, 27 Mar 2025 17:37:49 +0000
Message-ID: <393784.patch.ba30dc8ef234@nixpkgs.nixlore.dev>
In-Reply-To: <393784@nixpkgs.nixlore.dev>
References: <393784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393784/commits/ba30dc8ef234270da5d65df15e689285ca92aec2
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full release notes:
https://www.frrouting.org/release/10.3/

CVEs fixed:
CVE-2024-55553

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/fr/frr/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/fr/frr/package.nix b/pkgs/by-name/fr/frr/package.nix
index 465b6c3b5620..8b7376d06b9f 100644
--- a/pkgs/by-name/fr/frr/package.nix
+++ b/pkgs/by-name/fr/frr/package.nix
@@ -82,23 +82,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "frr";
-  version = "10.2.1";
+  version = "10.3";
 
   src = fetchFromGitHub {
     owner = "FRRouting";
     repo = "frr";
     rev = "frr-${finalAttrs.version}";
-    hash = "sha256-TWqW6kI5dDl6IW2Ql6eeySDSyxp0fPgcJOOX1JxjAxs=";
+    hash = "sha256-o/BG12FVypIaInXDeOj2Ymdgv1mxof9Sl0ZQA8o3YLs=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "CVE-2024-44070.patch";
-      url = "https://github.com/FRRouting/frr/commit/fea4ed5043b4a523921f970a39a565d2c1ca381f.patch";
-      hash = "sha256-X9FjQeOvo92+mL1z3u5W0LBhhePDAyhFAqh8sAtNNm8=";
-    })
-  ];
-
   # Without the std explicitly set, we may run into abseil-cpp
   # compilation errors.
   CXXFLAGS = "-std=gnu++23";
