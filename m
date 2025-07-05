From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.fastdotcom: init at 0.0.6
Date: Sat, 05 Jul 2025 05:46:56 +0000
Message-ID: <422613.patch.fa58891bba22@nixpkgs.nixlore.dev>
In-Reply-To: <422613@nixpkgs.nixlore.dev>
References: <422613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422613/commits/fa58891bba22f18128b95e1d4fb575acf245186f
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastdotcom/default.nix     | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastdotcom/default.nix

diff --git a/pkgs/development/python-modules/fastdotcom/default.nix b/pkgs/development/python-modules/fastdotcom/default.nix
new file mode 100644
index 000000000000..e242227ec45f
--- /dev/null
+++ b/pkgs/development/python-modules/fastdotcom/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  icmplib,
+  pythonOlder,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "fastdotcom";
+  version = "0.0.6";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    pname = "fastdotcom";
+    inherit version;
+    hash = "sha256-DAj5Bp8Vlg/NQSnz0yF/nHlIO7kStHlBABwvTWHVsIo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    icmplib
+    requests
+  ];
+
+  # Project has no tests
+  doCheck = false;
+  pythonImportsCheck = [ "fastdotcom" ];
+
+  meta = {
+    description = "Python API for testing internet speed on Fast.com";
+    homepage = "https://github.com/nkgilley/fast.com";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cc0a20cbed23..920d8a915782 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4922,6 +4922,8 @@ self: super: with self; {
 
   fastdiff = callPackage ../development/python-modules/fastdiff { };
 
+  fastdotcom = callPackage ../development/python-modules/fastdotcom { };
+
   fastdownload = callPackage ../development/python-modules/fastdownload { };
 
   fastdtw = callPackage ../development/python-modules/fastdtw { };
