From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.types-greenlet: init at 3.1.0.20241221
Date: Thu, 06 Feb 2025 21:02:31 +0000
Message-ID: <379908.patch.12147fbbc666@nixpkgs.nixlore.dev>
In-Reply-To: <379908@nixpkgs.nixlore.dev>
References: <379908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379908/commits/12147fbbc666d918a3e1df36be396fca37946424
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-greenlet/default.nix | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/types-greenlet/default.nix

diff --git a/pkgs/development/python-modules/types-greenlet/default.nix b/pkgs/development/python-modules/types-greenlet/default.nix
new file mode 100644
index 000000000000..b5cf7e5d0a4a
--- /dev/null
+++ b/pkgs/development/python-modules/types-greenlet/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "types-greenlet";
+  version = "3.1.0.20241221";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "types_greenlet";
+    inherit version;
+    hash = "sha256-e89X9T4QNsmsuULqh793bDmZXmM1ekUCVB7r5dsLWJc=";
+  };
+
+  build-system = [ setuptools ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "greenlet-stubs" ];
+
+  meta = {
+    description = "Typing stubs for greenlet";
+    homepage = "https://github.com/python/typeshed";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7e557091f1da..02ffcd8ffbd2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17531,6 +17531,8 @@ self: super: with self; {
 
   types-futures = callPackage ../development/python-modules/types-futures { };
 
+  types-greenlet = callPackage ../development/python-modules/types-greenlet { };
+
   types-html5lib = callPackage ../development/python-modules/types-html5lib { };
 
   types-ipaddress = callPackage ../development/python-modules/types-ipaddress { };
