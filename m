From: "Mikut" <mikut@mikut.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] azure-cli-extensions.azure-iot: init at 0.25.0
Date: Sat, 05 Oct 2024 23:11:50 +0000
Message-ID: <346752.patch.e445306c08d4@nixpkgs.nixlore.dev>
In-Reply-To: <346752@nixpkgs.nixlore.dev>
References: <346752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346752/commits/e445306c08d42d8183091f4398b27555d8970f52
X-GitHub-Login: Mikutut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../az/azure-cli/extensions-manual.nix        | 28 ++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index e1b5b2bf8b8a..d46a523ca2bc 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -31,6 +31,33 @@
     meta.maintainers = with lib.maintainers; [ katexochen ];
   };
 
+  azure-iot = mkAzExtension rec {
+    pname = "azure-iot";
+    description = "The Azure IoT extension for Azure CLI.";
+    version = "0.25.0";
+    url = "https://github.com/Azure/azure-iot-cli-extension/releases/download/v${version}/azure_iot-${version}-py3-none-any.whl";
+    sha256 = "7db4bc07667efa8472513d9e121fb2551fcaeae68255c7bc0768ad4177c1b1c6";
+    propagatedBuildInputs = (
+      with python3Packages;
+      [
+        azure-core
+        azure-identity
+        azure-iot-device
+        azure-mgmt-core
+        azure-storage-blob
+        jsonschema
+        msrest
+        msrestazure
+        packaging
+        tomli
+        tomli-w
+        tqdm
+        treelib
+      ]
+    );
+    meta.maintainers = with lib.maintainers; [ mikut ];
+  };
+
   containerapp = mkAzExtension rec {
     pname = "containerapp";
     version = "1.0.0b1";
@@ -83,7 +110,6 @@
     propagatedBuildInputs = with python3Packages; [ azure-core ];
     meta.maintainers = with lib.maintainers; [ katexochen ];
   };
-
 }
 // lib.optionalAttrs config.allowAliases {
   # Removed extensions
