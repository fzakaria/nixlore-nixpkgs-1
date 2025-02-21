From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.aiowaqi: allow networking on darwin
Date: Fri, 21 Feb 2025 21:39:30 +0000
Message-ID: <384050.patch.e4019cb10426@nixpkgs.nixlore.dev>
In-Reply-To: <384050@nixpkgs.nixlore.dev>
References: <384050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384050/commits/e4019cb10426f28fb455a7d4980fcb99fc3f07b1
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiowaqi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aiowaqi/default.nix b/pkgs/development/python-modules/aiowaqi/default.nix
index 17f9744bfb08..773c9206b919 100644
--- a/pkgs/development/python-modules/aiowaqi/default.nix
+++ b/pkgs/development/python-modules/aiowaqi/default.nix
@@ -45,6 +45,8 @@ buildPythonPackage rec {
     syrupy
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "aiowaqi" ];
 
   disabledTests = [
