From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xen: 4.19.0-unstable-2024-11-12 -> 4.19.1
Date: Wed, 11 Dec 2024 19:04:35 +0000
Message-ID: <364320.patch.991a7c5df042@nixpkgs.nixlore.dev>
In-Reply-To: <364320@nixpkgs.nixlore.dev>
References: <364320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364320/commits/991a7c5df0420dd0e5faffbaa1470923edbb6ee6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
(cherry picked from commit ed99939b5a71b11b8eb486366290b830b12cff9d)
---
 pkgs/by-name/xe/xen/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index d20abea06ecb..b77a181c3c13 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -1,12 +1,18 @@
 {
   buildXenPackage,
   python3Packages,
+  fetchpatch,
 }:
 
 buildXenPackage.override { inherit python3Packages; } {
   pname = "xen";
-  version = "4.19.0-unstable-2024-11-12";
-  upstreamVersion = "4.19.1-pre"; # We track the stable branches. Despite the version number, this is actually 4.19.0, not 4.19.1.
-  rev = "251a9496485a86f302980a3f8d3c656831b5a62f";
-  hash = "sha256-kHuB6kagH3AU+Wsx4oD7HnNsZpxCu7x3v/m4/1xi6lY=";
+  version = "4.19.1";
+  patches = [
+    (fetchpatch {
+      url = "https://lore.kernel.org/xen-devel/e2caa6648a0b6c429349a9826d8fbc4338222482.1733766758.git.andrii.sultanov@cloud.com/raw";
+      hash = "sha256-JC1ueXuC1Jdi2gtUsjOHmTeEx56zjotMMLde5vBonxc=";
+    })
+  ];
+  rev = "ccf400846780289ae779c62ef0c94757ff43bb60";
+  hash = "sha256-s0eCBCd6ybl+kLtXCC6E1sk++w7txXn/B/Cg5acQFfY=";
 }
