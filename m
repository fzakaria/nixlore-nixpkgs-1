From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.zpp, zpp: init at 1.1.0
Date: Sat, 28 Sep 2024 00:16:16 +0000
Message-ID: <344977.patch.252fdee4440d@nixpkgs.nixlore.dev>
In-Reply-To: <344977@nixpkgs.nixlore.dev>
References: <344977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344977/commits/252fdee4440dd12cd2956c3d0831afa9b99a9c8d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zp/zpp/package.nix               |  3 ++
 .../python-modules/zpp/default.nix            | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/zp/zpp/package.nix
 create mode 100644 pkgs/development/python-modules/zpp/default.nix

diff --git a/pkgs/by-name/zp/zpp/package.nix b/pkgs/by-name/zp/zpp/package.nix
new file mode 100644
index 000000000000..abf58bc12fca
--- /dev/null
+++ b/pkgs/by-name/zp/zpp/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.zpp
diff --git a/pkgs/development/python-modules/zpp/default.nix b/pkgs/development/python-modules/zpp/default.nix
new file mode 100644
index 000000000000..c30a60fa6466
--- /dev/null
+++ b/pkgs/development/python-modules/zpp/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  testers,
+  zpp,
+}:
+buildPythonPackage rec {
+  pname = "zpp";
+  version = "1.1.0";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jbigot";
+    repo = "zpp";
+    rev = "refs/tags/${version}";
+    hash = "sha256-Jvh80TfOonZ57lb+4PulVOUKi9Y74nplIcrPzlUPw3M=";
+  };
+
+  build-system = [ setuptools ];
+
+  passthru = {
+    tests.version = testers.testVersion { package = zpp; };
+  };
+
+  meta = {
+    description = "The 'Z' pre-processor, the last preprocessor you'll ever need";
+    homepage = "https://github.com/jbigot/zpp";
+    license = lib.licenses.mit;
+    mainProgram = "zpp";
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f4c18055d16..1a3266991c1e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17902,6 +17902,8 @@ self: super: with self; {
     inherit (pkgs) zopfli;
   };
 
+  zpp = callPackage ../development/python-modules/zpp { };
+
   zstandard = callPackage ../development/python-modules/zstandard { };
 
   zstd = callPackage ../development/python-modules/zstd {
