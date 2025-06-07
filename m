From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreoffice: use patched libxml2 to fix tests
Date: Sat, 07 Jun 2025 11:42:44 +0000
Message-ID: <414722.patch.99a2945e04ca@nixpkgs.nixlore.dev>
In-Reply-To: <414722@nixpkgs.nixlore.dev>
References: <414722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414722/commits/99a2945e04cabf063b4ed6e9f465fde91483311e
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index e4903a823013..a7953feec046 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -3,6 +3,7 @@
   runCommand,
   fetchurl,
   fetchgit,
+  fetchpatch,
   fetchpatch2,
   lib,
   pam,
@@ -466,7 +467,16 @@ stdenv.mkDerivation (finalAttrs: {
       libwpd
       libwpg
       libwps
-      libxml2
+      (libxml2.overrideAttrs (old: {
+        # Fix for a libxml2 bug: https://www.mail-archive.com/debian-bugs-dist@lists.debian.org/msg2040734.html
+        # This should be reverted and applied on our libxml2 globally on staging
+        patches = [
+          (fetchpatch {
+            url = "https://gitlab.gnome.org/GNOME/libxml2/-/commit/5133461b05f0f66e6c5b0fecd5f29dc5cd967302.patch";
+            hash = "sha256-pkaLBeLAiNbEIMnWPw0w0uK+GHAxRxY+CwhQWrSTwEI=";
+          })
+        ];
+      }))
       xorg.libxshmfence
       libxslt
       libzmf
