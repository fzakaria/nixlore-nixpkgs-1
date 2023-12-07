From: "Dmitry Bogatov" <serenity@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.pymyob: init at 1.2.24
Date: Thu, 07 Dec 2023 15:45:31 +0000
Message-ID: <272704.patch.c7312d6d06d0@nixpkgs.nixlore.dev>
In-Reply-To: <272704@nixpkgs.nixlore.dev>
References: <272704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272704/commits/c7312d6d06d04b540c96cfb5f1f45eae409ba81b
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymyob/default.nix         | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymyob/default.nix

diff --git a/pkgs/development/python-modules/pymyob/default.nix b/pkgs/development/python-modules/pymyob/default.nix
new file mode 100644
index 000000000000..6f6deca12bdc
--- /dev/null
+++ b/pkgs/development/python-modules/pymyob/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, requests
+, requests-oauthlib
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "pymyob";
+  version = "1.2.24";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "uptick";
+    repo = pname;
+    rev = version;
+    hash = "sha256-+ltztCm3eGYB5Fn7AQNkB2RRFxOJGcewfDj9djetF9s=";
+  };
+
+  propagatedBuildInputs = [
+    requests
+    requests-oauthlib
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "myob" ];
+
+  meta = with lib; {
+    description = "A Python API around MYOB's AccountRight API";
+    homepage = "https://github.com/uptick/pymyob";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ kaction ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 426de38c0db1..c1abd1034dd9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10678,6 +10678,8 @@ self: super: with self; {
 
   python-myq = callPackage ../development/python-modules/python-myq { };
 
+  pymyob = callPackage ../development/python-modules/pymyob { };
+
   pymysensors = callPackage ../development/python-modules/pymysensors { };
 
   pymysql = callPackage ../development/python-modules/pymysql { };
