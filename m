From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.beancount_payeeverif: init at 1.0.2
Date: Mon, 23 Sep 2024 23:46:05 +0000
Message-ID: <344088.patch.73a3661dcfd0@nixpkgs.nixlore.dev>
In-Reply-To: <344088@nixpkgs.nixlore.dev>
References: <344088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344088/commits/73a3661dcfd0d42dc500badd4fa2d8fd4c9aface
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 .../beancount_payeeverif/default.nix          | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/beancount_payeeverif/default.nix

diff --git a/pkgs/development/python-modules/beancount_payeeverif/default.nix b/pkgs/development/python-modules/beancount_payeeverif/default.nix
new file mode 100644
index 000000000000..cc701149b555
--- /dev/null
+++ b/pkgs/development/python-modules/beancount_payeeverif/default.nix
@@ -0,0 +1,56 @@
+{ lib, buildPythonPackage, fetchPypi, isPy3k
+, setuptools-scm
+, beancount
+, pytestCheckHook, sh
+}:
+
+buildPythonPackage rec {
+  version = "1.0.2";
+  pname = "beancount_payeeverif";
+
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "03gf07797nbx4f6khapmkjz1mgbhsiqv0pmrzkicd2qyaba65mwk";
+  };
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    beancount
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    sh
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/siriobalmelli/beancount_payeeverif";
+    description = "Payee verification plugin for Beancount";
+    longDescription = ''
+      beancount_payeeverif is the "payee verification" plugin for beancount,
+      fulfilling the following functions:
+
+      Every transaction has a non-NULL payee field:
+
+      ; this will throw an error
+      2020-06-01  *   ""   "fix faucet leak"
+        Expenses:General
+        Assets:Bank -150 bean
+
+      ; this will pass validation
+      2020-06-02  *   "plumber"   "fix faucet leak"
+        Expenses:General
+        Assets:Bank -150 bean
+
+      *TODO: coming soon* Transactions touching certain accounts
+      must match an allowed_payees regex.
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ siriobalmelli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 091be094c5b2..40c873988457 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1545,6 +1545,8 @@ self: super: with self; {
 
   beanhub-import = callPackage ../development/python-modules/beanhub-import { };
 
+  beancount_payeeverif = callPackage ../development/python-modules/beancount_payeeverif { };
+
   beanstalkc = callPackage ../development/python-modules/beanstalkc { };
 
   beartype = callPackage ../development/python-modules/beartype { };
