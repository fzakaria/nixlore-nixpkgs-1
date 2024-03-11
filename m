From: "Florian Agbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyft232: init at 0.9
Date: Mon, 11 Mar 2024 05:45:42 +0000
Message-ID: <294913.patch.fb91078b8095@nixpkgs.nixlore.dev>
In-Reply-To: <294913@nixpkgs.nixlore.dev>
References: <294913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294913/commits/fb91078b8095e5558a9704fce44545431467d519
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyft232/default.nix        | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyft232/default.nix

diff --git a/pkgs/development/python-modules/pyft232/default.nix b/pkgs/development/python-modules/pyft232/default.nix
new file mode 100644
index 000000000000..0afa4c5808a0
--- /dev/null
+++ b/pkgs/development/python-modules/pyft232/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pyserial
+, pyusb
+}:
+
+buildPythonPackage rec {
+  pname = "pyft232";
+  version = "0.9";
+
+  src = fetchFromGitHub {
+    owner = "lsgunth";
+    repo = "${pname}";
+    rev = "v${version}";
+    hash = "sha256-t9CKTZCUro9Fn7k3WwCZVoH8VS3KZrpu9WSXEN6sPl0=";
+  };
+
+  propagatedBuildInputs = [
+    pyserial
+    pyusb
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Python bindings to d2xx and libftdi to access FT232 chips with the same interface as pyserial";
+    homepage = "https://github.com/lsgunth/pyft232";
+    license = licenses.lgpl21;
+    maintainers = with maintainers; [ fsagbuya ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 35757d65166e..c94340cbfd5c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10703,6 +10703,8 @@ self: super: with self; {
 
   pyfronius = callPackage ../development/python-modules/pyfronius { };
 
+  pyft232 = callPackage ../development/python-modules/pyft232 { };
+
   pyftdi = callPackage ../development/python-modules/pyftdi { };
 
   pyftgl = callPackage ../development/python-modules/pyftgl { };
