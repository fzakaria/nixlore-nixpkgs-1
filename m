From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.fedora-messaging: init at 3.6.0
Date: Thu, 21 Nov 2024 14:56:55 +0000
Message-ID: <357919.patch.2843ede1e9ee@nixpkgs.nixlore.dev>
In-Reply-To: <357919@nixpkgs.nixlore.dev>
References: <357919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357919/commits/2843ede1e9ee4c602e6e38e05393f21b01cd5a0e
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fedora-messaging/default.nix              | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/fedora-messaging/default.nix

diff --git a/pkgs/development/python-modules/fedora-messaging/default.nix b/pkgs/development/python-modules/fedora-messaging/default.nix
new file mode 100644
index 000000000000..aacb3062f930
--- /dev/null
+++ b/pkgs/development/python-modules/fedora-messaging/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchPypi,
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
+  pytestCheckHook,
+  pytest-twisted,
+  pytest-mock,
+  treq,
+}:
+
+buildPythonPackage rec {
+  pname = "fedora-messaging";
+  version = "3.6.0";
+
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    pname = "fedora_messaging";
+    inherit version;
+    hash = "sha256-7NsiDndNHTf8GZ4uIN1Hv4ZMuxwAjHT/CmkNW75HYJ4=";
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
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-twisted
+    pytest-mock
+    treq
+  ];
+
+  pythonImportsCheck = "fedora_messaging";
+
+  meta = with lib; {
+    description = "Library for sending AMQP messages with JSON schema in Fedora infrastructure";
+    homepage = "https://github.com/fedora-infra/fedora-messaging";
+    changelog = "https://github.com/fedora-infra/fedora-messaging/blob/v${version}/docs/changelog.md";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ erictapen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f72fe86f7459..2c41e2381b7e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4478,6 +4478,8 @@ self: super: with self; {
 
   feather-format = callPackage ../development/python-modules/feather-format { };
 
+  fedora-messaging = callPackage ../development/python-modules/fedora-messaging { };
+
   feedfinder2 = callPackage ../development/python-modules/feedfinder2 { };
 
   feedgen = callPackage ../development/python-modules/feedgen { };
