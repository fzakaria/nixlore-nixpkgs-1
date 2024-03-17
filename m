From: "Max Kochurov" <maxim.v.kochurov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pymc-marketing: init at 0.4.2
Date: Sun, 17 Mar 2024 16:05:37 +0000
Message-ID: <296688.patch.b571ab1325ec@nixpkgs.nixlore.dev>
In-Reply-To: <296688@nixpkgs.nixlore.dev>
References: <296688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296688/commits/b571ab1325ecc8ac4659eca0d17db2d95de83178
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymc-marketing/default.nix | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymc-marketing/default.nix

diff --git a/pkgs/development/python-modules/pymc-marketing/default.nix b/pkgs/development/python-modules/pymc-marketing/default.nix
new file mode 100644
index 000000000000..45d723a21041
--- /dev/null
+++ b/pkgs/development/python-modules/pymc-marketing/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, setuptools
+, wheel
+, arviz
+, matplotlib
+, numpy
+, pandas
+, pymc
+, scikit-learn
+, seaborn
+, xarray
+, xarray-einstats
+}:
+
+buildPythonPackage rec {
+  pname = "pymc-marketing";
+  version = "0.4.2";
+  pyproject = true;
+  disabled = pythonOlder "3.9";
+  src = fetchFromGitHub {
+    owner = "pymc-labs";
+    repo = "pymc-marketing";
+    rev = "refs/tags/${version}";
+    hash = "sha256-azG8CughCJPfURlpkcH+YwLdtQ9Lmq3Al2xXOjH1iS8=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  propagatedBuildInputs = [
+    arviz
+    matplotlib
+    numpy
+    pandas
+    pymc
+    scikit-learn
+    seaborn
+    xarray
+    xarray-einstats
+  ];
+
+  pythonImportsCheck = [ "pymc_marketing" ];
+
+  meta = with lib; {
+    description = "Bayesian marketing toolbox in PyMC. Media Mix (MMM), customer lifetime value (CLV), buy-till-you-die (BTYD) models and more";
+    homepage = "https://github.com/pymc-labs/pymc-marketing";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ferrine ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b7d9d70733a..15dbc5b7aa9f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11033,6 +11033,8 @@ self: super: with self; {
 
   pymc = callPackage ../development/python-modules/pymc { };
 
+  pymc-marketing = callPackage ../development/python-modules/pymc-marketing { };
+
   pymdstat = callPackage ../development/python-modules/pymdstat { };
 
   pymdown-extensions = callPackage ../development/python-modules/pymdown-extensions { };
