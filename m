From: "Ashley Ruglys" <ashley.ruglys@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.rfeed, python312Packages.rfeed: init at 1.1.1
Date: Mon, 27 May 2024 14:54:11 +0000
Message-ID: <315113.patch.2c9f6929847c@nixpkgs.nixlore.dev>
In-Reply-To: <315113@nixpkgs.nixlore.dev>
References: <315113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315113/commits/2c9f6929847cdee2056270db53d5258fe0417649
X-GitHub-Login: expenses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rfeed/default.nix          | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/rfeed/default.nix

diff --git a/pkgs/development/python-modules/rfeed/default.nix b/pkgs/development/python-modules/rfeed/default.nix
new file mode 100644
index 000000000000..3d1b6a08706c
--- /dev/null
+++ b/pkgs/development/python-modules/rfeed/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+}:
+buildPythonPackage rec {
+  pname = "rfeed";
+  version = "1.1.1";
+  pyproject = true;
+
+  build-system = [ setuptools ];
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-qpUG8oZrdPWjItOUoUpjwZpoJcLZR1X/GdRt0eJDSBk=";
+  };
+
+  pythonImportsCheck = [ "rfeed" ];
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail distutils.core setuptools
+  '';
+  meta = {
+    description = "Extensible RSS 2.0 Feed Generator written in Python.";
+    downloadPage = "https://github.com/egorsmkv/rfeed/releases";
+    homepage = "https://github.com/egorsmkv/rfeed";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9054af524893..74226a4f4cba 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13118,6 +13118,8 @@ self: super: with self; {
 
   rfcat = callPackage ../development/python-modules/rfcat { };
 
+  rfeed = callPackage ../development/python-modules/rfeed { };
+
   rflink = callPackage ../development/python-modules/rflink { };
 
   rich = callPackage ../development/python-modules/rich { };
