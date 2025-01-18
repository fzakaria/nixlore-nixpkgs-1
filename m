From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python312Packages.fedora-messaging: init at 3.6.0
Date: Sat, 18 Jan 2025 19:16:49 +0000
Message-ID: <374868.patch.6dca16fdfb20@nixpkgs.nixlore.dev>
In-Reply-To: <374868@nixpkgs.nixlore.dev>
References: <374868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374868/commits/6dca16fdfb2011104fb5d7f7468bdd6ee7ae66de
X-GitHub-Login: jrhahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fedora-messaging/default.nix              | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/fedora-messaging/default.nix

diff --git a/pkgs/development/python-modules/fedora-messaging/default.nix b/pkgs/development/python-modules/fedora-messaging/default.nix
new file mode 100644
index 000000000000..f479665de92f
--- /dev/null
+++ b/pkgs/development/python-modules/fedora-messaging/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  blinker,
+  click,
+  crochet,
+  jsonschema,
+  pika,
+  pyopenssl,
+  requests,
+  service-identity,
+  tomli,
+  twisted,
+  pytest-mock,
+  pytest-twisted,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "fedora-messaging";
+  version = "3.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fedora-infra";
+    repo = "fedora-messaging";
+    tag = "v${version}";
+    hash = "sha256-t5jwEgKLSB8APie+TD3WpgPYcAAPzEQLA+jXGlWVuNU=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    blinker
+    click
+    crochet
+    jsonschema
+    pika
+    pyopenssl
+    requests
+    service-identity
+    tomli
+    twisted
+  ];
+
+  pythonImportsCheck = [ "fedora_messaging" ];
+
+  nativeCheckInputs = [
+    pytest-mock
+    pytest-twisted
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [ "tests/unit" ];
+
+  meta = {
+    description = "Library for sending AMQP messages with JSON schema in Fedora infrastructure";
+    homepage = "https://github.com/fedora-infra/fedora-messaging";
+    changelog = "https://github.com/fedora-infra/fedora-messaging/releases/tag/${src.tag}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ erictapen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0c311cd1059d..75ec61242706 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4533,6 +4533,8 @@ self: super: with self; {
 
   feather-format = callPackage ../development/python-modules/feather-format { };
 
+  fedora-messaging = callPackage ../development/python-modules/fedora-messaging { };
+
   feedfinder2 = callPackage ../development/python-modules/feedfinder2 { };
 
   feedgen = callPackage ../development/python-modules/feedgen { };
