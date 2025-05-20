From: "LucasFA" <23667494+LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ithc: add updateScript
Date: Tue, 20 May 2025 17:23:53 +0000
Message-ID: <409130.patch.e31d019f0aae@nixpkgs.nixlore.dev>
In-Reply-To: <409130@nixpkgs.nixlore.dev>
References: <409130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409130/commits/e31d019f0aaedfb9ed835a34fc30c11a741ac013
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ithc/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/ithc/default.nix b/pkgs/os-specific/linux/ithc/default.nix
index e9dce7825361..12560bd63e6d 100644
--- a/pkgs/os-specific/linux/ithc/default.nix
+++ b/pkgs/os-specific/linux/ithc/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   kernel,
   kernelModuleMakeFlags,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -30,6 +31,8 @@ stdenv.mkDerivation rec {
 
   installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = with lib; {
     description = "Linux driver for Intel Touch Host Controller";
     homepage = "https://github.com/quo/ithc-linux";
