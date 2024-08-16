From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.materialx: 1.38.10 -> 1.39.0
Date: Fri, 16 Aug 2024 08:04:08 +0000
Message-ID: <326466.c2293029160@nixpkgs.nixlore.dev>
In-Reply-To: <326466@nixpkgs.nixlore.dev>
References: <326466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326466#issuecomment-2293029160
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks downstream packages due to several errors in `MaterialX` cmake interface. 
Using `1.39.1-rc1` with the following patch applied, works:
```diff
diff --git a/pkgs/development/python-modules/materialx/default.nix b/pkgs/development/python-modules/materialx/default.nix
index b1e11ba6de23..ff9f536c762a 100644
--- a/pkgs/development/python-modules/materialx/default.nix
+++ b/pkgs/development/python-modules/materialx/default.nix
@@ -12,19 +12,27 @@
   openimageio,
   imath,
   python,
+  fetchpatch2,
 }:

 buildPythonPackage rec {
   pname = "materialx";
-  version = "1.38.10";
+  version = "1.39.1-rc1";

   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "MaterialX";
-    rev = "v${version}";
-    hash = "sha256-/kMHmW2dptZNtjuhE5s+jvPRIdtY+FRiVtMU+tiBgQo=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-xA91/QfBepO4E6i8sEC9jlcQMCPTK7wyiL2ztv4yzl8=";
   };

+  patches = [
+    (fetchpatch2 {
+      url = "https://patch-diff.githubusercontent.com/raw/AcademySoftwareFoundation/MaterialX/pull/1971.patch?full_index=1";
+      hash = "sha256-M2/uZgzmWwrPbeYY4/1YGS9LAbPZFmEB52XVao9cXbA=";
+    })
+  ];
+
   format = "other";

   nativeBuildInputs = [
```
Since this requires the `rc-1` version _and_  a patch, lets wait for upstream to release a bugfix release we can just use
