From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.reflex: 0.7.6 -> 0.7.7
Date: Thu, 17 Apr 2025 14:17:37 +0000
Message-ID: <399474.patch.0e11d17fb3b0@nixpkgs.nixlore.dev>
In-Reply-To: <399474@nixpkgs.nixlore.dev>
References: <399474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399474/commits/0e11d17fb3b0b6e6a6970cf0822702a96aca6de6
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/reflex-dev/reflex/releases/tag/v0.7.7
---
 .../python-modules/reflex/default.nix            | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
index d3919d9b742d..165d18dc770f 100644
--- a/pkgs/development/python-modules/reflex/default.nix
+++ b/pkgs/development/python-modules/reflex/default.nix
@@ -51,26 +51,28 @@
 
 buildPythonPackage rec {
   pname = "reflex";
-  version = "0.7.6";
+  version = "0.7.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "reflex-dev";
     repo = "reflex";
     tag = "v${version}";
-    hash = "sha256-LwonbORSoNKi1dHmKxjI2H3G+ZtEGFSpQGwPi/2lRv4=";
+    hash = "sha256-27sgU9ugSkStDOg64W1RgiqmlbOzrdxg7kz2AztfERA=";
   };
 
+  # 'rich' is also somehow checked when building the wheel,
+  # pythonRelaxDepsHook modifies the wheel METADATA in postBuild
+  pypaBuildFlags = [ "--skip-dependency-check" ];
+
   pythonRelaxDeps = [
+    # needed
+    "rich"
+    # preventative
     "fastapi"
     "gunicorn"
   ];
 
-  pythonRemoveDeps = [
-    "setuptools"
-    "build"
-  ];
-
   build-system = [ hatchling ];
 
   dependencies = [
