From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] azure-cli: add meta.downloadPage to azure-cli-core and azure-cli-telemetry
Date: Sat, 13 Jul 2024 14:50:59 +0000
Message-ID: <326840.patch.c2596337f131@nixpkgs.nixlore.dev>
In-Reply-To: <326840@nixpkgs.nixlore.dev>
References: <326840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326840/commits/c2596337f13112517ebfe68866720611577cc86d
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/python-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/python-packages.nix b/pkgs/by-name/az/azure-cli/python-packages.nix
index 770c51b772f5..48a7a6670169 100644
--- a/pkgs/by-name/az/azure-cli/python-packages.nix
+++ b/pkgs/by-name/az/azure-cli/python-packages.nix
@@ -86,6 +86,8 @@ let
           "azure.cli.telemetry"
           "azure.cli.core"
         ];
+
+        meta.downloadPage = "https://github.com/Azure/azure-cli/tree/azure-cli-${version}/src/azure-cli-core/";
       };
 
       azure-cli-telemetry = buildAzureCliPackage {
@@ -106,6 +108,8 @@ let
           cd azure
           HOME=$TMPDIR pytest -k 'not test_create_telemetry_note_file_from_scratch'
         '';
+
+        meta.downloadPage = "https://github.com/Azure/azure-cli/blob/azure-cli-${version}/src/azure-cli-telemetry/";
       };
 
       # AttributeError: type object 'WorkspacesOperations' has no attribute 'begin_delete'
