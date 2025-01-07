From: "Matt Votava" <mvnetbiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: don't specify spirv2dxil output if it's not built
Date: Tue, 07 Jan 2025 12:25:22 +0000
Message-ID: <371771.patch.ecc49d7e674b@nixpkgs.nixlore.dev>
In-Reply-To: <371771@nixpkgs.nixlore.dev>
References: <371771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371771/commits/ecc49d7e674b50d53d30a8eca4d4ed1682e4245c
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If mesa was overridden to specify a list of gallium drivers that didn't
include d3d12, nix would fail the build for not producing the spirv2dxil
output.
---
 pkgs/development/libraries/mesa/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 633770b6862c..d4e5924fd161 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -95,6 +95,7 @@
 }:
 
 let
+  haveDozen = (lib.elem "d3d12" galliumDrivers) || (lib.elem "microsoft-experimental" vulkanDrivers);
   rustDeps = [
     {
       pname = "paste";
@@ -159,6 +160,7 @@ in stdenv.mkDerivation {
 
   outputs = [
     "out" "dev" "drivers" "driversdev" "opencl" "teflon" "osmesa"
+  ] ++ lib.optionals haveDozen [
     # the Dozen drivers depend on libspirv2dxil, but link it statically, and
     # libspirv2dxil itself is pretty chonky, so relocate it to its own output in
     # case anything wants to use it at some point
