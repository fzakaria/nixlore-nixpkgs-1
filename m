From: "PapayaJackal" <145766029+PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.asonic: init at 2.0.0
Date: Wed, 20 Nov 2024 15:13:12 +0000
Message-ID: <357578.patch.ac4bda350c45@nixpkgs.nixlore.dev>
In-Reply-To: <357578@nixpkgs.nixlore.dev>
References: <357578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357578/commits/ac4bda350c451782c89aab64cc3cb01004ca238c
X-GitHub-Login: PapayaJackal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asonic/default.nix         | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/asonic/default.nix

diff --git a/pkgs/development/python-modules/asonic/default.nix b/pkgs/development/python-modules/asonic/default.nix
new file mode 100644
index 000000000000..6775a719c3a8
--- /dev/null
+++ b/pkgs/development/python-modules/asonic/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "asonic";
+  version = "2.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-cw9Pk4DQBH48RA3d0C63k2V2hsiQqNx1bQI3r0nhki8=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "asonic" ];
+
+  meta = {
+    description = "Async Python Client for the Sonic Search Engine";
+    homepage = "https://github.com/moshe/asonic";
+    changelog = "https://github.com/moshe/asonic/releases/tag/v${version}";
+    license = with lib.licenses; [ mpl20 ];
+    maintainers = with lib.maintainers; [ PapayaJackal ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 95ba57162dae..c1f60a20d126 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -858,6 +858,8 @@ self: super: with self; {
 
   asn1tools = callPackage ../development/python-modules/asn1tools { };
 
+  asonic = callPackage ../development/python-modules/asonic { };
+
   aspectlib = callPackage ../development/python-modules/aspectlib { };
 
   aspell-python = callPackage ../development/python-modules/aspell-python { };
