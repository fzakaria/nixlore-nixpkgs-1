From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] eudev.meta.pkgConfigModules: init
Date: Thu, 10 Oct 2024 14:12:36 +0000
Message-ID: <347743.patch.97cabc985ff9@nixpkgs.nixlore.dev>
In-Reply-To: <347743@nixpkgs.nixlore.dev>
References: <347743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347743/commits/97cabc985ff95d24240ea26d095ae331798eb810
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eu/eudev/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/eu/eudev/package.nix b/pkgs/by-name/eu/eudev/package.nix
index 7e407aa475d6..089e811ad8a5 100644
--- a/pkgs/by-name/eu/eudev/package.nix
+++ b/pkgs/by-name/eu/eudev/package.nix
@@ -6,6 +6,7 @@
 , kmod
 , pkg-config
 , util-linux
+, testers
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -56,6 +57,10 @@ stdenv.mkDerivation (finalAttrs: {
     "udevrulesdir=$(out)/var/lib/udev/rules.d"
   ];
 
+  passthru.tests = {
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
   meta = {
     homepage = "https://github.com/eudev-project/eudev";
     description = "Fork of udev with the aim of isolating it from init";
@@ -80,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/eudev-project/eudev/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ raskin AndersonTorres ];
+    pkgConfigModules = [ "libudev" "udev" ];
     inherit (kmod.meta) platforms;
   };
 })
