From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] umu-launcher{-unwrapped}: 1.1.4 -> 1.2.5
Date: Fri, 14 Feb 2025 07:57:34 +0000
Message-ID: <381975.patch.30d987abf864@nixpkgs.nixlore.dev>
In-Reply-To: <381975@nixpkgs.nixlore.dev>
References: <381975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381975/commits/30d987abf8646522e6f28d19491b3d6a65d97f69
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Open-Wine-Components/umu-launcher/releases/tag/1.2.0
https://github.com/Open-Wine-Components/umu-launcher/releases/tag/1.2.1
https://github.com/Open-Wine-Components/umu-launcher/releases/tag/1.2.2
https://github.com/Open-Wine-Components/umu-launcher/releases/tag/1.2.3
https://github.com/Open-Wine-Components/umu-launcher/releases/tag/1.2.4
https://github.com/Open-Wine-Components/umu-launcher/releases/tag/1.2.5

Incorporates work done in:
https://github.com/Open-Wine-Components/umu-launcher/pull/345
https://github.com/Open-Wine-Components/umu-launcher/pull/384
---
 .../no-umu-version-json.patch                 | 13 ----
 .../um/umu-launcher-unwrapped/package.nix     | 60 +++++++++++--------
 2 files changed, 36 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/um/umu-launcher-unwrapped/no-umu-version-json.patch

diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/no-umu-version-json.patch b/pkgs/by-name/um/umu-launcher-unwrapped/no-umu-version-json.patch
deleted file mode 100644
index dd4e5af1c278..000000000000
--- a/pkgs/by-name/um/umu-launcher-unwrapped/no-umu-version-json.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/Makefile.in b/Makefile.in
-index b82053d..37db8c9 100644
---- a/Makefile.in
-+++ b/Makefile.in
-@@ -50,7 +50,7 @@ fix_shebangs:
- umu/umu_version.json: umu/umu_version.json.in
- 	$(info :: Updating $(@) )
- 	cp $(<) $(<).tmp
--	sed 's|##UMU_VERSION##|$(shell git describe --always --long --tags)|g' -i $(<).tmp
-+	sed 's|##UMU_VERSION##|@version@|g' -i $(<).tmp
- 	mv $(<).tmp $(@)
- 
- .PHONY: version
diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
index 8d37b284ddcb..637b7dda349f 100644
--- a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
@@ -1,51 +1,63 @@
 {
-  python3Packages,
-  fetchFromGitHub,
-  lib,
   bash,
+  cargo,
+  fetchFromGitHub,
   hatch,
+  lib,
+  python3Packages,
+  rustPlatform,
   scdoc,
-  replaceVars,
-  fetchpatch2,
+  withTruststore ? true,
+  withDeltaUpdates ? true,
 }:
 python3Packages.buildPythonPackage rec {
   pname = "umu-launcher-unwrapped";
-  version = "1.1.4";
+  version = "1.2.5";
 
   src = fetchFromGitHub {
     owner = "Open-Wine-Components";
     repo = "umu-launcher";
     tag = version;
-    hash = "sha256-TOsVK6o2V8D7CLzVOkLs8AClrZmlVQTfeii32ZIQCu4=";
+    hash = "sha256-bZ6Ywc524NrapkFrwFiWbqmVe1j0hunEH9YKrYQ8R2E=";
   };
 
-  # Both patches can be safely removed with the next release
-  patches = [
-    # Patch to avoid running `git describe`
-    # Fixed by https://github.com/Open-Wine-Components/umu-launcher/pull/289 upstream
-    (replaceVars ./no-umu-version-json.patch { inherit version; })
-    # Patch to use PREFIX in the installer call
-    (fetchpatch2 {
-      url = "https://github.com/Open-Wine-Components/umu-launcher/commit/602a2f84a05a63f7b1b1c4d8ca85d99fdaec2cd2.diff";
-      hash = "sha256-BMinTXr926V3HlzHHabxHKvy8quEvxsZKu1hoTGQT00=";
-    })
-  ];
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    hash = "sha256-nU4xZn9NPd7NgexiaNYLdo4BCbH98duZ07XYeUiceP0=";
+  };
 
   nativeBuildInputs = [
-    python3Packages.build
+    cargo
     hatch
-    scdoc
+    python3Packages.build
     python3Packages.installer
+    rustPlatform.cargoSetupHook
+    scdoc
   ];
 
-  pythonPath = [
-    python3Packages.filelock
-    python3Packages.xlib
-  ];
+  pythonPath =
+    with python3Packages;
+    [
+      pyzstd
+      urllib3
+      xlib
+    ]
+    ++ lib.optionals withTruststore [
+      truststore
+    ]
+    ++ lib.optionals withDeltaUpdates [
+      cbor2
+      xxhash
+    ];
 
   pyproject = false;
   configureScript = "./configure.sh";
 
+  configureFlags = [
+    "--use-system-pyzstd"
+    "--use-system-urllib"
+  ];
+
   makeFlags = [
     "PYTHONDIR=$(PREFIX)/${python3Packages.python.sitePackages}"
     "PYTHON_INTERPRETER=${lib.getExe python3Packages.python}"
