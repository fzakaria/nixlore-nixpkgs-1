From: "Tom Hubrecht" <tom@hubrecht.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] pythonPackages.wtforms-dateutil: init at 0.1.0
Date: Sat, 04 May 2024 16:54:39 +0000
Message-ID: <309071.patch.9b2a4695ea04@nixpkgs.nixlore.dev>
In-Reply-To: <309071@nixpkgs.nixlore.dev>
References: <309071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309071/commits/9b2a4695ea0467a5b17a673eecaa42902418fbb5
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wtforms-dateutil/default.nix              | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/wtforms-dateutil/default.nix

diff --git a/pkgs/development/python-modules/wtforms-dateutil/default.nix b/pkgs/development/python-modules/wtforms-dateutil/default.nix
new file mode 100644
index 000000000000..52f47830b5b9
--- /dev/null
+++ b/pkgs/development/python-modules/wtforms-dateutil/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "wtforms-dateutil";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "wtforms";
+    repo = "wtforms-dateutil";
+    rev = version;
+    hash = "sha256-k1DZqf2FgyupNvRIIrPLwxbTP5MteCnvASCkpCZRyAE=";
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
+
+  propagatedBuildInputs = [
+    python3.pkgs.python-dateutil
+    python3.pkgs.wtforms
+  ];
+
+  pythonImportsCheck = [ "wtforms_dateutil" ];
+
+  meta = with lib; {
+    description = "WTForms integration for dateutil";
+    homepage = "https://github.com/wtforms/wtforms-dateutil";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ thubrecht ];
+    mainProgram = "wtforms-dateutil";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5af380c19b2a..a10228a008e7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16957,6 +16957,8 @@ self: super: with self; {
 
   wtforms-bootstrap5 = callPackage ../development/python-modules/wtforms-bootstrap5 { };
 
+  wtforms-dateutil = callPackage ../development/python-modules/wtforms-dateutil { };
+
   wunsen = callPackage ../development/python-modules/wunsen { };
 
   wtf-peewee = callPackage ../development/python-modules/wtf-peewee { };
