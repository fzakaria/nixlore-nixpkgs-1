From: "Rodrigo Gryzinski" <contact@rogryza.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.waybackpy: init at 3.0.6
Date: Sun, 18 Feb 2024 14:48:59 +0000
Message-ID: <289760.patch.d4532f7c2a3b@nixpkgs.nixlore.dev>
In-Reply-To: <289760@nixpkgs.nixlore.dev>
References: <289760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289760/commits/d4532f7c2a3b19c6beaf9eacaaf3ba7c653d95d2
X-GitHub-Login: RoGryza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/waybackpy/default.nix      | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/waybackpy/default.nix

diff --git a/pkgs/development/python-modules/waybackpy/default.nix b/pkgs/development/python-modules/waybackpy/default.nix
new file mode 100644
index 000000000000..a99b3e5b2163
--- /dev/null
+++ b/pkgs/development/python-modules/waybackpy/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildPythonPackage
+, click
+, fetchFromGitHub
+, requests
+, urllib3
+, setuptools
+}:
+buildPythonPackage rec {
+  pname = "waybackpy";
+  version = "3.0.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "akamhy";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-0rD/QKBC/gvPfrXxHSr0lwxNPAhnKyFHHarutzOC7uo=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    click
+    requests
+    urllib3
+  ];
+
+  # Lots of tests depend on internet connectivity
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "waybackpy"
+  ];
+
+  meta = with lib; {
+    description = "Python package & CLI tool that interfaces the Wayback Machine APIs";
+    homepage = "https://akamhy.github.io/waybackpy/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ rogryza ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3988bb95c673..3d7b59fd9cee 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16650,6 +16650,8 @@ self: super: with self; {
 
   wavinsentio = callPackage ../development/python-modules/wavinsentio { };
 
+  waybackpy = callPackage ../development/python-modules/waybackpy { };
+
   wazeroutecalculator = callPackage ../development/python-modules/wazeroutecalculator { };
 
   wcag-contrast-ratio = callPackage ../development/python-modules/wcag-contrast-ratio { };
