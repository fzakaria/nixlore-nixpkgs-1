From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.textstat: init at 0.7.3
Date: Wed, 13 Mar 2024 11:10:56 +0000
Message-ID: <295583.patch.c555cc7b720f@nixpkgs.nixlore.dev>
In-Reply-To: <295583@nixpkgs.nixlore.dev>
References: <295583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295583/commits/c555cc7b720f508e257d65d96b82d72d7389b581
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/textstat/default.nix       | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/textstat/default.nix

diff --git a/pkgs/development/python-modules/textstat/default.nix b/pkgs/development/python-modules/textstat/default.nix
new file mode 100644
index 000000000000..45ec3663fe3b
--- /dev/null
+++ b/pkgs/development/python-modules/textstat/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, setuptools
+, pyphen
+}:
+
+buildPythonPackage rec {
+  version = "0.7.3";
+  pname = "textstat";
+  disabled = pythonOlder "3.6";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-YLY8+JSfRbuztCBeRBG7wc1m30wIrvElRYEcfm4k8BE=";
+  };
+
+  propagatedBuildInputs = [
+    setuptools
+    pyphen
+  ];
+
+  pythonImportsCheck = [
+    "textstat"
+  ];
+
+  meta = with lib; {
+    description = "Python package to calculate readability statistics of a text object";
+    homepage = "https://textstat.org";
+    license = licenses.mit;
+    maintainers = with maintainers; [ aleksana ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2414c319dbd2..b0e8f2b8f41e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14600,6 +14600,8 @@ self: super: with self; {
 
   textparser = callPackage ../development/python-modules/textparser { };
 
+  textstat = callPackage ../development/python-modules/textstat { };
+
   textual = callPackage ../development/python-modules/textual { };
 
   textual-dev = callPackage ../development/python-modules/textual-dev { };
