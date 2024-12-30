From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] amulet-map-editor: init at 0.10.37
Date: Mon, 30 Dec 2024 09:06:20 +0000
Message-ID: <356035.c2565211696@nixpkgs.nixlore.dev>
In-Reply-To: <356035@nixpkgs.nixlore.dev>
References: <356035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356035#issuecomment-2565211696
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not build with the new default numpy 2.x. Tried updating one of the packages but requires more work. Maybe just use `numpy_1` everywhere.
```diff
diff --git a/pkgs/development/python-modules/amulet-nbt/default.nix b/pkgs/development/python-modules/amulet-nbt/default.nix
index b5dd9de77247..ffdac00282b1 100644
--- a/pkgs/development/python-modules/amulet-nbt/default.nix
+++ b/pkgs/development/python-modules/amulet-nbt/default.nix
@@ -5,6 +5,8 @@
   pythonOlder,
 
   # build-system
+  cmake,
+  pybind11,
   setuptools,
   wheel,
   versioneer,
@@ -23,7 +25,7 @@
   nix-update-script,
 }:
 let
-  version = "2.1.3";
+  version = "4.0.0a10";
 in
 buildPythonPackage {
   pname = "amulet-nbt";
@@ -34,21 +36,28 @@ buildPythonPackage {
     owner = "Amulet-Team";
     repo = "Amulet-NBT";
     tag = version;
-    hash = "sha256-ucN/CFPYWEPPiqrK9v2VZ1l5s2jf0N0tNuxpYoTZQ4s=";
+    hash = "sha256-xTlgfSNTfU4zhqJwKJW226OSWOgVKwMAEgrL8VBUu68=";
   };
 
-  disabled = pythonOlder "3.9";
+  disabled = pythonOlder "3.11";
 
   postPatch = ''
-    # FIXME: Drop for 4.x
     substituteInPlace pyproject.toml \
-      --replace-fail 'versioneer-518' 'versioneer'
-
+      --replace-fail "pybind11[global]" "pybind11" \
+      --replace-fail '"amulet-compiler-target == 1.0",' ""
+    # FIXME: Drop for 4.x
     substituteInPlace setup.py \
       --replace-fail "versioneer.get_version()" "'${version}'"
   '';
 
+  dontUseCmakeConfigure = true;
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
   build-system = [
+    pybind11
     setuptools
     wheel
     cython
@@ -77,14 +86,6 @@ buildPythonPackage {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  # Source files interfere with tests :(
-  preCheck = ''
-    rm -r amulet_nbt
-  '';
-
-  # FIXME: Drop for 4.x, somehow it's just not implemented at all
-  disabledTestPaths = [ "tests/base_type_test.py" ];
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
```
