From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libtracefs: Add patch to compile all documentation
Date: Sun, 04 Aug 2024 07:43:47 +0000
Message-ID: <332184.patch.7de6d04e7ac6@nixpkgs.nixlore.dev>
In-Reply-To: <332184@nixpkgs.nixlore.dev>
References: <332184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332184/commits/7de6d04e7ac629a118101667acae2b5e9fe20c9d
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/libtracefs/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/os-specific/linux/libtracefs/default.nix b/pkgs/os-specific/linux/libtracefs/default.nix
index d96f028e39aa..d35b9e709626 100644
--- a/pkgs/os-specific/linux/libtracefs/default.nix
+++ b/pkgs/os-specific/linux/libtracefs/default.nix
@@ -15,6 +15,7 @@
 , ninja
 , cunit
 , gitUpdater
+, fetchpatch
 }:
 
 stdenv.mkDerivation rec {
@@ -26,6 +27,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-2UiEgY4mQRLpWah+2rVfPiiUYBSSzRAy5gOv4YELQFQ=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "add-missing-documentation-to-meson-build.patch";
+      url = "https://git.kernel.org/pub/scm/libs/libtrace/libtracefs.git/patch/?id=4cbebed79b1fe933367e298ea7ddef694b9f98d0";
+      hash = "sha256-tSaR0wpxrm50IyMgMoUCcHBB9r8lQQZZYGru6Znre50=";
+    })
+  ];
+
   postPatch = ''
     chmod +x samples/extract-example.sh
     patchShebangs --build check-manpages.sh samples/extract-example.sh Documentation/install-docs.sh.in
