From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] scx.full: add nixos tests to passthru
Date: Sat, 26 Apr 2025 08:44:00 +0000
Message-ID: <401972.patch.12ec91d3535d@nixpkgs.nixlore.dev>
In-Reply-To: <401972@nixpkgs.nixlore.dev>
References: <401972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401972/commits/12ec91d3535d1da9d4630740a64137094f2e9653
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/os-specific/linux/scx/scx_full.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/scx/scx_full.nix b/pkgs/os-specific/linux/scx/scx_full.nix
index c56208058a2f..d2d997b3e606 100644
--- a/pkgs/os-specific/linux/scx/scx_full.nix
+++ b/pkgs/os-specific/linux/scx/scx_full.nix
@@ -3,6 +3,7 @@
   stdenv,
   scx-common,
   scx,
+  nixosTests,
 }:
 scx.cscheds.overrideAttrs (oldAttrs: {
   pname = "scx_full";
@@ -12,6 +13,8 @@ scx.cscheds.overrideAttrs (oldAttrs: {
       cp ${scx.rustscheds}/bin/* ${placeholder "bin"}/bin/
     '';
 
+  passthru.tests = nixosTests.scx;
+
   passthru.updateScript.command = ./update.sh;
 
   meta = oldAttrs.meta // {
