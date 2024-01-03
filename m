From: "Tom Hubrecht" <tom@hubrecht.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] pythonPackages.wtforms-dateutil: init at 0.1.0
Date: Wed, 03 Jan 2024 12:12:18 +0000
Message-ID: <278472.patch.58720fd67b00@nixpkgs.nixlore.dev>
In-Reply-To: <278472@nixpkgs.nixlore.dev>
References: <278472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278472/commits/58720fd67b00814bbd14b39d140f4f0950f12174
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
index 24a1674f73cf..734554ae35b5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16759,6 +16759,8 @@ self: super: with self; {
 
   wtforms-bootstrap5 = callPackage ../development/python-modules/wtforms-bootstrap5 { };
 
+  wtforms-dateutil = callPackage ../development/python-modules/wtforms-dateutil { };
+
   wunsen = callPackage ../development/python-modules/wunsen { };
 
   wtf-peewee = callPackage ../development/python-modules/wtf-peewee { };
