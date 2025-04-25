From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: expose built platforms as passthru
Date: Fri, 25 Apr 2025 14:44:56 +0000
Message-ID: <401779.patch.0ed30b0f6ea6@nixpkgs.nixlore.dev>
In-Reply-To: <401779@nixpkgs.nixlore.dev>
References: <401779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401779/commits/0ed30b0f6ea6069f331ec6b1dc21ce8c89d756b0
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful when overriding mesa to remove or add specific platforms to the existing set
---
 pkgs/development/libraries/mesa/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 255cda5a7423..f691f2d3bf8c 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -396,6 +396,12 @@ stdenv.mkDerivation {
   passthru = {
     inherit (libglvnd) driverLink;
     inherit llvmPackages;
+    inherit
+      eglPlatforms
+      galliumDrivers
+      vulkanDrivers
+      vulkanLayers
+      ;
 
     # for compatibility
     drivers = lib.warn "`mesa.drivers` is deprecated, use `mesa` instead" mesa;
