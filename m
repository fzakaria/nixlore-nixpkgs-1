From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prefect: make ui file writeable
Date: Tue, 04 Mar 2025 01:56:05 +0000
Message-ID: <386895.patch.d088405bd7f2@nixpkgs.nixlore.dev>
In-Reply-To: <386895@nixpkgs.nixlore.dev>
References: <386895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386895/commits/d088405bd7f263e9b4ed3df7978700d50685b50f
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

prefect: add wrapper for dependencies
---
 .../make_ui_files_writeable_on_startup.patch  | 42 +++++++++++++++++++
 pkgs/by-name/pr/prefect/package.nix           | 10 +++++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/pr/prefect/make_ui_files_writeable_on_startup.patch

diff --git a/pkgs/by-name/pr/prefect/make_ui_files_writeable_on_startup.patch b/pkgs/by-name/pr/prefect/make_ui_files_writeable_on_startup.patch
new file mode 100644
index 000000000000..279c2fa88118
--- /dev/null
+++ b/pkgs/by-name/pr/prefect/make_ui_files_writeable_on_startup.patch
@@ -0,0 +1,42 @@
+From a97d5f501ff3125d96e6c64dfa498ca1a598a4bd Mon Sep 17 00:00:00 2001
+From: happysalada <raphael@megzari.com>
+Date: Sun, 2 Mar 2025 08:30:36 -0500
+Subject: [PATCH] feat: ensure ui files are writeable On startup prefect copies
+ over files from the ui into the ui directory. If for any reason the ui files
+ were not writeable, the whole setup will fail. This PR ensures that the
+ copied files are writeable. To give a bit more context, I am currently
+ packaging Prefect for nixos. Nix having a little bit of a strict build
+ system, makes sure that the built package has only read-only files. this is
+ to ensure the build is deterministic. I understand that this might appear as
+ a detail related to nix build system only. I can patch the source when
+ building the nix package, but I thought I would try to contribute the patch.
+ No hard feelings if you are not interested in this patch. Thank you for
+ developping prefect!
+
+fix formatting
+---
+ src/prefect/server/api/server.py | 6 ++++++
+ 1 file changed, 6 insertions(+)
+
+diff --git a/src/prefect/server/api/server.py b/src/prefect/server/api/server.py
+index e5b64d527..ac64616ef 100644
+--- a/src/prefect/server/api/server.py
++++ b/src/prefect/server/api/server.py
+@@ -250,8 +250,14 @@ def copy_directory(directory: str, path: str) -> None:
+             if os.path.exists(destination):
+                 shutil.rmtree(destination)
+             shutil.copytree(source, destination, symlinks=True)
++            # ensure copied files are writeable
++            for root, dirs, files in os.walk(destination):
++                for f in files:
++                    os.chmod(os.path.join(root, f), 0o600)
+         else:
+             shutil.copy2(source, destination)
++            # Ensure copied file is writeable
++            os.chmod(destination, 0o600)
+ 
+ 
+ async def custom_internal_exception_handler(
+-- 
+2.48.1
+
diff --git a/pkgs/by-name/pr/prefect/package.nix b/pkgs/by-name/pr/prefect/package.nix
index 52c734533609..bc2fb162487a 100644
--- a/pkgs/by-name/pr/prefect/package.nix
+++ b/pkgs/by-name/pr/prefect/package.nix
@@ -18,6 +18,10 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-4kwGrKvDihBi6Gcvcf6ophNI6GGd+M4qR0nnu/AUK1Q=";
   };
 
+  patches = [
+    ./make_ui_files_writeable_on_startup.patch
+  ];
+
   pythonRelaxDeps = [
     "websockets"
   ];
@@ -147,6 +151,12 @@ python3Packages.buildPythonApplication rec {
     ];
   };
 
+  makeWrapperArgs = [
+    # Add the installed directories to the python path so the worker can find them
+    "--prefix PYTHONPATH : ${python3Packages.makePythonPath dependencies}"
+    "--prefix PYTHONPATH : $out/${python3Packages.python.sitePackages}"
+  ];
+
   # Tests are not included in the pypi source
   doCheck = false;
   # nativeCheckInputs = (
