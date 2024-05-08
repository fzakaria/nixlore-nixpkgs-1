From: "annalee" <168274788+annaleeleaves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python31{1,2}Packages.xarray-dataclasses: relax xarray dep
Date: Wed, 08 May 2024 19:27:19 +0000
Message-ID: <310185.patch.9f9f4ddd85cd@nixpkgs.nixlore.dev>
In-Reply-To: <310185@nixpkgs.nixlore.dev>
References: <310185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310185/commits/9f9f4ddd85cdecf92abaff3e2fe0bde1825a3295
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xarray-dataclasses/default.nix           | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/xarray-dataclasses/default.nix b/pkgs/development/python-modules/xarray-dataclasses/default.nix
index aae2cdd7f1d7..44d19a689008 100644
--- a/pkgs/development/python-modules/xarray-dataclasses/default.nix
+++ b/pkgs/development/python-modules/xarray-dataclasses/default.nix
@@ -4,6 +4,7 @@
 , pythonOlder
 , poetry-core
 , pytestCheckHook
+, pythonRelaxDepsHook
 , numpy
 , typing-extensions
 , xarray
@@ -25,6 +26,11 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     poetry-core
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    "xarray"
   ];
 
   propagatedBuildInputs = [
