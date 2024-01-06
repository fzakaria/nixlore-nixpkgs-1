From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.gradient-statsd: rename from gradient_statsd
Date: Sat, 06 Jan 2024 17:46:41 +0000
Message-ID: <279201.patch.a887f14d9e41@nixpkgs.nixlore.dev>
In-Reply-To: <279201@nixpkgs.nixlore.dev>
References: <279201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279201/commits/a887f14d9e41cc8537242bc5c806d39d13620349
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gradient-statsd/default.nix               | 51 +++++++++++++++++++
 .../python-modules/gradient/default.nix       |  4 +-
 .../gradient_statsd/default.nix               | 51 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 55 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/development/python-modules/gradient-statsd/default.nix
 delete mode 100644 pkgs/development/python-modules/gradient_statsd/default.nix

diff --git a/pkgs/development/python-modules/gradient-statsd/default.nix b/pkgs/development/python-modules/gradient-statsd/default.nix
new file mode 100644
index 000000000000..d7c5c258ab5e
--- /dev/null
+++ b/pkgs/development/python-modules/gradient-statsd/default.nix
@@ -0,0 +1,51 @@
+{ lib
+, buildPythonPackage
+, certifi
+, chardet
+, datadog
+, decorator
+, fetchPypi
+, idna
+, requests
+, urllib3
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "gradient-statsd";
+  version = "1.0.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    pname = "gradient_statsd";
+    inherit version;
+    hash = "sha256-iWlNX43ZtvU73wz4+8DgDulQNOnssJGxTBkvAaLj530=";
+  };
+
+  propagatedBuildInputs = [
+    certifi
+    chardet
+    datadog
+    decorator
+    idna
+    requests
+    urllib3
+  ];
+
+  pythonImportsCheck = [
+    "gradient_statsd"
+  ];
+
+  # Pypi does not contain tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Wrapper around the DogStatsd client";
+    homepage = "https://paperspace.com";
+    license = licenses.mit;
+    maintainers = with maintainers; [ freezeboy ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/python-modules/gradient/default.nix b/pkgs/development/python-modules/gradient/default.nix
index 7d6148616e0e..99037dc332db 100644
--- a/pkgs/development/python-modules/gradient/default.nix
+++ b/pkgs/development/python-modules/gradient/default.nix
@@ -7,7 +7,7 @@
 , click-help-colors
 , colorama
 , fetchPypi
-, gradient_statsd
+, gradient-statsd
 , gradient-utils
 , gql
 , halo
@@ -49,7 +49,7 @@ buildPythonPackage rec {
     click-help-colors
     colorama
     gql
-    gradient_statsd
+    gradient-statsd
     gradient-utils
     halo
     marshmallow
diff --git a/pkgs/development/python-modules/gradient_statsd/default.nix b/pkgs/development/python-modules/gradient_statsd/default.nix
deleted file mode 100644
index d7c5c258ab5e..000000000000
--- a/pkgs/development/python-modules/gradient_statsd/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ lib
-, buildPythonPackage
-, certifi
-, chardet
-, datadog
-, decorator
-, fetchPypi
-, idna
-, requests
-, urllib3
-, pythonOlder
-}:
-
-buildPythonPackage rec {
-  pname = "gradient-statsd";
-  version = "1.0.1";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    pname = "gradient_statsd";
-    inherit version;
-    hash = "sha256-iWlNX43ZtvU73wz4+8DgDulQNOnssJGxTBkvAaLj530=";
-  };
-
-  propagatedBuildInputs = [
-    certifi
-    chardet
-    datadog
-    decorator
-    idna
-    requests
-    urllib3
-  ];
-
-  pythonImportsCheck = [
-    "gradient_statsd"
-  ];
-
-  # Pypi does not contain tests
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Wrapper around the DogStatsd client";
-    homepage = "https://paperspace.com";
-    license = licenses.mit;
-    maintainers = with maintainers; [ freezeboy ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 679c56170c6a..cc22e9530a75 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -184,6 +184,7 @@ mapAliases ({
   googleapis_common_protos = googleapis-common-protos; # added 2021-03-19
   google-apitools = throw "google-apitools was removed because it is deprecated and unsupported by upstream"; # added 2023-02-25
   gpyopt = throw "gpyopt was remove because it's been archived upstream"; # added 2023-06-07
+  gradient_statsd = gradient-statsd; # added 2024-01-06
   graphite_api = throw "graphite_api was removed, because it is no longer maintained"; # added 2022-07-10
   graphite_beacon = throw "graphite_beacon was removed, because it is no longer maintained"; # added 2022-07-09
   grappelli_safe = grappelli-safe; # added 2023-10-08
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 371ecceb633a..f84dd42b4ddd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4838,7 +4838,7 @@ self: super: with self; {
 
   gradient-utils = callPackage ../development/python-modules/gradient-utils { };
 
-  gradient_statsd = callPackage ../development/python-modules/gradient_statsd { };
+  gradient-statsd = callPackage ../development/python-modules/gradient-statsd { };
 
   gradio = callPackage ../development/python-modules/gradio { };
 
