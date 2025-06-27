From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python3Packages.pymonctl: mark broken on darwin
Date: Fri, 27 Jun 2025 07:35:03 +0000
Message-ID: <420458.patch.ade903c5be45@nixpkgs.nixlore.dev>
In-Reply-To: <420458@nixpkgs.nixlore.dev>
References: <420458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420458/commits/ade903c5be452a60de7672df5f11759cb63b9232
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymonctl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pymonctl/default.nix b/pkgs/development/python-modules/pymonctl/default.nix
index 157eedf6cd9f..ec4ee4fb1073 100644
--- a/pkgs/development/python-modules/pymonctl/default.nix
+++ b/pkgs/development/python-modules/pymonctl/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
@@ -38,5 +39,6 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     description = "Cross-Platform toolkit to get info on and control monitors connected";
     maintainers = with lib.maintainers; [ sigmanificient ];
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
