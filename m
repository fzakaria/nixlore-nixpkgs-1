From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.nitrokey: init at 0.2.0
Date: Sat, 05 Oct 2024 17:47:29 +0000
Message-ID: <346706.patch.f3303548a02f@nixpkgs.nixlore.dev>
In-Reply-To: <346706@nixpkgs.nixlore.dev>
References: <346706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346706/commits/f3303548a02fcd3b816e98e21607b4baca32fed8
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Nitrokey/nitrokey-sdk-py/releases/tag/v0.2.0
---
 .../python-modules/nitrokey/default.nix       | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/nitrokey/default.nix

diff --git a/pkgs/development/python-modules/nitrokey/default.nix b/pkgs/development/python-modules/nitrokey/default.nix
new file mode 100644
index 000000000000..fa22c3e35574
--- /dev/null
+++ b/pkgs/development/python-modules/nitrokey/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchPypi,
+  poetry-core,
+  cryptography,
+  fido2,
+  requests,
+  tlv8,
+  pyserial,
+  protobuf5,
+  semver,
+  crcmod,
+  hidapi,
+  ecdsa,
+}:
+
+buildPythonPackage rec {
+  pname = "nitrokey";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-oWfhy7Mj1UnrC70G7fpkl4q4uG0CdvO0BHwfJYszR30=";
+  };
+
+  disabled = pythonOlder "3.9";
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    fido2
+    requests
+    semver
+    tlv8
+    crcmod
+    cryptography
+    hidapi
+    ecdsa
+    protobuf5
+    pyserial
+  ];
+
+  # no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "nitrokey" ];
+
+  meta = with lib; {
+    description = "Python SDK for Nitrokey devices";
+    homepage = "https://github.com/Nitrokey/nitrokey-sdk-py";
+    changelog = "https://github.com/Nitrokey/nitrokey-sdk-py/releases/tag/v${version}";
+    license = with licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with maintainers; [ panicgh ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 796b68fc8a0f..b425364a068b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8951,6 +8951,8 @@ self: super: with self; {
 
   nitransforms = callPackage ../development/python-modules/nitransforms { };
 
+  nitrokey = callPackage ../development/python-modules/nitrokey { };
+
   niworkflows = callPackage ../development/python-modules/niworkflows { };
 
   nix-kernel = callPackage ../development/python-modules/nix-kernel {
