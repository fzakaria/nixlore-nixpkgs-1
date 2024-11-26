From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aioacaia: init at 0.1.9
Date: Tue, 26 Nov 2024 23:18:22 +0000
Message-ID: <359461.patch.b4d11602b837@nixpkgs.nixlore.dev>
In-Reply-To: <359461@nixpkgs.nixlore.dev>
References: <359461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359461/commits/b4d11602b83762cdd14635b61812f4c7e9e645e0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Async implementation of pyacaia

https://github.com/zweckj/aioacaia
---
 .../python-modules/aioacaia/default.nix       | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/aioacaia/default.nix

diff --git a/pkgs/development/python-modules/aioacaia/default.nix b/pkgs/development/python-modules/aioacaia/default.nix
new file mode 100644
index 000000000000..b44d87805f0a
--- /dev/null
+++ b/pkgs/development/python-modules/aioacaia/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  bleak,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "aioacaia";
+  version = "0.1.9";
+  pyproject = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "zweckj";
+    repo = "aioacaia";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-cD9NGGRDsFalrcmaTGPOjkh0+KbPW/MyBq79RNQZQ64=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ bleak ];
+
+  # Module only has a homebrew tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "aioacaia" ];
+
+  meta = {
+    description = "Async implementation of pyacaia";
+    homepage = "https://github.com/zweckj/aioacaia";
+    changelog = "https://github.com/zweckj/aioacaia/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62a1df04f4d3..0f9c9bd8d368 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -151,6 +151,8 @@ self: super: with self; {
 
   aio-pika = callPackage ../development/python-modules/aio-pika { };
 
+  aioacaia = callPackage ../development/python-modules/aioacaia { };
+
   aioairzone = callPackage ../development/python-modules/aioairzone { };
 
   aioairzone-cloud = callPackage ../development/python-modules/aioairzone-cloud { };
