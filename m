From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pypicohsm: init at unstable-2024-06-19
Date: Sun, 08 Sep 2024 20:21:30 +0000
Message-ID: <340589.patch.c11d130eb7c4@nixpkgs.nixlore.dev>
In-Reply-To: <340589@nixpkgs.nixlore.dev>
References: <340589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340589/commits/c11d130eb7c4778ad3e742daf0ac1bf349efe1a9
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pypicohsm/default.nix      | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/pypicohsm/default.nix

diff --git a/pkgs/development/python-modules/pypicohsm/default.nix b/pkgs/development/python-modules/pypicohsm/default.nix
new file mode 100644
index 000000000000..0fd64783026b
--- /dev/null
+++ b/pkgs/development/python-modules/pypicohsm/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonPackage {
+  pname = "pypicohsm";
+  version = "unstable-2024-06-19";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "polhenarejos";
+    repo = "pypicohsm";
+    rev = "83cb202aa73ec3c8aab45e2c5abcd42e4582bd39";
+    hash = "sha256-glx0O70B+5UcMbjuK5MOHj2hPn9kqOP2v3pXPvXIIco=";
+  };
+
+  propagatedBuildInputs = (
+    with python3.pkgs;
+    [
+      cryptography
+      base58
+      pyusb
+      pyscard
+      pycvc
+    ]
+  );
+
+  pythonImportsCheck = [ "picohsm" ];
+
+  meta = {
+    description = "Pico HSM client for Python";
+    homepage = "https://github.com/polhenarejos/pypicohsm.git";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ oluceps ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 69122334bb16..f96c78943bab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9871,6 +9871,8 @@ self: super: with self; {
 
   pycvc = callPackage ../development/python-modules/pycvc { };
 
+  pypicohsm = callPackage ../development/python-modules/pypicohsm { };
+
   phpserialize = callPackage ../development/python-modules/phpserialize { };
 
   phunspell = callPackage ../development/python-modules/phunspell { };
