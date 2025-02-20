From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.tcxfile: init at 1.0.1
Date: Thu, 20 Feb 2025 04:22:57 +0000
Message-ID: <383553.patch.7add1e099998@nixpkgs.nixlore.dev>
In-Reply-To: <383553@nixpkgs.nixlore.dev>
References: <383553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383553/commits/7add1e099998641ea02b013573a2a2c6524dba16
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/tcxfile/default.nix        | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/tcxfile/default.nix

diff --git a/pkgs/development/python-modules/tcxfile/default.nix b/pkgs/development/python-modules/tcxfile/default.nix
new file mode 100644
index 000000000000..2ece880dd4cb
--- /dev/null
+++ b/pkgs/development/python-modules/tcxfile/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  python-dateutil,
+}:
+
+buildPythonPackage rec {
+  pname = "tcxfile";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tcgoetz";
+    repo = "tcx";
+    tag = version;
+    hash = "sha256-d1KSeLlaoyXFU8v+8cKu1+2dU2ywvpWqsHBddo/aBC4=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    python-dateutil
+  ];
+
+  # cannot run built in tests as they lack data files
+
+  pythonImportsCheck = [ "tcxfile" ];
+
+  meta = {
+    description = "Python library to read and write Tcx files";
+    license = lib.licenses.gpl2Only;
+    homepage = "https://github.com/tcgoetz/tcx";
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0bf1c29005c1..9662478b2317 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16099,6 +16099,8 @@ self: super: with self; {
 
   tcolorpy = callPackage ../development/python-modules/tcolorpy { };
 
+  tcxfile = callPackage ../development/python-modules/tcxfile { };
+
   tcxparser = callPackage ../development/python-modules/tcxparser { };
 
   tcxreader = callPackage ../development/python-modules/tcxreader { };
