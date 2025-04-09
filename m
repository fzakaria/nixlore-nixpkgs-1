From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: Fix cross
Date: Wed, 09 Apr 2025 11:08:06 +0000
Message-ID: <397334.patch.87076301d359@nixpkgs.nixlore.dev>
In-Reply-To: <397334@nixpkgs.nixlore.dev>
References: <397334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397334/commits/87076301d359d8a1d161f9077e9b0e625567dace
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced in
- https://github.com/NixOS/nixpkgs/pull/393509
- and https://github.com/NixOS/nixpkgs/pull/396773
---
 pkgs/tools/package-management/nix/common-meson.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/package-management/nix/common-meson.nix b/pkgs/tools/package-management/nix/common-meson.nix
index d6d27f18ebd4..2639da6b8eca 100644
--- a/pkgs/tools/package-management/nix/common-meson.nix
+++ b/pkgs/tools/package-management/nix/common-meson.nix
@@ -199,6 +199,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags =
     [
+      (lib.mesonBool "unit-tests" (stdenv.buildPlatform.canExecute stdenv.hostPlatform))
       (lib.mesonBool "bindings" false)
       (lib.mesonOption "libstore:store-dir" storeDir)
       (lib.mesonOption "libstore:localstatedir" stateDir)
