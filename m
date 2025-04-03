From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wgpu-py: remove explicit updateScript
Date: Thu, 03 Apr 2025 00:56:09 +0000
Message-ID: <395626.patch.438268508391@nixpkgs.nixlore.dev>
In-Reply-To: <395626@nixpkgs.nixlore.dev>
References: <395626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395626/commits/4382685083915397325f905ca108bd62cc73cb7c
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-update-script` does not accept the `rev-prefix` argument and thus
fails to evaluate here. This unfortunately also causes the
`maintainers/scripts/update.nix` script to fail when used with
`--argstr maintainer`. Since python modules inherit their `updateScript`
from `buildPythonPackage`, this shouldn't be needed here anyway, so I
removed it.
---
 pkgs/development/python-modules/wgpu-py/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/wgpu-py/default.nix b/pkgs/development/python-modules/wgpu-py/default.nix
index 6b8bf860b102..eab8ceb8a1dc 100644
--- a/pkgs/development/python-modules/wgpu-py/default.nix
+++ b/pkgs/development/python-modules/wgpu-py/default.nix
@@ -34,7 +34,6 @@
   # passthru
   wgpu-py,
   testers,
-  nix-update-script,
 }:
 buildPythonPackage rec {
   pname = "wgpu-py";
@@ -107,7 +106,6 @@ buildPythonPackage rec {
   doCheck = false;
 
   passthru = {
-    updateScript = nix-update-script { rev-prefix = "v"; };
     tests =
       {
         version = testers.testVersion {
