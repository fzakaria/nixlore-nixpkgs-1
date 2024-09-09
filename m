From: "Litchi Pi" <litchi.pi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gpt4all-bindings: init at version 3.2.1
Date: Mon, 09 Sep 2024 08:40:16 +0000
Message-ID: <340717.patch.5d6bbe995115@nixpkgs.nixlore.dev>
In-Reply-To: <340717@nixpkgs.nixlore.dev>
References: <340717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340717/commits/5d6bbe99511507db53aa1f7310d247ca8bd26a46
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Litchi Pi <litchi.pi@proton.me>
---
 .../python-modules/gpt4all/default.nix        | 63 +++++++++++++++++++
 .../python-modules/gpt4all/setup_fixup.patch  | 20 ++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 3 files changed, 87 insertions(+)
 create mode 100644 pkgs/development/python-modules/gpt4all/default.nix
 create mode 100644 pkgs/development/python-modules/gpt4all/setup_fixup.patch

diff --git a/pkgs/development/python-modules/gpt4all/default.nix b/pkgs/development/python-modules/gpt4all/default.nix
new file mode 100644
index 000000000000..c88dd25dbe7b
--- /dev/null
+++ b/pkgs/development/python-modules/gpt4all/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  basepkg,
+  buildPythonPackage,
+  stdenv,
+  requests,
+  tqdm,
+  typing-extensions,
+  pythonOlder,
+  pytestCheckHook,
+  setuptools,
+}:
+let
+  gpt4all-backend = stdenv.mkDerivation {
+    pname = "gpt4all-backend";
+    inherit (basepkg)
+      src
+      version
+      cmakeFlags
+      nativeBuildInputs
+      buildInputs
+      ;
+
+    sourceRoot = "${basepkg.src.name}/gpt4all-backend";
+    installPhase = ''
+      cp -r ./ $out
+    '';
+  };
+in
+buildPythonPackage {
+  pname = "gpt4all";
+  inherit (basepkg) src version;
+  sourceRoot = "${basepkg.src.name}/gpt4all-bindings/python";
+  pyproject = true;
+
+  patches = [ ./setup_fixup.patch ];
+  disabled = pythonOlder "3.8";
+
+  propagatedBuildInputs = [
+    requests
+    tqdm
+  ] ++ lib.optionals (pythonOlder "3.11") [ typing-extensions ];
+
+  build-system = [ setuptools ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'SRC_CLIB_DIRECTORY = ' 'SRC_CLIB_DIRECTORY = "${gpt4all-backend}" #' \
+      --replace-fail 'SRC_CLIB_BUILD_DIRECTORY = ' 'SRC_CLIB_BUILD_DIRECTORY = "${gpt4all-backend}/" #' \
+      --replace-fail 'DEST_CLIB_BUILD_DIRECTORY = ' 'DEST_CLIB_BUILD_DIRECTORY = os.path.join(DEST_CLIB_DIRECTORY, "build") #'
+  '';
+
+  # Python tests are disabled as all of them requires internet connection in order to download LLM models
+
+  pythonImportsCheck = [ "gpt4all" ];
+
+  meta = with lib; {
+    description = "Run Local LLMs on Any Device.";
+    maintainers = with maintainers; [ litchipi ];
+    license = with licenses; [ mit ];
+    homepage = "https://www.nomic.ai/gpt4all";
+  };
+}
diff --git a/pkgs/development/python-modules/gpt4all/setup_fixup.patch b/pkgs/development/python-modules/gpt4all/setup_fixup.patch
new file mode 100644
index 000000000000..14419db19f89
--- /dev/null
+++ b/pkgs/development/python-modules/gpt4all/setup_fixup.patch
@@ -0,0 +1,20 @@
+diff --git a/setup.py b/setup.py
+index e96f58405fe3..d33b80a7fd0a 100644
+--- a/setup.py
++++ b/setup.py
+@@ -43,11 +43,15 @@ def copy_prebuilt_C_lib(src_dir, dest_dir, dest_build_dir):
+             s = os.path.join(dirpath, item)
+             if item.endswith(".h"):
+                 d = os.path.join(dest_dir, item)
++                if os.path.isfile(d):
++                    continue
+                 shutil.copy2(s, d)
+                 files_copied += 1
+             if item.endswith(lib_ext) or item.endswith('.metallib'):
+                 s = os.path.join(dirpath, item)
+                 d = os.path.join(dest_build_dir, item)
++                if os.path.isfile(d):
++                    continue
+                 shutil.copy2(s, d)
+                 files_copied += 1
+     
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fb1c6cdddf59..8802844c033d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5298,6 +5298,10 @@ self: super: with self; {
 
   gpt-2-simple = callPackage ../development/python-modules/gpt-2-simple { };
 
+  gpt4all = callPackage ../development/python-modules/gpt4all {
+    basepkg = if pkgs.config.cudaSupport then pkgs.gpt4all-cuda else pkgs.gpt4all;
+  };
+
   gptcache = callPackage ../development/python-modules/gptcache { };
 
   gql = callPackage ../development/python-modules/gql { };
