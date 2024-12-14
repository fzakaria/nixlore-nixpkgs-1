From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] python3Packages.rootutils: init at 1.0.7
Date: Sat, 14 Dec 2024 08:52:46 +0000
Message-ID: <365139.patch.b908f9082519@nixpkgs.nixlore.dev>
In-Reply-To: <365139@nixpkgs.nixlore.dev>
References: <365139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365139/commits/b908f9082519a3cfb43bcebec0a68e37b148550d
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rootutils/default.nix      | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/rootutils/default.nix

diff --git a/pkgs/development/python-modules/rootutils/default.nix b/pkgs/development/python-modules/rootutils/default.nix
new file mode 100644
index 000000000000..fb32b97be992
--- /dev/null
+++ b/pkgs/development/python-modules/rootutils/default.nix
@@ -0,0 +1,30 @@
+{
+  fetchFromGitHub,
+  lib,
+  buildPythonPackage,
+  # Dependencies
+  python-dotenv,
+}:
+buildPythonPackage rec {
+  pname = "rootutils";
+  version = "1.0.7";
+  src = fetchFromGitHub {
+    owner = "ashleve";
+    repo = "rootutils";
+    tag = "v${version}";
+    hash = "sha256-MY6kYB3IhMvyLCVVC2kdpMvbwKY4XyTfq9cXxbqbnPI=";
+  };
+
+  propagatedBuildInputs = [
+    python-dotenv
+  ];
+
+  pythonImportsCheck = [ "rootutils" ];
+
+  meta = {
+    maintainers = with lib.maintainers; [ xddxdd ];
+    description = "Simple python package to solve all your problems with pythonpath, work dir, file paths, module imports and environment variables";
+    homepage = "https://pypi.org/project/rootutils/";
+    license = with lib.licenses; [ mit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cf9e9a43204f..148bd0a9c282 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14147,6 +14147,8 @@ self: super: with self; {
 
   roonapi = callPackage ../development/python-modules/roonapi { };
 
+  rootutils = callPackage ../development/python-modules/rootutils { };
+
   rope = callPackage ../development/python-modules/rope { };
 
   ropgadget = callPackage ../development/python-modules/ropgadget { };
