From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] criticality-score: migrate from python3Packages
Date: Tue, 31 Dec 2024 16:22:36 +0000
Message-ID: <369711.patch.4181c4985083@nixpkgs.nixlore.dev>
In-Reply-To: <369711@nixpkgs.nixlore.dev>
References: <369711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369711/commits/4181c49850831375b829c08433bc1637a5a8ab2b
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/criticality-score/package.nix | 33 +++++++++++++++++
 .../criticality-score/default.nix             | 35 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 4 files changed, 34 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/cr/criticality-score/package.nix
 delete mode 100644 pkgs/development/python-modules/criticality-score/default.nix

diff --git a/pkgs/by-name/cr/criticality-score/package.nix b/pkgs/by-name/cr/criticality-score/package.nix
new file mode 100644
index 000000000000..c9b79acc2e2e
--- /dev/null
+++ b/pkgs/by-name/cr/criticality-score/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "criticality_score";
+  version = "1.0.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-5XkVT0blnLG158a01jDfQl1Rx9U1LMsqaMjTdN7Q4QQ=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    pygithub
+    python-gitlab
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "criticality_score" ];
+
+  meta = with lib; {
+    description = "Python tool for computing the Open Source Project Criticality Score";
+    mainProgram = "criticality_score";
+    homepage = "https://github.com/ossf/criticality_score";
+    changelog = "https://github.com/ossf/criticality_score/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ wamserma ];
+  };
+}
diff --git a/pkgs/development/python-modules/criticality-score/default.nix b/pkgs/development/python-modules/criticality-score/default.nix
deleted file mode 100644
index dba803fe8127..000000000000
--- a/pkgs/development/python-modules/criticality-score/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  pygithub,
-  python-gitlab,
-}:
-
-buildPythonPackage rec {
-  pname = "criticality_score";
-  version = "1.0.8";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-5XkVT0blnLG158a01jDfQl1Rx9U1LMsqaMjTdN7Q4QQ=";
-  };
-
-  propagatedBuildInputs = [
-    pygithub
-    python-gitlab
-  ];
-
-  doCheck = false;
-
-  pythonImportsCheck = [ "criticality_score" ];
-
-  meta = with lib; {
-    description = "Python tool for computing the Open Source Project Criticality Score";
-    mainProgram = "criticality_score";
-    homepage = "https://github.com/ossf/criticality_score";
-    changelog = "https://github.com/ossf/criticality_score/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ wamserma ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 83264b2be12a..7cd24af65439 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -130,6 +130,7 @@ mapAliases ({
   covCore = throw "covCore was renamed to cov-core and subsequently removed since it has ben unmaintained since 2014"; # added 2024-05-20
   cov-core = throw "cov-core has been removed, it was archived and unmaintained since 2014"; # added 2024-05-21
   cozy = throw "cozy was removed because it was not actually https://pypi.org/project/Cozy/."; # added 2022-01-14
+  criticality-score = throw "use pkgs.criticality-score instead"; # added 2024-12-31
   cryptacular = throw "cryptacular was removed, because it was disabled on all python version since 3.6 and last updated in 2021"; # Added 2024-05-13
   cryptography_vectors = "cryptography_vectors is no longer exposed in python*Packages because it is used for testing cryptography only."; # Added 2022-03-23
   cx_Freeze = cx-freeze; # added 2023-08-02
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index acc79f773b74..cc29046fd1e6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2720,8 +2720,6 @@ self: super: with self; {
 
   credstash = callPackage ../development/python-modules/credstash { };
 
-  criticality-score = callPackage ../development/python-modules/criticality-score { };
-
   crocoddyl = toPythonModule (pkgs.crocoddyl.override {
     pythonSupport = true;
     python3Packages = self;
