From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jsonnet: move build logic out of python-packages.nix
Date: Sun, 13 Jul 2025 15:26:35 +0000
Message-ID: <424845.patch.a7e40578cd1a@nixpkgs.nixlore.dev>
In-Reply-To: <424845@nixpkgs.nixlore.dev>
References: <424845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424845/commits/a7e40578cd1a8eff045d3f47df32cf2aeb0504ce
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jsonnet/default.nix        | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  5 +---
 2 files changed, 24 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/jsonnet/default.nix

diff --git a/pkgs/development/python-modules/jsonnet/default.nix b/pkgs/development/python-modules/jsonnet/default.nix
new file mode 100644
index 000000000000..66ffe5975aab
--- /dev/null
+++ b/pkgs/development/python-modules/jsonnet/default.nix
@@ -0,0 +1,23 @@
+{
+  pkgs,
+  buildPythonPackage,
+  setuptools,
+}:
+
+buildPythonPackage {
+  inherit (pkgs.jsonnet) pname version src;
+  pyproject = true;
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "_jsonnet" ];
+
+  meta = {
+    inherit (pkgs.jsonnet.meta)
+      description
+      maintainers
+      license
+      homepage
+      ;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cf93e5bab6b4..4ca24f0efa30 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7394,10 +7394,7 @@ self: super: with self; {
 
   jsonmerge = callPackage ../development/python-modules/jsonmerge { };
 
-  jsonnet = buildPythonPackage {
-    inherit (pkgs.jsonnet) name src;
-    format = "setuptools";
-  };
+  jsonnet = callPackage ../development/python-modules/jsonnet { };
 
   jsonpatch = callPackage ../development/python-modules/jsonpatch { };
 
