From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python313Packages.stomp-py: init at 8.2.0
Date: Sun, 08 Jun 2025 03:16:26 +0000
Message-ID: <414903.patch.b64d9515bf36@nixpkgs.nixlore.dev>
In-Reply-To: <414903@nixpkgs.nixlore.dev>
References: <414903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414903/commits/b64d9515bf36847cde675ca9a60fdd6a1a74747f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b2a979a4b468139f3cf102d9d83dc5bed91620d7)
---
 .../python-modules/stomp-py/default.nix       | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/stomp-py/default.nix

diff --git a/pkgs/development/python-modules/stomp-py/default.nix b/pkgs/development/python-modules/stomp-py/default.nix
new file mode 100644
index 000000000000..27c5a1639933
--- /dev/null
+++ b/pkgs/development/python-modules/stomp-py/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  docopt,
+  websocket-client,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "stomp-py";
+  version = "8.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jasonrbriggs";
+    repo = "stomp.py";
+    tag = "v${version}";
+    hash = "sha256-UkNmE0+G9d3k1OhkNl98Jy5sP6MAywynzBmBtK9mZ90=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    docopt
+    websocket-client
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  doCheck = false; # needs external services setup
+
+  pythonImportsCheck = [ "stomp" ];
+
+  meta = {
+    description = "Client library for accessing messaging servers (such as ActiveMQ or RabbitMQ) using the STOMP protocol";
+    homepage = "https://github.com/jasonrbriggs/stomp.py";
+    changelog = "https://github.com/jasonrbriggs/stomp.py/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 17e5b711c8c6..a4b373b179da 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16760,6 +16760,8 @@ self: super: with self; {
 
   stm32loader = callPackage ../development/python-modules/stm32loader { };
 
+  stomp-py = callPackage ../development/python-modules/stomp-py { };
+
   stone = callPackage ../development/python-modules/stone { };
 
   stookalert = callPackage ../development/python-modules/stookalert { };
