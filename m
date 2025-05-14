From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pytest-tap:_3.3_=E2=86=92_3.5?=
Date: Wed, 14 May 2025 09:42:17 +0000
Message-ID: <402722.r2839497457@nixpkgs.nixlore.dev>
In-Reply-To: <402722@nixpkgs.nixlore.dev>
References: <402722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402722#pullrequestreview-2839497457
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is in upstream. The following patch fixes the issue you encountered.

```
diff --git a/pkgs/development/python-modules/pytest-tap/default.nix b/pkgs/development/python-modules/pytest-tap/default.nix
index 562c85f9b280..7e14ba0d2b74 100644
--- a/pkgs/development/python-modules/pytest-tap/default.nix
+++ b/pkgs/development/python-modules/pytest-tap/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   hatchling,
   pythonOlder,
   pytest,
@@ -23,6 +24,14 @@ buildPythonPackage rec {
     hash = "sha256-IuVtH1hrynbFDmz7IZ6vef9bAwl8L1eqR9WYQVL6CCA=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "missing-package-in-wheel.patch";
+      url = "https://github.com/python-tap/pytest-tap/pull/105.patch";
+      hash = "sha256-P52NqgXtnO2SthDwVbT+NVPeBNhjGS/8Vsbe/WLCc3A=";
+    })
+  ];
+
   build-system = [ hatchling ];
 
   buildInputs = [ pytest ];
 ```

https://github.com/python-tap/pytest-tap/pull/105
