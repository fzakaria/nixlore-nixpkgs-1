From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] umockdev: enable structuredAttrs, modernize
Date: Thu, 10 Dec 2026 12:43:32 +0000
Message-ID: <600331.patch.5a984d12ccbe@nixpkgs.nixlore.dev>
In-Reply-To: <600331@nixpkgs.nixlore.dev>
References: <600331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600331/commits/5a984d12ccbe4a0d2bd05b238a536a8fd4e9e1bf
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210124332.093b36N6PwEOrfr72UWs52vhrmoRA4dP4nj7xxu1tGs@z>

---
 pkgs/by-name/um/umockdev/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/um/umockdev/package.nix b/pkgs/by-name/um/umockdev/package.nix
index c7a1357dbddc..c65d868a4c23 100644
--- a/pkgs/by-name/um/umockdev/package.nix
+++ b/pkgs/by-name/um/umockdev/package.nix
@@ -18,6 +18,7 @@
   usbutils,
   vala,
   which,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -81,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   mesonFlags = [
-    "-Dgtk_doc=true"
+    (lib.mesonBool "gtk_doc" true)
   ];
 
   # glibc valgrind can't measure musl binaries (and vice versa)
@@ -119,6 +120,10 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/martinpitt/umockdev";
     changelog = "https://github.com/martinpitt/umockdev/releases/tag/${finalAttrs.version}";
@@ -126,5 +131,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [ flokli ];
     platforms = with lib.platforms; linux;
+    pkgConfigModules = [ "umockdev-1.0" ];
   };
 })
