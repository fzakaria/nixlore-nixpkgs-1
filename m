From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.calver: 2025.04.01 -> 2025.04.17
Date: Sat, 19 Apr 2025 05:14:47 +0000
Message-ID: <399959.patch.91532457b820@nixpkgs.nixlore.dev>
In-Reply-To: <399959@nixpkgs.nixlore.dev>
References: <399959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399959/commits/91532457b82059cdb3d77d814143690420f6d7b8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/di/calver/compare/2025.04.01...2025.04.17

Changelog: https://github.com/di/calver/releases/tag/2025.04.17
---
 pkgs/development/python-modules/calver/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/calver/default.nix b/pkgs/development/python-modules/calver/default.nix
index b05ee4419599..df45ea99e481 100644
--- a/pkgs/development/python-modules/calver/default.nix
+++ b/pkgs/development/python-modules/calver/default.nix
@@ -10,14 +10,14 @@
 let
   self = buildPythonPackage rec {
     pname = "calver";
-    version = "2025.04.01";
+    version = "2025.04.17";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "di";
       repo = "calver";
-      rev = version;
-      hash = "sha256-F7OnhwlwCw6cZeigmzyyIkttQMfxFoC2ynpxw0FGYMo=";
+      tag = version;
+      hash = "sha256-C0l/SThDhA1DnOeMJfuh3d8R606nzyQag+cg7QqvYWY=";
     };
 
     postPatch = ''
@@ -34,16 +34,12 @@ let
       pytestCheckHook
     ];
 
-    preCheck = ''
-      unset SOURCE_DATE_EPOCH
-    '';
-
     pythonImportsCheck = [ "calver" ];
 
     passthru.tests.calver = self.overridePythonAttrs { doCheck = true; };
 
     meta = {
-      changelog = "https://github.com/di/calver/releases/tag/${src.rev}";
+      changelog = "https://github.com/di/calver/releases/tag/${src.tag}";
       description = "Setuptools extension for CalVer package versions";
       homepage = "https://github.com/di/calver";
       license = lib.licenses.asl20;
