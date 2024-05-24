From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.types-aiobotocore-*: track obsolete packages
Date: Fri, 24 May 2024 19:11:36 +0000
Message-ID: <314353.patch.bc8dc6292341@nixpkgs.nixlore.dev>
In-Reply-To: <314353@nixpkgs.nixlore.dev>
References: <314353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314353/commits/bc8dc62923419bfd17aef9aafe76dcb4deef4338
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a seperate commit to be able to revert it. This solution
is less than ideal and hopefully this hack can be removed soon.
---
 .../types-aiobotocore-packages/default.nix               | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/types-aiobotocore-packages/default.nix b/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
index 14bad0016741..b7ae5e53db88 100644
--- a/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
+++ b/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
@@ -9,6 +9,7 @@
   setuptools,
   typing-extensions,
 }:
+
 let
   toUnderscore = str: builtins.replaceStrings [ "-" ] [ "_" ] str;
   buildTypesAiobotocorePackage =
@@ -18,8 +19,14 @@ let
       inherit version;
       pyproject = true;
       disabled = pythonOlder "3.7";
+
+      oldStylePackages = [ "gamesparks" "iot-roborunner" "macie" ];
+
       src = fetchPypi {
-        pname = "types_aiobotocore_${toUnderscore serviceName}";
+        pname = if builtins.elem serviceName oldStylePackages then
+            "types-aiobotocore-${serviceName}"
+          else
+            "types_aiobotocore_${toUnderscore serviceName}";
         inherit version hash;
       };
       build-system = [ setuptools ];
