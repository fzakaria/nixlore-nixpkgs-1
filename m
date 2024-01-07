From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.mir-eval: rename from mir_eval
Date: Sun, 07 Jan 2024 11:07:56 +0000
Message-ID: <279334.patch.0e7499d40713@nixpkgs.nixlore.dev>
In-Reply-To: <279334@nixpkgs.nixlore.dev>
References: <279334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279334/commits/0e7499d40713e023b431271f5ad5c26e8d1adb3c
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mir-eval/default.nix       | 40 +++++++++++++++++++
 .../python-modules/mir_eval/default.nix       | 39 ------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 42 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/development/python-modules/mir-eval/default.nix
 delete mode 100644 pkgs/development/python-modules/mir_eval/default.nix

diff --git a/pkgs/development/python-modules/mir-eval/default.nix b/pkgs/development/python-modules/mir-eval/default.nix
new file mode 100644
index 000000000000..b06ce5960362
--- /dev/null
+++ b/pkgs/development/python-modules/mir-eval/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, future
+, six
+, numpy
+, scipy
+, matplotlib
+}:
+
+buildPythonPackage rec {
+  pname = "mir-eval";
+  version = "0.7";
+  format = "setuptools";
+
+  src = fetchPypi {
+    pname = "mir_eval";
+    inherit version;
+    hash = "sha256-4f66pXZsZadUXCoXCyQUkPR6mJhzcLHgZ0JCTF3r5l4=";
+  };
+
+  propagatedBuildInputs = [
+    future
+    six
+    numpy
+    scipy
+    matplotlib
+  ];
+
+  pythonImportsCheck = [
+    "mir_eval"
+  ];
+
+  meta = with lib; {
+    description = "Common metrics for common audio/music processing tasks";
+    homepage = "https://github.com/craffel/mir_eval";
+    license = licenses.mit;
+    maintainers = with maintainers; [ carlthome ];
+  };
+}
diff --git a/pkgs/development/python-modules/mir_eval/default.nix b/pkgs/development/python-modules/mir_eval/default.nix
deleted file mode 100644
index eaf4a9e4f535..000000000000
--- a/pkgs/development/python-modules/mir_eval/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, future
-, six
-, numpy
-, scipy
-, matplotlib
-}:
-
-buildPythonPackage rec {
-  pname = "mir_eval";
-  version = "0.7";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-4f66pXZsZadUXCoXCyQUkPR6mJhzcLHgZ0JCTF3r5l4=";
-  };
-
-  propagatedBuildInputs = [
-    future
-    six
-    numpy
-    scipy
-    matplotlib
-  ];
-
-  pythonImportsCheck = [
-    "mir_eval"
-  ];
-
-  meta = with lib; {
-    description = "Common metrics for common audio/music processing tasks";
-    homepage = "https://github.com/craffel/mir_eval";
-    license = licenses.mit;
-    maintainers = with maintainers; [ carlthome ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 55637f24f480..248f0a016ee4 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -257,6 +257,7 @@ mapAliases ({
   manticore = throw "manticore has been removed because its dependency wasm no longer builds and is unmaintained"; # added 2023-05-20
   markerlib = throw "markerlib has been removed because it's abandoned since 2013"; # added 2023-05-19
   memory_profiler = memory-profiler; # added 2023-10-09
+  mir_eval = mir-eval; # added 2024-01-07
   mistune_0_8 = throw "mistune_0_8 was removed because it was outdated and insecure"; # added 2022-08-12
   mistune_2_0 = mistune; # added 2022-08-12
   mox = throw "mox was removed because it is unmaintained"; # added 2023-02-21
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6036bfd2fd3d..f9d12e2dc40d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7036,7 +7036,7 @@ self: super: with self; {
 
   mip = callPackage ../development/python-modules/mip { };
 
-  mir_eval = callPackage ../development/python-modules/mir_eval { };
+  mir-eval = callPackage ../development/python-modules/mir-eval { };
 
   mirakuru = callPackage ../development/python-modules/mirakuru { };
 
