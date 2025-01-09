From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-build-vm: Remove Nixpkgs path dependency
Date: Thu, 09 Jan 2025 22:18:12 +0000
Message-ID: <372492.patch.130a10524873@nixpkgs.nixlore.dev>
In-Reply-To: <372492@nixpkgs.nixlore.dev>
References: <372492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372492/commits/130a10524873af7f4e2bc100cd94ef4be43ce3a5
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4ce241c88276a0892cc0907e805f2142b1f2b478 switched `substituteAll` for `replaceVars`.
The latter stringifies the replacements, which leads to Nixpkgs filesystem path being embedded in the output.
This is disallowed by nixpkgs-basic-release-checks.nix.
https://github.com/NixOS/nixpkgs/pull/371501#issuecomment-2581315851
---
 pkgs/by-name/ni/nixos-build-vms/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-build-vms/package.nix b/pkgs/by-name/ni/nixos-build-vms/package.nix
index a3798232d0fc..0de2fe24c7f1 100644
--- a/pkgs/by-name/ni/nixos-build-vms/package.nix
+++ b/pkgs/by-name/ni/nixos-build-vms/package.nix
@@ -10,7 +10,7 @@ replaceVarsWith {
 
   replacements = {
     inherit runtimeShell;
-    buildVms = ./build-vms.nix;
+    buildVms = "${./build-vms.nix}";
   };
 
   dir = "bin";
