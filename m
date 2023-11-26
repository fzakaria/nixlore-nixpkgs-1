From: "Joshua Trees" <me@jtrees.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.durationpy: init at 0.7
Date: Sun, 26 Nov 2023 18:28:54 +0000
Message-ID: <270215.patch.a17ba7142854@nixpkgs.nixlore.dev>
In-Reply-To: <270215@nixpkgs.nixlore.dev>
References: <270215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270215/commits/a17ba7142854d6d6e291bd74865fcde1d6a94c77
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/durationpy/default.nix     | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/durationpy/default.nix

diff --git a/pkgs/development/python-modules/durationpy/default.nix b/pkgs/development/python-modules/durationpy/default.nix
new file mode 100644
index 000000000000..e32595fc19fb
--- /dev/null
+++ b/pkgs/development/python-modules/durationpy/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+}:
+
+buildPythonPackage rec {
+  pname = "durationpy";
+  version = "0.7";
+
+  src = fetchPypi {
+    inherit version pname;
+    hash = "sha256-hEfEPfTxoLQ05wwVo4139cm9FyhL/B/x1DDyM9UINzI=";
+  };
+
+  pythonImportsCheck = [ "durationpy" ];
+
+  meta = with lib; {
+    description = "Module for converting between datetime.timedelta and Go's Duration strings";
+    homepage = "https://github.com/icholy/durationpy";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 481a660c4f47..92b30bd92773 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3959,6 +3959,8 @@ self: super: with self; {
 
   duo-client = callPackage ../development/python-modules/duo-client { };
 
+  durationpy = callPackage ../development/python-modules/durationpy {  };
+
   durus = callPackage ../development/python-modules/durus {  };
 
   dvc = callPackage ../development/python-modules/dvc {  };
