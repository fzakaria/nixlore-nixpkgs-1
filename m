From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python.pkgs.unlzw3: init at 0.2.2
Date: Sat, 09 Dec 2023 21:37:58 +0000
Message-ID: <273204.patch.9fca00726a47@nixpkgs.nixlore.dev>
In-Reply-To: <273204@nixpkgs.nixlore.dev>
References: <273204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273204/commits/9fca00726a47bff78b1d4ba8cf6d63cd612a2247
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/unlzw3/default.nix         | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/unlzw3/default.nix

diff --git a/pkgs/development/python-modules/unlzw3/default.nix b/pkgs/development/python-modules/unlzw3/default.nix
new file mode 100644
index 000000000000..ee3b05b15ee6
--- /dev/null
+++ b/pkgs/development/python-modules/unlzw3/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pythonOlder
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "unlzw3";
+  version = "0.2.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-0DeptoI9GkVdbeHgJYr4wPXb9Aq6OxnMUURI542ncGI=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  meta = with lib; {
+    homepage = "https://pypi.org/project/unlzw3/";
+    license = licenses.mit;
+    description = "Pure Python decompression module for .Z files compressed using Unix compress utility";
+    maintainers = [ maintainers.gm6k ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a33be73fdec2..ec4a716edbcf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15477,6 +15477,8 @@ self: super: with self; {
 
   universal-silabs-flasher = callPackage ../development/python-modules/universal-silabs-flasher { };
 
+  unlzw3 = callPackage ../development/python-modules/unlzw3 { };
+
   unpaddedbase64 = callPackage ../development/python-modules/unpaddedbase64 { };
 
   unrardll = callPackage ../development/python-modules/unrardll { };
