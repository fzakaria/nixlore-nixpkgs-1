From: "twitchy0" <code@nitinpassa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankipandas: init at 0.3.15
Date: Thu, 18 Apr 2024 02:42:22 +0000
Message-ID: <304957.patch.bcbb86ec7a77@nixpkgs.nixlore.dev>
In-Reply-To: <304957@nixpkgs.nixlore.dev>
References: <304957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304957/commits/bcbb86ec7a77ee55c117418badd475db4d2ac95e
X-GitHub-Login: twitchy0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ankipandas/default.nix     | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/ankipandas/default.nix

diff --git a/pkgs/development/python-modules/ankipandas/default.nix b/pkgs/development/python-modules/ankipandas/default.nix
new file mode 100644
index 000000000000..8e560bbafeee
--- /dev/null
+++ b/pkgs/development/python-modules/ankipandas/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, numpy
+, pandas
+, colorlog
+, pytest
+, pytest-cov
+, randomfiletree
+}:
+
+buildPythonPackage rec {
+  pname = "ankipandas";
+  version = "0.3.15";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-31kkXytwUHeua6TBZMyfuvmQa9KNKcK/ielwDqNj37w=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    pandas
+    colorlog
+  ];
+
+  pythonImportsCheck = [ "ankipandas" ];
+
+  nativeCheckInputs = [ pytest pytest-cov randomfiletree ];
+  doCheck = true;
+  preCheck = ''
+  # Resolve OSError: [Errno 24] Too many open files: '/build/tmpr5xzzy53'
+  ulimit -n 2048
+  '';
+  checkPhase = ''
+    runHook preCheck
+    pytest
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    description = "Load your anki database as a pandas DataFrame with just one line of code";
+    homepage = "https://pypi.org/project/ankipandas/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ twitchy0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9054af524893..f11676c2b7f3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -571,6 +571,8 @@ self: super: with self; {
 
   anitopy = callPackage ../development/python-modules/anitopy { };
 
+  ankipandas = callPackage ../development/python-modules/ankipandas { };
+
   annexremote = callPackage ../development/python-modules/annexremote { };
 
   annotated-types = callPackage ../development/python-modules/annotated-types { };
