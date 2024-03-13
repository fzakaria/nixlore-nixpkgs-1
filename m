From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.python-lorem: init at 1.3.0.post1
Date: Wed, 13 Mar 2024 11:10:55 +0000
Message-ID: <295583.patch.66d8157ad165@nixpkgs.nixlore.dev>
In-Reply-To: <295583@nixpkgs.nixlore.dev>
References: <295583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295583/commits/66d8157ad165cafc6b9c98348073579f01bce065
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-lorem/default.nix   | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-lorem/default.nix

diff --git a/pkgs/development/python-modules/python-lorem/default.nix b/pkgs/development/python-modules/python-lorem/default.nix
new file mode 100644
index 000000000000..c1c6f5def5b7
--- /dev/null
+++ b/pkgs/development/python-modules/python-lorem/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, setuptools
+}:
+
+buildPythonPackage rec {
+  version = "1.3.0.post1";
+  pname = "python-lorem";
+  disabled = pythonOlder "3.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-aokLCuQq6iHpC90MLCcIQxeEArPyx1o6RU1224xZdxY=";
+  };
+
+  buildInputs = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "lorem"
+  ];
+
+  meta = with lib; {
+    description = "Pythonic lorem ipsum generator";
+    homepage = "https://github.com/JarryShaw/lorem";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ aleksana ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0deb8daeb7c..2414c319dbd2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8718,6 +8718,8 @@ self: super: with self; {
 
   nxt-python = callPackage ../development/python-modules/nxt-python { };
 
+  python-lorem = callPackage ../development/python-modules/python-lorem { };
+
   python-ndn = callPackage ../development/python-modules/python-ndn { };
 
   python-nvd3 = callPackage ../development/python-modules/python-nvd3 { };
