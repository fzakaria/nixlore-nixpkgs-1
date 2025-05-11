From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xen: 4.19.1 -> 4.19.2
Date: Sun, 11 May 2025 02:03:47 +0000
Message-ID: <406036.patch.b3ea0c48e0ce@nixpkgs.nixlore.dev>
In-Reply-To: <406036@nixpkgs.nixlore.dev>
References: <406036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406036/commits/b3ea0c48e0ce0f9a4de92eb2c12664d3fd84abb2
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we won't be upgrading to 4.20 due to the release freeze, we'll
track the 4.19 maintenance updates during the 25.05 release cycle.

Includes patches for XSA #469. (Training Solo)

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index e5fffebe293b..29d4c68176b2 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -6,16 +6,8 @@
 
 buildXenPackage.override { inherit python3Packages; } {
   pname = "xen";
-  version = "4.19.1";
+  version = "4.19.2";
   patches = [
-    (fetchpatch {
-      url = "https://lore.kernel.org/xen-devel/e2caa6648a0b6c429349a9826d8fbc4338222482.1733766758.git.andrii.sultanov@cloud.com/raw";
-      hash = "sha256-JC1ueXuC1Jdi2gtUsjOHmTeEx56zjotMMLde5vBonxc=";
-    })
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa467.patch";
-      hash = "sha256-O2IwfRo6BnXAO04xjKmOyrV6J6Q1mAVLHWNCxqIEQGU=";
-    })
     (fetchpatch {
       url = "https://xenbits.xenproject.org/xsa/xsa469/xsa469-4.19-01.patch";
       hash = "sha256-YUcp9QI49RM/7WCxYzpzppv+vKtyl/NvLy6rIX5hVMw=";
@@ -45,6 +37,6 @@ buildXenPackage.override { inherit python3Packages; } {
       hash = "sha256-9S85nkQ9Nn0cMzyRe4KGrFUaLggVxXBeKhoFF4R0y78=";
     })
   ];
-  rev = "ccf400846780289ae779c62ef0c94757ff43bb60";
-  hash = "sha256-s0eCBCd6ybl+kLtXCC6E1sk++w7txXn/B/Cg5acQFfY=";
+  rev = "f3362182e028119e5ca2ab37e5628b9fa6d21254";
+  hash = "sha256-c6LXYJ61umJb/r5/utwBWLAfy+tIvpK7QLjI3zKfr6Y=";
 }
