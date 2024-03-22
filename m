From: "Nathan Viets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arm-mango: init at 1.4.3
Date: Fri, 22 Mar 2024 00:26:25 +0000
Message-ID: <297883.patch.1d26a1c27194@nixpkgs.nixlore.dev>
In-Reply-To: <297883@nixpkgs.nixlore.dev>
References: <297883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297883/commits/1d26a1c27194f7b95ef1183601273ab2208500e1
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/arm-mango/default.nix      | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/arm-mango/default.nix

diff --git a/pkgs/development/python-modules/arm-mango/default.nix b/pkgs/development/python-modules/arm-mango/default.nix
new file mode 100644
index 000000000000..6534136619b1
--- /dev/null
+++ b/pkgs/development/python-modules/arm-mango/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, poetry-core
+, numpy
+, scipy
+, scikit-learn
+, tqdm
+, attrdict
+}:
+
+buildPythonPackage rec {
+  pname = "arm-mango";
+  version = "1.4.3";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "ARM-software";
+    repo = "mango";
+    rev = "v${version}";
+    sha256 = "sha256-OUtbU7GqXYhxqiWYasvBw4f0eOkbZP5sAVMxa3HXi0s=";
+  };
+
+  buildInputs = [ poetry-core ];
+
+  propagatedBuildInputs = [
+    numpy
+    scipy
+    scikit-learn
+    tqdm
+    attrdict
+  ];
+
+  importCheck = [ "mango" ];
+
+  meta = with lib; {
+    description = "parallel bayesian optimization over complex search spaces";
+    homepage = "https://github.com/ARM-software/mango";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ nviets ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3cc1a4a793e6..e8aaac848ba3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -741,6 +741,8 @@ self: super: with self; {
 
   ariadne = callPackage ../development/python-modules/ariadne { };
 
+  arm-mango = callPackage ../development/python-modules/arm-mango { };
+
   arpy = callPackage ../development/python-modules/arpy { };
 
   arnparse = callPackage ../development/python-modules/arnparse { };
