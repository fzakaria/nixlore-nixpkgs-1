From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.nose-warnings-filters: rename from nose_warnings_filters
Date: Sun, 07 Jan 2024 11:12:38 +0000
Message-ID: <279336.patch.50656be09525@nixpkgs.nixlore.dev>
In-Reply-To: <279336@nixpkgs.nixlore.dev>
References: <279336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279336/commits/50656be095258080366a9238cbfa4b134ab52117
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nose-warnings-filters/default.nix         | 33 +++++++++++++++++++
 .../nose_warnings_filters/default.nix         | 32 ------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 35 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/development/python-modules/nose-warnings-filters/default.nix
 delete mode 100644 pkgs/development/python-modules/nose_warnings_filters/default.nix

diff --git a/pkgs/development/python-modules/nose-warnings-filters/default.nix b/pkgs/development/python-modules/nose-warnings-filters/default.nix
new file mode 100644
index 000000000000..4de67b60c468
--- /dev/null
+++ b/pkgs/development/python-modules/nose-warnings-filters/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, isPy3k
+, nose
+}:
+
+buildPythonPackage rec {
+  pname = "nose-warnings-filters";
+  version = "0.1.5";
+  format = "setuptools";
+
+  src = fetchPypi {
+    pname = "nose_warnings_filters";
+    inherit version;
+    sha256 = "17dvfqfy2fm7a5cmiffw2dc3064kpx72fn5mlw01skm2rhn5nv25";
+  };
+
+  disabled = !isPy3k;
+
+  propagatedBuildInputs = [ nose ];
+
+  nativeCheckInputs = [ nose ];
+  checkPhase = ''
+    nosetests -v
+  '';
+
+  meta = {
+    description = "Allow injecting warning filters during nosetest";
+    homepage = "https://github.com/Carreau/nose_warnings_filters";
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/development/python-modules/nose_warnings_filters/default.nix b/pkgs/development/python-modules/nose_warnings_filters/default.nix
deleted file mode 100644
index a10302559cb0..000000000000
--- a/pkgs/development/python-modules/nose_warnings_filters/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, isPy3k
-, nose
-}:
-
-buildPythonPackage rec {
-  pname = "nose_warnings_filters";
-  version = "0.1.5";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "17dvfqfy2fm7a5cmiffw2dc3064kpx72fn5mlw01skm2rhn5nv25";
-  };
-
-  disabled = !isPy3k;
-
-  propagatedBuildInputs = [ nose ];
-
-  nativeCheckInputs = [ nose ];
-  checkPhase = ''
-    nosetests -v
-  '';
-
-  meta = {
-    description = "Allow injecting warning filters during nosetest";
-    homepage = "https://github.com/Carreau/nose_warnings_filters";
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index fcc3497480b0..6e85007669d0 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -279,6 +279,7 @@ mapAliases ({
   ninja-python = ninja; # add 2022-08-03
   nose-cover3 = throw "nose-cover3 has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2022-02-16
   nose_progressive = throw "nose_progressive has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; #added 2023-02-21
+  nose_warnings_filters = nose-warnings-filters; # added 2024-01-07
   notifymuch = throw "notifymuch has been promoted to a top-level attribute"; # added 2022-10-02
   Nuitka = nuitka; # added 2023-02-19
   ntlm-auth = throw "ntlm-auth has been removed, because it relies on the md4 implementation provided by openssl. Use pyspnego instead.";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 35c07c5c5a50..e46c106460c5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8392,7 +8392,7 @@ self: super: with self; {
 
   nose-randomly = callPackage ../development/python-modules/nose-randomly { };
 
-  nose_warnings_filters = callPackage ../development/python-modules/nose_warnings_filters { };
+  nose-warnings-filters = callPackage ../development/python-modules/nose-warnings-filters { };
 
   nosexcover = callPackage ../development/python-modules/nosexcover { };
 
