From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python: passthruFun: fix overriding with lib.extendDerivation'
Date: Fri, 01 Dec 2023 09:32:57 +0000
Message-ID: <271391.patch.9eea37eebf1d@nixpkgs.nixlore.dev>
In-Reply-To: <271391@nixpkgs.nixlore.dev>
References: <271391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271391/commits/9eea37eebf1db6e583a67e25893ef6c17f503353
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/passthrufun.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/passthrufun.nix b/pkgs/development/interpreters/python/passthrufun.nix
index b06433113b6b..066f9ef523c1 100644
--- a/pkgs/development/interpreters/python/passthrufun.nix
+++ b/pkgs/development/interpreters/python/passthrufun.nix
@@ -25,7 +25,15 @@
       valid = value: pythonPackages.hasPythonModule value || providesSetupHook value || lib.elem value exceptions;
       func = name: value:
         if lib.isDerivation value then
-          lib.extendDerivation (valid value || throw "${name} should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set.") {} value
+          lib.extendDerivation' {
+            condition = valid value || throw "${name} should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set.";
+            overriderNames = [
+              "override"
+              "overrideAttrs"
+              "overrideDerivation"
+              "overridePythonAttrs"
+            ];
+          } value
         else
           value;
     in lib.mapAttrs func items;
