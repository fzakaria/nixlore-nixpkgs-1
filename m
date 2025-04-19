From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nile: migrate to pkgs/by-name
Date: Sat, 19 Apr 2025 21:58:44 +0000
Message-ID: <400187.patch.9a111f3bf704@nixpkgs.nixlore.dev>
In-Reply-To: <400187@nixpkgs.nixlore.dev>
References: <400187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400187/commits/9a111f3bf704ebf39eade5325aa49214fdd6bfe2
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nile/package.nix | 57 ++++++++++++++++++++++++++++
 pkgs/games/nile/default.nix      | 65 --------------------------------
 pkgs/top-level/all-packages.nix  |  2 -
 3 files changed, 57 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/ni/nile/package.nix
 delete mode 100644 pkgs/games/nile/default.nix

diff --git a/pkgs/by-name/ni/nile/package.nix b/pkgs/by-name/ni/nile/package.nix
new file mode 100644
index 000000000000..9362ace93a0d
--- /dev/null
+++ b/pkgs/by-name/ni/nile/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  gitUpdater,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+let
+  version = "1.1.2";
+in
+python3Packages.buildPythonApplication {
+  pname = "nile";
+  inherit version;
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "imLinguin";
+    repo = "nile";
+    rev = "v${version}";
+    hash = "sha256-/C4b8wPKWHGgiheuAN7AvU+KcD5aj5i6KzgFSdTIkNI=";
+  };
+
+  disabled = python3Packages.pythonOlder "3.8";
+
+  propagatedBuildInputs = with python3Packages; [
+    setuptools
+    requests
+    protobuf
+    pycryptodome
+    zstandard
+    json5
+    platformdirs
+  ];
+
+  pyprojectAppendix = ''
+    [tool.setuptools.packages.find]
+    include = ["nile*"]
+  '';
+
+  postPatch = ''
+    echo "$pyprojectAppendix" >> pyproject.toml
+  '';
+
+  pythonImportsCheck = [ "nile" ];
+
+  meta = with lib; {
+    description = "Unofficial Amazon Games client";
+    mainProgram = "nile";
+    homepage = "https://github.com/imLinguin/nile";
+    license = with licenses; [ gpl3 ];
+    maintainers = with maintainers; [ aidalgol ];
+  };
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+}
diff --git a/pkgs/games/nile/default.nix b/pkgs/games/nile/default.nix
deleted file mode 100644
index aa24289ba070..000000000000
--- a/pkgs/games/nile/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  gitUpdater,
-  buildPythonApplication,
-  fetchFromGitHub,
-  pythonOlder,
-  setuptools,
-  requests,
-  protobuf,
-  pycryptodome,
-  zstandard,
-  json5,
-  platformdirs,
-}:
-
-let
-  version = "1.1.2";
-in
-buildPythonApplication {
-  pname = "nile";
-  inherit version;
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "imLinguin";
-    repo = "nile";
-    rev = "v${version}";
-    hash = "sha256-/C4b8wPKWHGgiheuAN7AvU+KcD5aj5i6KzgFSdTIkNI=";
-  };
-
-  disabled = pythonOlder "3.8";
-
-  propagatedBuildInputs = [
-    setuptools
-    requests
-    protobuf
-    pycryptodome
-    zstandard
-    json5
-    platformdirs
-  ];
-
-  pyprojectAppendix = ''
-    [tool.setuptools.packages.find]
-    include = ["nile*"]
-  '';
-
-  postPatch = ''
-    echo "$pyprojectAppendix" >> pyproject.toml
-  '';
-
-  pythonImportsCheck = [ "nile" ];
-
-  meta = with lib; {
-    description = "Unofficial Amazon Games client";
-    mainProgram = "nile";
-    homepage = "https://github.com/imLinguin/nile";
-    license = with licenses; [ gpl3 ];
-    maintainers = with maintainers; [ aidalgol ];
-  };
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8b87df10003c..6da35dd1f4a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17396,8 +17396,6 @@ with pkgs;
 
   nethack-x11 = callPackage ../games/nethack { x11Mode = true; };
 
-  nile = python3Packages.callPackage ../games/nile { };
-
   npush = callPackage ../games/npush { };
   run-npush = callPackage ../games/npush/run.nix { };
 
