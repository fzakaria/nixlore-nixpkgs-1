From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.radicale-infcloud: rename from radicale_infcloud
Date: Sun, 07 Jan 2024 14:50:03 +0000
Message-ID: <279389.patch.07c3a4234d94@nixpkgs.nixlore.dev>
In-Reply-To: <279389@nixpkgs.nixlore.dev>
References: <279389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279389/commits/07c3a4234d9466bda52c80bff760b7134687c7a2
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../radicale-infcloud/default.nix             | 28 +++++++++++++++++++
 .../radicale_infcloud/default.nix             | 28 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 30 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/development/python-modules/radicale-infcloud/default.nix
 delete mode 100644 pkgs/development/python-modules/radicale_infcloud/default.nix

diff --git a/pkgs/development/python-modules/radicale-infcloud/default.nix b/pkgs/development/python-modules/radicale-infcloud/default.nix
new file mode 100644
index 000000000000..214c1dcffe87
--- /dev/null
+++ b/pkgs/development/python-modules/radicale-infcloud/default.nix
@@ -0,0 +1,28 @@
+{ lib, fetchFromGitHub, buildPythonPackage, radicale }:
+
+buildPythonPackage {
+  pname = "radicale-infcloud";
+  version = "unstable-2022-04-18";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "Unrud";
+    repo = "RadicaleInfCloud";
+    rev = "53d3a95af5b58cfa3242cef645f8d40c731a7d95";
+    hash = "sha256-xzBWIx2OOkCtBjlff1Z0VqgMhxWtgiOKutXUadT3tIo=";
+  };
+
+  propagatedBuildInputs = [ radicale ];
+
+  # has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "radicale" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/Unrud/RadicaleInfCloud/";
+    description = "Integrate InfCloud into Radicale's web interface";
+    license = with licenses; [ agpl3 gpl3 ];
+    maintainers = with maintainers; [ erictapen ];
+  };
+}
diff --git a/pkgs/development/python-modules/radicale_infcloud/default.nix b/pkgs/development/python-modules/radicale_infcloud/default.nix
deleted file mode 100644
index cbc4be6e7aa1..000000000000
--- a/pkgs/development/python-modules/radicale_infcloud/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, fetchFromGitHub, buildPythonPackage, radicale }:
-
-buildPythonPackage {
-  pname = "radicale_infcloud";
-  version = "unstable-2022-04-18";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "Unrud";
-    repo = "RadicaleInfCloud";
-    rev = "53d3a95af5b58cfa3242cef645f8d40c731a7d95";
-    hash = "sha256-xzBWIx2OOkCtBjlff1Z0VqgMhxWtgiOKutXUadT3tIo=";
-  };
-
-  propagatedBuildInputs = [ radicale ];
-
-  # has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "radicale" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/Unrud/RadicaleInfCloud/";
-    description = "Integrate InfCloud into Radicale's web interface";
-    license = with licenses; [ agpl3 gpl3 ];
-    maintainers = with maintainers; [ erictapen ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 86f10c04908e..976990eb9ec4 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -403,6 +403,7 @@ mapAliases ({
   qcodes-loop = throw "qcodes-loop has been removed due to deprecation"; # added 2023-11-30
   qiskit-aqua = throw "qiskit-aqua has been removed due to deprecation, with its functionality moved to different qiskit packages";
   rabbitpy = throw "rabbitpy has been removed, since it is unmaintained and broken"; # added 2023-07-01
+  radicale_infcloud = radicale-infcloud; # added 2024-01-07
   radio_beam = radio-beam; # added 2023-11-04
   ratelimiter = throw "ratelimiter has been removed, since it is unmaintained and broken"; # added 2023-10-21
   rdflib-jsonld = throw "rdflib-jsonld is not compatible with rdflib 6"; # added 2021-11-05
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 73ace0d799d5..8c4601b9bd8d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12269,7 +12269,7 @@ self: super: with self; {
 
   rachiopy = callPackage ../development/python-modules/rachiopy { };
 
-  radicale_infcloud = callPackage ../development/python-modules/radicale_infcloud {
+  radicale-infcloud = callPackage ../development/python-modules/radicale-infcloud {
     radicale = pkgs.radicale.override { python3 = python; };
   };
 
