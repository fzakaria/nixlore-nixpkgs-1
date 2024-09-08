From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pycvc: init at 1.5.0
Date: Sun, 08 Sep 2024 20:21:29 +0000
Message-ID: <340589.patch.baef9b3e7606@nixpkgs.nixlore.dev>
In-Reply-To: <340589@nixpkgs.nixlore.dev>
References: <340589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340589/commits/baef9b3e7606c7a427f7d92067e8a4771f76a7c1
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycvc/default.nix          | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycvc/default.nix

diff --git a/pkgs/development/python-modules/pycvc/default.nix b/pkgs/development/python-modules/pycvc/default.nix
new file mode 100644
index 000000000000..d6ced91754ae
--- /dev/null
+++ b/pkgs/development/python-modules/pycvc/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  python3,
+  python3Packages,
+  fetchPypi,
+}:
+python3Packages.buildPythonPackage rec {
+  pname = "pycvc";
+  version = "1.5.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-ePm9EP+VgnB7EGe6DalmxOH+r3AY4gaihzYAJEnOyvI=";
+  };
+
+  propagatedBuildInputs = (with python3.pkgs; [ cryptography ]);
+
+  meta = {
+    description = "Card Verifiable Certificates (CVC) tools for Python";
+    homepage = "https://github.com/polhenarejos/pycvc";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ oluceps ];
+    mainProgram = "pycvc";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 25386df493ff..69122334bb16 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9869,6 +9869,8 @@ self: super: with self; {
 
   pypsrp = callPackage ../development/python-modules/pypsrp { };
 
+  pycvc = callPackage ../development/python-modules/pycvc { };
+
   phpserialize = callPackage ../development/python-modules/phpserialize { };
 
   phunspell = callPackage ../development/python-modules/phunspell { };
