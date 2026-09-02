From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.opsdroid-get-image-size: drop
Date: Wed, 02 Sep 2026 18:52:07 +0000
Message-ID: <559242.patch.ca5d60127cfa@nixpkgs.nixlore.dev>
In-Reply-To: <559242@nixpkgs.nixlore.dev>
References: <559242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559242/commits/ca5d60127cfae8f1e8f8d1e8266d58b3bbd046a7
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opsdroid-get-image-size/default.nix       | 42 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/development/python-modules/opsdroid-get-image-size/default.nix

diff --git a/pkgs/development/python-modules/opsdroid-get-image-size/default.nix b/pkgs/development/python-modules/opsdroid-get-image-size/default.nix
deleted file mode 100644
index 60181801bbb8..000000000000
--- a/pkgs/development/python-modules/opsdroid-get-image-size/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-  versioneer,
-}:
-
-buildPythonPackage rec {
-  pname = "opsdroid-get-image-size";
-  version = "0.2.2";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "opsdroid_get_image_size";
-    inherit version;
-    hash = "sha256-Cp2tvsdCZ+/86DF7FRNwx5diGcUWLYcFwQns7nYXkog=";
-  };
-
-  postPatch = ''
-    # Remove vendorized versioneer.py
-    rm versioneer.py
-  '';
-
-  build-system = [ setuptools ];
-
-  nativeBuildInputs = [ versioneer ];
-
-  # Test data not included on PyPI
-  doCheck = false;
-
-  pythonImportsCheck = [ "get_image_size" ];
-
-  meta = {
-    description = "Get image width and height given a file path using minimal dependencies";
-    homepage = "https://github.com/opsdroid/image_size";
-    changelog = "https://github.com/opsdroid/image_size/releases/tag/${version}";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    mainProgram = "get-image-size";
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index f10eb18fcfba..cbea43fce52a 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -517,6 +517,7 @@ mapAliases {
   openccu-loom-types = throw "'openccu-loom-types' was removed because its content now ships inside 'openccu-loom-client'"; # added 2026-09-06
   opencensus-ext-azure = throw "'opencensus-ext-azure' was removed because it was broken and archived upstream."; # added 2026-10-30
   openslide = openslide-python; # added 2026-10-01;
+  opsdroid-get-image-size = throw "'opsdroid-get-image-size'' has been removed due to its only consumer 'opsdroid' no longer requiring it"; # Added 2026-12-12
   opsdroid_get_image_size = throw "'opsdroid_get_image_size' has been renamed to/replaced by 'opsdroid-get-image-size'"; # Converted to throw 2025-10-29
   orange3 = throw "'orange3' has been removed as it was unmaintained and depended on qt5 webengine"; # Added 2026-02-10
   orange-canvas-core = throw "'orange-canvas-core' has been removed as it was unmaintained and unused outside orange3"; # Added 2026-02-10
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dbdcd2a07b33..59c517a9b708 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13225,8 +13225,6 @@ self: super: with self; {
 
   opower = callPackage ../development/python-modules/opower { };
 
-  opsdroid-get-image-size = callPackage ../development/python-modules/opsdroid-get-image-size { };
-
   opt-einsum = callPackage ../development/python-modules/opt-einsum { };
 
   opt-einsum-fx = callPackage ../development/python-modules/opt-einsum-fx { };
