From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.py3amf: init at 0.8.11
Date: Fri, 27 Jun 2025 06:04:53 +0000
Message-ID: <420437.patch.728e634a6941@nixpkgs.nixlore.dev>
In-Reply-To: <420437@nixpkgs.nixlore.dev>
References: <420437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420437/commits/728e634a6941d6d39c7beacfcc3738792329accc
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py3amf/default.nix         | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/py3amf/default.nix

diff --git a/pkgs/development/python-modules/py3amf/default.nix b/pkgs/development/python-modules/py3amf/default.nix
new file mode 100644
index 000000000000..725f4ca951e1
--- /dev/null
+++ b/pkgs/development/python-modules/py3amf/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  setuptools,
+  fetchFromGitHub,
+  defusedxml,
+}:
+
+buildPythonPackage rec {
+  pname = "py3amf";
+  version = "0.8.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "StdCarrot";
+    repo = "Py3AMF";
+    tag = "v${version}";
+    hash = "sha256-9zuHh5+ggIjv1LcjpBNHy2yh09KsFpxUdGrtKGm94Zg=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    defusedxml
+  ];
+
+  pythonImportsCheck = [
+    "pyamf"
+  ];
+
+  meta = {
+    description = "Action Message Format (AMF) support for Python 3";
+    homepage = "https://github.com/StdCarrot/Py3AMF";
+    changelog = "https://github.com/StdCarrot/Py3AMF/blob/${src.rev}/CHANGES.txt";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ zhaofengli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ca60c4469a9..aa01cb5e833d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12107,6 +12107,8 @@ self: super: with self; {
 
   py2vega = callPackage ../development/python-modules/py2vega { };
 
+  py3amf = callPackage ../development/python-modules/py3amf { };
+
   py3buddy = callPackage ../development/python-modules/py3buddy { };
 
   py3dns = callPackage ../development/python-modules/py3dns { };
