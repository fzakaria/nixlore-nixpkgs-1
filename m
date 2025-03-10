From: "Stefan Visser" <stefan.visser@apm-ecampus.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.tiptapy: init at 0.20.0
Date: Mon, 10 Mar 2025 15:55:24 +0000
Message-ID: <388727.patch.48172066346d@nixpkgs.nixlore.dev>
In-Reply-To: <388727@nixpkgs.nixlore.dev>
References: <388727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388727/commits/48172066346dc9cb3f957472cfb5e64827346b39
X-GitHub-Login: DutchGerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tiptapy/default.nix        | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/tiptapy/default.nix

diff --git a/pkgs/development/python-modules/tiptapy/default.nix b/pkgs/development/python-modules/tiptapy/default.nix
new file mode 100644
index 000000000000..be559c3d79e7
--- /dev/null
+++ b/pkgs/development/python-modules/tiptapy/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  jinja2,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "tiptapy";
+  # github repository does not have version tags
+  version = "0.20.0-unstable-2024-06-14";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "stckme";
+    repo = "tiptapy";
+    rev = "f34ed358b1b3448721b791150f4f104347a416bf";
+    hash = "sha256-y43/901tznZ9N9A4wH3z8FW0mHzNrA8pC+0d1CxdqJM=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [ jinja2 ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "tiptapy" ];
+
+  meta = {
+    description = "Library that generates HTML output from JSON export of tiptap editor";
+    homepage = "https://github.com/stckme/tiptapy";
+    changelog = "https://github.com/stckme/tiptapy/blob/master/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = lib.teams.apm.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3a2387ea6454..1e996829da55 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16652,6 +16652,8 @@ self: super: with self; {
 
   tinytuya = callPackage ../development/python-modules/tinytuya { };
 
+  tiptapy = callPackage ../development/python-modules/tiptapy { };
+
   titlecase = callPackage ../development/python-modules/titlecase { };
 
   tivars = callPackage ../development/python-modules/tivars { };
