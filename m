From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.openafs: Patch for Linux kernel 6.14
Date: Fri, 23 May 2025 14:02:20 +0000
Message-ID: <410176.patch.f5b6c9b5109e@nixpkgs.nixlore.dev>
In-Reply-To: <410176@nixpkgs.nixlore.dev>
References: <410176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410176/commits/f5b6c9b5109e365874532f05ab765d19df444f33
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit 84357787467ccd6deb5412d654158f576bc2b17a)
---
 pkgs/servers/openafs/1.8/module.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/openafs/1.8/module.nix b/pkgs/servers/openafs/1.8/module.nix
index 4ef747213d19..2ca0e2b9ca51 100644
--- a/pkgs/servers/openafs/1.8/module.nix
+++ b/pkgs/servers/openafs/1.8/module.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   which,
   autoconf,
   automake,
@@ -26,7 +27,20 @@ stdenv.mkDerivation {
   version = "${version}-${kernel.modDirVersion}";
   inherit src;
 
-  patches = [ ];
+  patches = [
+    # LINUX: Refactor afs_linux_dentry_revalidate()
+    (fetchpatch {
+      url = "https://gerrit.openafs.org/changes/16276/revisions/c1d074317e5c8cb8212e0b19a29f7d710bcabb32/patch";
+      decode = "base64 -d";
+      hash = "sha256-8ga9ks9pr6pWaV2t67v+FaG0yVExhqELkvkpdLvO8Nc=";
+    })
+    # Linux-6.14: Handle dops.d_revalidate with parent
+    (fetchpatch {
+      url = "https://gerrit.openafs.org/changes/16277/revisions/0051bd0ee82b05e8caacdc0596e5b62609bebd2e/patch";
+      decode = "base64 -d";
+      hash = "sha256-08jedwZ1KX1RSs8y9sh7BUvv5xK9tlzZ6uBOR4kS0Jo=";
+    })
+  ];
 
   nativeBuildInputs = [
     autoconf
