From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sunshine: add udevCheckHook
Date: Thu, 10 Jul 2025 15:01:19 +0000
Message-ID: <424073.patch.00fdf3849cbd@nixpkgs.nixlore.dev>
In-Reply-To: <424073@nixpkgs.nixlore.dev>
References: <424073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424073/commits/00fdf3849cbd496d89a0b27cf675466a317fdea9
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `{ doInstallCheck = false; name = "sunshine-2025.122.141614"; }`

(cherry picked from commit 2c14bf92a1553220142dd167a2d2b3cd70eaa5a8)
---
 pkgs/by-name/su/sunshine/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index 6a0de7ef3ef2..3af68dcfa3d4 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -48,6 +48,7 @@
   nlohmann_json,
   config,
   coreutils,
+  udevCheckHook,
   cudaSupport ? config.cudaSupport,
   cudaPackages ? { },
 }:
@@ -92,6 +93,7 @@ stdenv'.mkDerivation rec {
       wayland-scanner
       # Avoid fighting upstream's usage of vendored ffmpeg libraries
       autoPatchelfHook
+      udevCheckHook
     ]
     ++ lib.optionals cudaSupport [
       autoAddDriverRunpath
@@ -231,6 +233,8 @@ stdenv'.mkDerivation rec {
     install -Dm644 ../packaging/linux/${pname}.desktop $out/share/applications/${pname}.desktop
   '';
 
+  doInstallCheck = true;
+
   passthru = {
     tests.sunshine = nixosTests.sunshine;
     updateScript = ./updater.sh;
