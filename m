From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/45] python3Packages.dfdatetime: init at 20240330
Date: Mon, 29 Apr 2024 12:59:23 +0000
Message-ID: <307751.patch.defa80bc9e60@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/defa80bc9e60d95939a53f582a3a7f37a1f427b7
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dfdatetime/default.nix     | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/dfdatetime/default.nix

diff --git a/pkgs/development/python-modules/dfdatetime/default.nix b/pkgs/development/python-modules/dfdatetime/default.nix
new file mode 100644
index 000000000000..480d30621e66
--- /dev/null
+++ b/pkgs/development/python-modules/dfdatetime/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  setuptools,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "dfdatetime";
+  version = "20240330";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-vRKhR+/pPLWhzo5s1sXK/oOIu+HZmjEgZflICnXsiJ0=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.8";
+
+  pythonImportsCheck = [ pname ];
+
+  meta = with lib; {
+    changelog = "https://github.com/log2timeline/dfdatetime/releases/tag/${version}";
+    description = "dfDateTime, or Digital Forensics date and time, provides date and time objects to preserve accuracy and precision.";
+    homepage = "https://github.com/log2timeline/dfdatetime";
+    downloadPage = "https://github.com/log2timeline/dfdatetime/releases";
+    license = licenses.asl20;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62d25d96da2d..7d96ffb7ac24 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2964,6 +2964,8 @@ self: super: with self; {
 
   devtools = callPackage ../development/python-modules/devtools { };
 
+  dfdatetime = callPackage ../development/python-modules/dfdatetime { };
+
   dfdiskcache = callPackage ../development/python-modules/dfdiskcache { };
 
   diagrams = callPackage ../development/python-modules/diagrams { };
