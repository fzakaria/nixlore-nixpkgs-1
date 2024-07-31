From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.sqlite-minutils: init 3.36.0.post4
Date: Wed, 31 Jul 2024 22:30:11 +0000
Message-ID: <331387.patch.1b1cb2eb842a@nixpkgs.nixlore.dev>
In-Reply-To: <331387@nixpkgs.nixlore.dev>
References: <331387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331387/commits/1b1cb2eb842a043e641960c4e4812829be6454f1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sqlite-minutils

fix version

homepage
---
 .../sqlite-minutils/default.nix               | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/sqlite-minutils/default.nix

diff --git a/pkgs/development/python-modules/sqlite-minutils/default.nix b/pkgs/development/python-modules/sqlite-minutils/default.nix
new file mode 100644
index 000000000000..fb597c616c41
--- /dev/null
+++ b/pkgs/development/python-modules/sqlite-minutils/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  fastcore,
+}:
+
+buildPythonPackage {
+  pname = "sqlite-minutils";
+  version = "3.36.0.post4-unstable-2024-07-22";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AnswerDotAI";
+    repo = "sqlite-minutils";
+    rev = "5855737608069f017f0732f992d3d8a15dd7e197"; # no tag
+    hash = "sha256-pK9pwPjtl8VAhDNPm+Ed6HL6CBBy2gkdOjmZWVKD/CY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ fastcore ];
+
+  pythonImportsCheck = [ "sqlite_minutils" ];
+
+  doCheck = false; # no tests
+
+  meta = {
+    description = "Fork of sqlite-utils with CLI etc removed";
+    homepage = "https://github.com/AnswerDotAI/sqlite-minutils";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eb8026a0d9b7..cb16e97f07cf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14822,6 +14822,8 @@ self: super: with self; {
 
   sqlite-fts4 = callPackage ../development/python-modules/sqlite-fts4 { };
 
+  sqlite-minutils = callPackage ../development/python-modules/sqlite-minutils { };
+
   sqlite-utils = callPackage ../development/python-modules/sqlite-utils { };
 
   sqliteschema = callPackage ../development/python-modules/sqliteschema { };
