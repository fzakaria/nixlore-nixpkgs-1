From: "themadbit" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.twomemo: init 1.1.0
Date: Thu, 15 May 2025 18:37:11 +0000
Message-ID: <407423.patch.11ef0602b0a7@nixpkgs.nixlore.dev>
In-Reply-To: <407423@nixpkgs.nixlore.dev>
References: <407423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407423/commits/11ef0602b0a7165c2d08763635ace34a2e7e1935
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/twomemo/default.nix        | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/twomemo/default.nix

diff --git a/pkgs/development/python-modules/twomemo/default.nix b/pkgs/development/python-modules/twomemo/default.nix
new file mode 100644
index 000000000000..a61db1d57e10
--- /dev/null
+++ b/pkgs/development/python-modules/twomemo/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  doubleratchet,
+  omemo,
+  x3dh,
+  xeddsa,
+  protobuf,
+  typing-extensions,
+  xmlschema,
+}:
+buildPythonPackage rec {
+  pname = "twomemo";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Syndace";
+    repo = "python-twomemo";
+    tag = "v${version}";
+    hash = "sha256-jkazeFdNK0iB76oyHbQu+TLaGz+SH/30CmqXk0K6Sy8=";
+  };
+
+  strictDeps = true;
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    doubleratchet
+    omemo
+    x3dh
+    xeddsa
+    protobuf
+    typing-extensions
+  ];
+
+  optional-dependencies.xml = [
+    xmlschema
+  ];
+
+  pythonImportsCheck = [
+    "twomemo"
+  ];
+
+  meta = {
+    description = "Backend implementation of the urn:xmpp:omemo:2 namespace for python-omemo";
+    homepage = "https://github.com/Syndace/python-twomemo";
+    changelog = "https://github.com/Syndace/python-twomemo/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    teams = with lib.teams; [ ngi ];
+    maintainers = with lib.maintainers; [ themadbit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6e8222bd01e8..cf5d85146430 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10639,6 +10639,8 @@ self: super: with self; {
 
   omegaconf = callPackage ../development/python-modules/omegaconf { };
 
+  omemo = callPackage ../development/python-modules/omemo { };
+
   omemo-dr = callPackage ../development/python-modules/omemo-dr { };
 
   omnikinverter = callPackage ../development/python-modules/omnikinverter { };
@@ -18415,6 +18417,8 @@ self: super: with self; {
 
   twofish = callPackage ../development/python-modules/twofish { };
 
+  twomemo = callPackage ../development/python-modules/twomemo { };
+
   twscrape = callPackage ../development/python-modules/twscrape { };
 
   txaio = callPackage ../development/python-modules/txaio { };
