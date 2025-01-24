From: "danjujan" <44864658+danjujan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pineflash: fix start on wayland
Date: Fri, 24 Jan 2025 21:48:15 +0000
Message-ID: <376522.patch.35ff9ddce134@nixpkgs.nixlore.dev>
In-Reply-To: <376522@nixpkgs.nixlore.dev>
References: <376522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376522/commits/35ff9ddce1346004ee2fba191afb27697357501a
X-GitHub-Login: danjujan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pineflash/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pi/pineflash/package.nix b/pkgs/by-name/pi/pineflash/package.nix
index d19f28b583c9..2793af702c51 100644
--- a/pkgs/by-name/pi/pineflash/package.nix
+++ b/pkgs/by-name/pi/pineflash/package.nix
@@ -15,6 +15,7 @@
   libGL,
   libxkbcommon,
   nix-update-script,
+  wayland,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "pineflash";
@@ -46,6 +47,7 @@ rustPlatform.buildRustPackage rec {
   runtimeDependencies = [
     libGL
     libxkbcommon
+    wayland
   ];
 
   postPatch =
