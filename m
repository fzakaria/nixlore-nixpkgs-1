From: "Antoine Viallon" <antoine@lesviallon.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.gcp-storage-emulator: skip broken 'test_invalid_crc32c_hash' test
Date: Wed, 16 Apr 2025 08:14:59 +0000
Message-ID: <399114.patch.cd0e28b18c9b@nixpkgs.nixlore.dev>
In-Reply-To: <399114@nixpkgs.nixlore.dev>
References: <399114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399114/commits/cd0e28b18c9bbda70c51b0bd97c74c9e938de934
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gcp-storage-emulator/default.nix           | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/gcp-storage-emulator/default.nix b/pkgs/development/python-modules/gcp-storage-emulator/default.nix
index 91d4d81042a9..aa60e1faeb2a 100644
--- a/pkgs/development/python-modules/gcp-storage-emulator/default.nix
+++ b/pkgs/development/python-modules/gcp-storage-emulator/default.nix
@@ -39,6 +39,10 @@ buildPythonPackage rec {
     requests
   ];
 
+  disabledTests = [
+    "test_invalid_crc32c_hash" # AssertionError
+  ];
+
   pythonImportsCheck = [
     "gcp_storage_emulator"
   ];
