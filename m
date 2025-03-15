From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.rtl8821ce: add updateScript
Date: Sat, 15 Mar 2025 06:23:13 +0000
Message-ID: <390028.patch.75309a90b937@nixpkgs.nixlore.dev>
In-Reply-To: <390028@nixpkgs.nixlore.dev>
References: <390028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390028/commits/75309a90b9374709d41dff6a87e7ee8b09287d0a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b5d0d397f6f30ebb032f5022393147c6cd30b9d9)
---
 pkgs/os-specific/linux/rtl8821ce/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/rtl8821ce/default.nix b/pkgs/os-specific/linux/rtl8821ce/default.nix
index fd4eb273f613..32186e1b6fe0 100644
--- a/pkgs/os-specific/linux/rtl8821ce/default.nix
+++ b/pkgs/os-specific/linux/rtl8821ce/default.nix
@@ -5,11 +5,12 @@
   kernel,
   kernelModuleMakeFlags,
   bc,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rtl8821ce";
-  version = "${kernel.version}-unstable-2025-02-08";
+  version = "0-unstable-2025-02-08";
 
   src = fetchFromGitHub {
     owner = "tomaspinho";
@@ -36,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=master" ]; };
+
   meta = {
     description = "Realtek rtl8821ce driver";
     homepage = "https://github.com/tomaspinho/rtl8821ce";
