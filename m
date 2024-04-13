From: "sarahec" <sarahec@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.joblib-spark: init at 0.5.2
Date: Sat, 13 Apr 2024 22:54:42 +0000
Message-ID: <303917.patch.99cdba6d791f@nixpkgs.nixlore.dev>
In-Reply-To: <303917@nixpkgs.nixlore.dev>
References: <303917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303917/commits/99cdba6d791fe641fa4ebd250360108c9fa8d958
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/joblib-spark/default.nix   | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/joblib-spark/default.nix

diff --git a/pkgs/development/python-modules/joblib-spark/default.nix b/pkgs/development/python-modules/joblib-spark/default.nix
new file mode 100644
index 000000000000..2bc7a55b1002
--- /dev/null
+++ b/pkgs/development/python-modules/joblib-spark/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, setuptools
+, wheel
+, joblib
+, pyspark
+}:
+
+buildPythonPackage rec {
+  pname = "joblib-spark";
+  version = "0.5.2";
+  pyproject = true;
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "joblib";
+    repo = "joblib-spark";
+    rev = "v${version}";
+    hash = "sha256-RzkeOFAUI4gX2mgQRYw0LZbTTmAWmQvLTmQ8uo4kHa8=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  propagatedBuildInputs = [
+    joblib
+    pyspark
+  ];
+
+  pythonImportsCheck = [ "joblibspark" ];
+
+  meta = with lib; {
+    description = "Joblib Apache Spark Backend";
+    homepage = "https://github.com/joblib/joblib-spark";
+    changelog = "https://github.com/joblib/joblib-spark/blob/${src.rev}/CHANGES.rst";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ sarahec ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9054af524893..f37f39342697 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6035,6 +6035,8 @@ self: super: with self; {
 
   joblib = callPackage ../development/python-modules/joblib { };
 
+  joblib-spark = callPackage ../development/python-modules/joblib-spark { };
+
   johnnycanencrypt = callPackage ../development/python-modules/johnnycanencrypt {
     inherit (pkgs.darwin.apple_sdk.frameworks) PCSC;
   };
