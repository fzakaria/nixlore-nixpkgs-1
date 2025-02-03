From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flatpak.tests.musl: init
Date: Mon, 03 Feb 2025 20:05:22 +0000
Message-ID: <379174.patch.c6e1a089d63e@nixpkgs.nixlore.dev>
In-Reply-To: <379174@nixpkgs.nixlore.dev>
References: <379174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379174/commits/c6e1a089d63e5f97cce78764fd287c7286d0af0e
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would have caught build regression in ae96b319207d ("flatpak: 1.14.10
-> 1.16.0").
---
 pkgs/by-name/fl/flatpak/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index 3dcfe262ac7f..4d4f3d1e94eb 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -62,6 +62,7 @@
   withMan ? true,
   withSELinuxModule ? false,
   withSystemd ? true,
+  pkgsMusl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -235,6 +236,8 @@ stdenv.mkDerivation (finalAttrs: {
       '';
 
       version = testers.testVersion { package = finalAttrs.finalPackage; };
+
+      musl = pkgsMusl.flatpak;
     };
 
     updateScript = nix-update-script { };
