From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.epion: init at 0.0.1
Date: Mon, 08 Jan 2024 19:47:58 +0000
Message-ID: <279665.patch.0f2622e75f9c@nixpkgs.nixlore.dev>
In-Reply-To: <279665@nixpkgs.nixlore.dev>
References: <279665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279665/commits/0f2622e75f9cf2c3b1bf2d7914252a9b3bccaf66
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to access Epion sensor data

https://github.com/devenzo-com/epion_python
---
 .../python-modules/epion/default.nix          | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/epion/default.nix

diff --git a/pkgs/development/python-modules/epion/default.nix b/pkgs/development/python-modules/epion/default.nix
new file mode 100644
index 000000000000..f286e67ba267
--- /dev/null
+++ b/pkgs/development/python-modules/epion/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, buildPythonPackage
+, docopt
+, fetchFromGitHub
+, pythonOlder
+, pytz
+, requests
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "epion";
+  version = "0.0.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "devenzo-com";
+    repo = "epion_python";
+    # https://github.com/devenzo-com/epion_python/issues/1
+    rev = "d8759951fc7bfd1507abe725b2bc98754cbbf505";
+    hash = "sha256-uC227rlu4NB5lpca02QLi2JZ5SKklLfv7rXvvJA1aCA=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    docopt
+    pytz
+    requests
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "epion"
+  ];
+
+  meta = with lib; {
+    description = "Module to access Epion sensor data";
+    homepage = "https://github.com/devenzo-com/epion_python";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ef66c1202c3f..cd7418ece28e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3678,6 +3678,8 @@ self: super: with self; {
 
   ephemeral-port-reserve = callPackage ../development/python-modules/ephemeral-port-reserve { };
 
+  epion = callPackage ../development/python-modules/epion { };
+
   epson-projector = callPackage ../development/python-modules/epson-projector { };
 
   equinox = callPackage ../development/python-modules/equinox { };
