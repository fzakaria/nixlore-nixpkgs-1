From: "Gongqi Huang" <gongqih@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] typst: add customized builder for typst packages
Date: Mon, 30 Dec 2024 02:27:11 +0000
Message-ID: <369283.patch.5e43ed5495ea@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283/commits/5e43ed5495ea942dce221ad160b4cb50d8e03f78
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-typst-package.nix | 60 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/build-support/build-typst-package.nix

diff --git a/pkgs/build-support/build-typst-package.nix b/pkgs/build-support/build-typst-package.nix
new file mode 100644
index 000000000000..47e35251be20
--- /dev/null
+++ b/pkgs/build-support/build-typst-package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenvNoCC,
+}:
+
+/**
+  `buildTypstPackage` is a helper builder for typst packages.
+
+  # Inputs
+
+    `attrs`
+    : attrs for stdenvNoCC.mkDerivation + typstDeps (a list of `buildTypstPackage` derivations)
+
+  # Example
+  ```nix
+  { buildTypstPackage, typstPackages }:
+
+  buildTypstPackage {
+    pname = "example";
+    version = "0.0.1";
+    src = ./.;
+    typstDeps = with typstPackages; [ oxifmt ];
+  }
+  ```
+*/
+
+lib.extendMkDerivation {
+  constructDrv = stdenvNoCC.mkDerivation;
+
+  excludeDrvArgNames = [
+    "typstDeps"
+  ];
+
+  extendDrvArgs =
+    finalAttrs:
+    {
+      typstDeps ? [ ],
+      ...
+    }@attrs:
+    {
+      name = "typst-package-${finalAttrs.pname}-${finalAttrs.version}";
+
+      installPhase =
+        let
+          outDir = "$out/lib/typst-packages/${finalAttrs.pname}/${finalAttrs.version}";
+        in
+        ''
+          runHook preInstall
+          mkdir -p ${outDir}
+          cp -r . ${outDir}
+          runHook postInstall
+        '';
+
+      propagatedBuildInputs = typstDeps;
+
+      passthru = {
+        inherit typstDeps;
+      };
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3c61790639de..b6c170299879 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15285,6 +15285,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  buildTypstPackage = callPackage ../build-support/build-typst-package.nix { };
+
   ueberzug = with python3Packages; toPythonApplication ueberzug;
 
   ueberzugpp = callPackage ../by-name/ue/ueberzugpp/package.nix {
