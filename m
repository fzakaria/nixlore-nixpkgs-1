From: "Terje Larsen" <terlar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: 485.0.0 -> 492.0.0
Date: Sun, 15 Sep 2024 14:17:47 +0000
Message-ID: <342079.patch.8f175c4bf382@nixpkgs.nixlore.dev>
In-Reply-To: <342079@nixpkgs.nixlore.dev>
References: <342079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342079/commits/8f175c4bf3827a7b10fbb023ce2d926bfcd7bf9b
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../admin/google-cloud-sdk/components.json    | 941 ++++++++++--------
 pkgs/tools/admin/google-cloud-sdk/data.nix    |  22 +-
 2 files changed, 558 insertions(+), 405 deletions(-)

diff --git a/pkgs/tools/admin/google-cloud-sdk/components.json b/pkgs/tools/admin/google-cloud-sdk/components.json
index 8e306436fee6..ce7b7672b0ec 100644
--- a/pkgs/tools/admin/google-cloud-sdk/components.json
+++ b/pkgs/tools/admin/google-cloud-sdk/components.json
@@ -5,7 +5,7 @@
         "checksum": "5a65179c291bc480696ca323d2f8c4874985458303eff8f233e16cdca4e88e6f",
         "contents_checksum": "038c999c7a7d70d5133eab7dc5868c4c3d0358431dad250f9833306af63016c8",
         "size": 800,
-        "source": "components/google-cloud-sdk-alpha-20240719191136.tar.gz",
+        "source": "components/google-cloud-sdk-alpha-20240906153039.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -15,6 +15,7 @@
         "description": "Alpha version of gcloud commands.",
         "display_name": "gcloud Alpha Commands"
       },
+      "gdu_only": false,
       "id": "alpha",
       "is_configuration": false,
       "is_hidden": false,
@@ -22,8 +23,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20240719191136,
-        "version_string": "2024.07.19"
+        "build_number": 20240906153039,
+        "version_string": "2024.09.06"
       }
     },
     {
@@ -38,6 +39,7 @@
         "description": "Configure kubectl with OIDC credentials for Anthos clusters.",
         "display_name": "anthos-auth"
       },
+      "gdu_only": false,
       "id": "anthos-auth",
       "is_configuration": false,
       "is_hidden": false,
@@ -74,6 +76,7 @@
         "description": "Configure kubectl with OIDC credentials for Anthos clusters.",
         "display_name": "anthos-auth (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "anthos-auth-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -107,6 +110,7 @@
         "description": "Configure kubectl with OIDC credentials for Anthos clusters.",
         "display_name": "anthos-auth (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "anthos-auth-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -140,6 +144,7 @@
         "description": "Configure kubectl with OIDC credentials for Anthos clusters.",
         "display_name": "anthos-auth (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "anthos-auth-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -173,6 +178,7 @@
         "description": "Configure kubectl with OIDC credentials for Anthos clusters.",
         "display_name": "anthos-auth (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "anthos-auth-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -206,6 +212,7 @@
         "description": "Configure kubectl with OIDC credentials for Anthos clusters.",
         "display_name": "anthos-auth (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "anthos-auth-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -239,6 +246,7 @@
         "description": "The cli for Anthos infrastructure.",
         "display_name": "anthoscli"
       },
+      "gdu_only": false,
       "id": "anthoscli",
       "is_configuration": false,
       "is_hidden": true,
@@ -276,6 +284,7 @@
         "description": "The cli for Anthos infrastructure.",
         "display_name": "anthoscli (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "anthoscli-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -309,6 +318,7 @@
         "description": "The cli for Anthos infrastructure.",
         "display_name": "anthoscli (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "anthoscli-darwin-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -342,6 +352,7 @@
         "description": "The cli for Anthos infrastructure.",
         "display_name": "anthoscli (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "anthoscli-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -375,6 +386,7 @@
         "description": "The cli for Anthos infrastructure.",
         "display_name": "anthoscli (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "anthoscli-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -408,6 +420,7 @@
         "description": "The cli for Anthos infrastructure.",
         "display_name": "anthoscli (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "anthoscli-linux-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -441,6 +454,7 @@
         "description": "The cli for Anthos infrastructure.",
         "display_name": "anthoscli (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "anthoscli-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -474,6 +488,7 @@
         "description": "The cli for Anthos infrastructure.",
         "display_name": "anthoscli (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "anthoscli-windows-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -507,6 +522,7 @@
         "description": "The cli for Anthos infrastructure.",
         "display_name": "anthoscli (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "anthoscli-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -541,6 +557,7 @@
         "description": "Provides the tools to develop Go applications on App Engine.",
         "display_name": "App Engine Go Extensions"
       },
+      "gdu_only": false,
       "id": "app-engine-go",
       "is_configuration": false,
       "is_hidden": false,
@@ -580,6 +597,7 @@
         "description": "Provides the tools to develop Go applications on App Engine.",
         "display_name": "App Engine Go Extensions (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "app-engine-go-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -615,6 +633,7 @@
         "description": "Provides the tools to develop Go applications on App Engine.",
         "display_name": "App Engine Go Extensions (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "app-engine-go-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -650,6 +669,7 @@
         "description": "Provides the tools to develop Go applications on App Engine.",
         "display_name": "App Engine Go Extensions (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "app-engine-go-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -685,6 +705,7 @@
         "description": "Provides the tools to develop Go applications on App Engine.",
         "display_name": "App Engine Go Extensions (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "app-engine-go-linux-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -720,6 +741,7 @@
         "description": "Provides the tools to develop Go applications on App Engine.",
         "display_name": "App Engine Go Extensions (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "app-engine-go-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -755,6 +777,7 @@
         "description": "Provides the tools to develop Go applications on App Engine.",
         "display_name": "App Engine Go Extensions (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "app-engine-go-windows-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -790,6 +813,7 @@
         "description": "Provides the tools to develop Go applications on App Engine.",
         "display_name": "App Engine Go Extensions (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "app-engine-go-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -822,6 +846,7 @@
         "description": "Provides the gRPC Python library for App Engine.",
         "display_name": "gRPC Python library"
       },
+      "gdu_only": false,
       "id": "app-engine-grpc",
       "is_configuration": false,
       "is_hidden": true,
@@ -860,6 +885,7 @@
         "description": "Provides the gRPC Python library for App Engine.",
         "display_name": "gRPC Python library (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "app-engine-grpc-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -895,6 +921,7 @@
         "description": "Provides the gRPC Python library for App Engine.",
         "display_name": "gRPC Python library (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "app-engine-grpc-linux-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -930,6 +957,7 @@
         "description": "Provides the gRPC Python library for App Engine.",
         "display_name": "gRPC Python library (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "app-engine-grpc-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -965,6 +993,7 @@
         "description": "Provides the gRPC Python library for App Engine.",
         "display_name": "gRPC Python library (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "app-engine-grpc-windows-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -1000,6 +1029,7 @@
         "description": "Provides the gRPC Python library for App Engine.",
         "display_name": "gRPC Python library (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "app-engine-grpc-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -1034,6 +1064,7 @@
         "description": "Provides the tools required to develop Java applications using gcloud.",
         "display_name": "gcloud app Java Extensions"
       },
+      "gdu_only": false,
       "id": "app-engine-java",
       "is_configuration": false,
       "is_hidden": false,
@@ -1062,6 +1093,7 @@
         "description": "Provides the tools required to develop Python and PHP applications using gcloud.",
         "display_name": "gcloud app Python Extensions"
       },
+      "gdu_only": false,
       "id": "app-engine-python",
       "is_configuration": false,
       "is_hidden": false,
@@ -1089,6 +1121,7 @@
         "description": "Extra libraries for the App Engine Python Extensions.",
         "display_name": "gcloud app Python Extensions (Extra Libraries)"
       },
+      "gdu_only": false,
       "id": "app-engine-python-extras",
       "is_configuration": false,
       "is_hidden": false,
@@ -1113,6 +1146,7 @@
         "description": "Provides appctl executable.",
         "display_name": "Appctl"
       },
+      "gdu_only": false,
       "id": "appctl",
       "is_configuration": false,
       "is_hidden": false,
@@ -1149,6 +1183,7 @@
         "description": "Provides appctl executable.",
         "display_name": "Appctl (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "appctl-darwin-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -1182,6 +1217,7 @@
         "description": "Provides appctl executable.",
         "display_name": "Appctl (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "appctl-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -1215,6 +1251,7 @@
         "description": "Provides appctl executable.",
         "display_name": "Appctl (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "appctl-linux-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -1248,6 +1285,7 @@
         "description": "Provides appctl executable.",
         "display_name": "Appctl (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "appctl-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -1281,6 +1319,7 @@
         "description": "Provides appctl executable.",
         "display_name": "Appctl (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "appctl-windows-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -1314,6 +1353,7 @@
         "description": "Provides appctl executable.",
         "display_name": "Appctl (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "appctl-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -1337,7 +1377,7 @@
         "checksum": "707d412854a14450b4fddee199d258e75946fe51b44eb2980c8cd7e274c15760",
         "contents_checksum": "0b4e9d8e6394dc841aece07ca4da91920a460cbd7ec22495be4a2b4f46635b4d",
         "size": 797,
-        "source": "components/google-cloud-sdk-beta-20240719191136.tar.gz",
+        "source": "components/google-cloud-sdk-beta-20240906153039.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1347,6 +1387,7 @@
         "description": "Beta version of gcloud commands.",
         "display_name": "gcloud Beta Commands"
       },
+      "gdu_only": false,
       "id": "beta",
       "is_configuration": false,
       "is_hidden": false,
@@ -1354,8 +1395,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20240719191136,
-        "version_string": "2024.07.19"
+        "build_number": 20240906153039,
+        "version_string": "2024.09.06"
       }
     },
     {
@@ -1374,6 +1415,7 @@
         "description": "Provides a tool for local Cloud Bigtable emulation.",
         "display_name": "Cloud Bigtable Emulator"
       },
+      "gdu_only": true,
       "id": "bigtable",
       "is_configuration": false,
       "is_hidden": false,
@@ -1412,6 +1454,7 @@
         "description": "Provides a tool for local Cloud Bigtable emulation.",
         "display_name": "Cloud Bigtable Emulator (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "bigtable-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -1446,6 +1489,7 @@
         "description": "Provides a tool for local Cloud Bigtable emulation.",
         "display_name": "Cloud Bigtable Emulator (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "bigtable-darwin-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -1480,6 +1524,7 @@
         "description": "Provides a tool for local Cloud Bigtable emulation.",
         "display_name": "Cloud Bigtable Emulator (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "bigtable-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -1514,6 +1559,7 @@
         "description": "Provides a tool for local Cloud Bigtable emulation.",
         "display_name": "Cloud Bigtable Emulator (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "bigtable-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -1548,6 +1594,7 @@
         "description": "Provides a tool for local Cloud Bigtable emulation.",
         "display_name": "Cloud Bigtable Emulator (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "bigtable-linux-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -1582,6 +1629,7 @@
         "description": "Provides a tool for local Cloud Bigtable emulation.",
         "display_name": "Cloud Bigtable Emulator (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "bigtable-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -1616,6 +1664,7 @@
         "description": "Provides a tool for local Cloud Bigtable emulation.",
         "display_name": "Cloud Bigtable Emulator (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "bigtable-windows-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -1650,6 +1699,7 @@
         "description": "Provides a tool for local Cloud Bigtable emulation.",
         "display_name": "Cloud Bigtable Emulator (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "bigtable-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -1670,10 +1720,10 @@
     },
     {
       "data": {
-        "checksum": "64bb21d9904b8d0a8659268dcd8ad837f242dfb9a68520aa1a4961e148ebf978",
-        "contents_checksum": "afc3a525e40185957652ca0fc81d466d989c3af243425644d2863734acc583e5",
-        "size": 1808321,
-        "source": "components/google-cloud-sdk-bq-20240712142834.tar.gz",
+        "checksum": "c91813747b4cbf22e9c990f63f8b89bd46de6af218d97df44361cee0eebb3b87",
+        "contents_checksum": "e3475baccea8625d97cf47f22fc6a4940db9fb24c72b63e52595ffcf5d26a005",
+        "size": 1818208,
+        "source": "components/google-cloud-sdk-bq-20240816183020.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1685,6 +1735,7 @@
         "description": "Provides the bq tool for interacting with the BigQuery service.",
         "display_name": "BigQuery Command Line Tool"
       },
+      "gdu_only": false,
       "id": "bq",
       "is_configuration": false,
       "is_hidden": false,
@@ -1692,16 +1743,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20240712142834,
-        "version_string": "2.1.7"
+        "build_number": 20240816183020,
+        "version_string": "2.1.8"
       }
     },
     {
       "data": {
-        "checksum": "81d6fafb672c791a58b6d2cecbcb8a78ca1a1c7e885d359bcf3ec11ebf138ea0",
-        "contents_checksum": "fcd529ea7485a8621ac5d217ac7e7793cc8acabe5ba4c2c6f222b402580e5578",
-        "size": 2026,
-        "source": "components/google-cloud-sdk-bq-nix-20240106004423.tar.gz",
+        "checksum": "f23b0a9dd4e356357f860ac8bc3236fe4be5dd67059140d6b9f007828766fe74",
+        "contents_checksum": "fc38f20f30fa43f46aef337aaab843d7f747a4282bb10768321f03b6e1dd7cd0",
+        "size": 1914,
+        "source": "components/google-cloud-sdk-bq-nix-20240830134514.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1712,6 +1763,7 @@
         "description": "Provides the bq tool for interacting with the BigQuery service.",
         "display_name": "BigQuery Command Line Tool (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "bq-nix",
       "is_configuration": false,
       "is_hidden": true,
@@ -1726,16 +1778,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240106004423,
-        "version_string": "2.0.101"
+        "build_number": 20240830134514,
+        "version_string": "2.1.8"
       }
     },
     {
       "data": {
-        "checksum": "3bfb69819bbca110fa33474612db6ec6bfb20d2c2334ff41ac21b6f7179441f7",
-        "contents_checksum": "543b11ef740e32b7013fdecdc0ea02fa076e16972dec18155647fb3f0682d743",
-        "size": 4104,
-        "source": "components/google-cloud-sdk-bq-win-20240503145345.tar.gz",
+        "checksum": "b243aaa62a46e457e684066bcfd7ff777b983e0fe7555b29470a11e4dc55d669",
+        "contents_checksum": "76399a5b63559f930cd71c4f2f9c49ef4cefdeb998d7ef9609d7b714fb32926c",
+        "size": 3999,
+        "source": "components/google-cloud-sdk-bq-win-20240830134514.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1746,6 +1798,7 @@
         "description": "Provides the bq tool for interacting with the BigQuery service.",
         "display_name": "BigQuery Command Line Tool (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "bq-win",
       "is_configuration": false,
       "is_hidden": true,
@@ -1757,108 +1810,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240503145345,
-        "version_string": "2.1.4"
-      }
-    },
-    {
-      "dependencies": [
-        "bundled-python-windows-x86",
-        "bundled-python-windows-x86_64",
-        "bundled-python3",
-        "core"
-      ],
-      "details": {
-        "description": "Provides stand-alone Python 2.7 install.",
-        "display_name": "Bundled Python 2.7"
-      },
-      "id": "bundled-python",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86",
-          "x86_64"
-        ],
-        "operating_systems": [
-          "WINDOWS"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 0,
-        "version_string": "2.7.13"
-      }
-    },
-    {
-      "data": {
-        "checksum": "8b179d2ffd01bd29d3252feb638de41662ad853f4a109143c45cfbeb221d466b",
-        "contents_checksum": "649ff2cbb21688bb04ccf2c6366bff8008975f7b94848fcfd0e2200dfaca442e",
-        "size": 12763722,
-        "source": "components/google-cloud-sdk-bundled-python-windows-x86-20200605144945.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "bundled-python",
-        "bundled-python3",
-        "core"
-      ],
-      "details": {
-        "description": "Provides stand-alone Python 2.7 install.",
-        "display_name": "Bundled Python 2.7 (Platform Specific)"
-      },
-      "id": "bundled-python-windows-x86",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86"
-        ],
-        "operating_systems": [
-          "WINDOWS"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20200605144945,
-        "version_string": "2.7.13"
-      }
-    },
-    {
-      "data": {
-        "checksum": "6345eae40bebdbbce12f0ccf75161a32c040cd017d43aa697a1cf38a237a3a6f",
-        "contents_checksum": "29e7c3624d567ef8f63fad1f6863391b6e0577dc7f9034433ece3fc6949363bc",
-        "size": 13965732,
-        "source": "components/google-cloud-sdk-bundled-python-windows-x86_64-20200605144945.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "bundled-python",
-        "bundled-python3",
-        "core"
-      ],
-      "details": {
-        "description": "Provides stand-alone Python 2.7 install.",
-        "display_name": "Bundled Python 2.7 (Platform Specific)"
-      },
-      "id": "bundled-python-windows-x86_64",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86_64"
-        ],
-        "operating_systems": [
-          "WINDOWS"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20200605144945,
-        "version_string": "2.7.13"
+        "build_number": 20240830134514,
+        "version_string": "2.1.8"
       }
     },
     {
@@ -1871,6 +1824,7 @@
         "description": "Provides stand-alone Python 3.11 install.",
         "display_name": "Bundled Python 3.11"
       },
+      "gdu_only": false,
       "id": "bundled-python3",
       "is_configuration": false,
       "is_hidden": true,
@@ -1887,7 +1841,7 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "3.11.8"
+        "version_string": "3.11.9"
       }
     },
     {
@@ -1896,9 +1850,10 @@
         "core"
       ],
       "details": {
-        "description": "Provides stand-alone Python 3.11.8 installation for UNIX.",
+        "description": "Provides stand-alone Python 3.11.9 installation for UNIX.",
         "display_name": "Bundled Python 3.11"
       },
+      "gdu_only": false,
       "id": "bundled-python3-unix",
       "is_configuration": false,
       "is_hidden": false,
@@ -1914,15 +1869,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "3.11.8"
+        "version_string": "3.11.9"
       }
     },
     {
       "data": {
-        "checksum": "fb1f862cee4cbc9231d9da6be07dc616b9d5f036c7484afced3e0792ed685915",
-        "contents_checksum": "39e7f47fac5b5738596d5b43c8dda500b684cfe85f14f0c7cd37f024e9b7da7c",
-        "size": 77646096,
-        "source": "components/google-cloud-sdk-bundled-python3-unix-linux-x86_64-20240712142834.tar.gz",
+        "checksum": "abfd98bebfbc56c467215ded622ab9ad41e5c5f66b9a00c9c857d08d0880ce40",
+        "contents_checksum": "01f79ef8ab21aca5ee4c57fe2fe8fc7588c87d99842dc1259114fe000659fc91",
+        "size": 77768547,
+        "source": "components/google-cloud-sdk-bundled-python3-unix-linux-x86_64-20240806142304.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1930,9 +1885,10 @@
         "core"
       ],
       "details": {
-        "description": "Provides stand-alone Python 3.11.8 installation for UNIX.",
+        "description": "Provides stand-alone Python 3.11.9 installation for UNIX.",
         "display_name": "Bundled Python 3.11 (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "bundled-python3-unix-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -1947,16 +1903,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240712142834,
-        "version_string": "3.11.8"
+        "build_number": 20240806142304,
+        "version_string": "3.11.9"
       }
     },
     {
       "data": {
-        "checksum": "6b42a2592dc79efb45b3848f58de62866d9fba0d033a8e91aa919be047ee3cb6",
-        "contents_checksum": "6cce2af1b3947deeff09b5adce78ef1c6b39716ce2ef27c58b48c14408b2e3a0",
-        "size": 20457544,
-        "source": "components/google-cloud-sdk-bundled-python3-windows-x86-20240315155000.tar.gz",
+        "checksum": "11577b12f66f642f20530a1d14193c32f2942701d20dc52472dae31e555c737e",
+        "contents_checksum": "d42ff2a914095d101dd3009ca855353baf0f9ad9737b07821bc3470c67fd9fb3",
+        "size": 20675117,
+        "source": "components/google-cloud-sdk-bundled-python3-windows-x86-20240830134514.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1967,6 +1923,7 @@
         "description": "Provides stand-alone Python 3.11 install.",
         "display_name": "Bundled Python 3.11 (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "bundled-python3-windows-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -1981,16 +1938,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240315155000,
-        "version_string": "3.11.8"
+        "build_number": 20240830134514,
+        "version_string": "3.11.9"
       }
     },
     {
       "data": {
-        "checksum": "22a2f8a7370780239ed00ef8771729318b3301e498afba74ef27f300d3b29ec1",
-        "contents_checksum": "9b781d6ff139270cd317f233e448c88d2b54ef3d05970b2c765540485acf1451",
-        "size": 22664923,
-        "source": "components/google-cloud-sdk-bundled-python3-windows-x86_64-20240315155000.tar.gz",
+        "checksum": "70bf9529f62e655b4560293970920aeeb707496a1fff9b729faefc93b9f7c444",
+        "contents_checksum": "f1f45ca6b66efb29c16a23f8dbbe8496901faac1705a8f3b33bac5a881efe6ec",
+        "size": 23018167,
+        "source": "components/google-cloud-sdk-bundled-python3-windows-x86_64-20240830134514.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2001,6 +1958,7 @@
         "description": "Provides stand-alone Python 3.11 install.",
         "display_name": "Bundled Python 3.11 (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "bundled-python3-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -2015,8 +1973,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240315155000,
-        "version_string": "3.11.8"
+        "build_number": 20240830134514,
+        "version_string": "3.11.9"
       }
     },
     {
@@ -2034,6 +1992,7 @@
         "description": "Provides the cbt tool for interacting with the Cloud Bigtable service.",
         "display_name": "Cloud Bigtable Command Line Tool"
       },
+      "gdu_only": true,
       "id": "cbt",
       "is_configuration": false,
       "is_hidden": false,
@@ -2053,15 +2012,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.21.0"
+        "version_string": "1.22.0"
       }
     },
     {
       "data": {
-        "checksum": "3d1713cc5a17d36f806a7313ec68032373c6ef71179e19f383fcc0274aee88a9",
-        "contents_checksum": "dcf1b9502101268ce05abe93970b1f63b56beb325e2e1d9f33f4414cae4aec10",
-        "size": 17871065,
-        "source": "components/google-cloud-sdk-cbt-darwin-arm-20240624182041.tar.gz",
+        "checksum": "161d9918c898e422c4f36838c13e515b92208428e8c4a602d8cb1e492fcdb16e",
+        "contents_checksum": "69ce6ab3b44bb669e61529c82927c17af971148620814edc11162d5255c94654",
+        "size": 18821500,
+        "source": "components/google-cloud-sdk-cbt-darwin-arm-20240823153932.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2071,6 +2030,7 @@
         "description": "Provides the cbt tool for interacting with the Cloud Bigtable service.",
         "display_name": "Cloud Bigtable Command Line Tool (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "cbt-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -2085,8 +2045,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240624182041,
-        "version_string": "1.21.0"
+        "build_number": 20240823153932,
+        "version_string": "1.22.0"
       }
     },
     {
@@ -2104,6 +2064,7 @@
         "description": "Provides the cbt tool for interacting with the Cloud Bigtable service.",
         "display_name": "Cloud Bigtable Command Line Tool (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "cbt-darwin-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -2124,10 +2085,10 @@
     },
     {
       "data": {
-        "checksum": "4437e990cf658b31aa184e4e5d2b06a6b0b6b08ff98bb84f7877dbc8e3c69ed7",
-        "contents_checksum": "51fb420da739dde8534ee1bbe419aee62520db2b8e7393ad4bbc1fc8b41defe4",
-        "size": 18668186,
-        "source": "components/google-cloud-sdk-cbt-darwin-x86_64-20240624182041.tar.gz",
+        "checksum": "0da4f23648181eedb850e055c907812fefc1dfde9cce2dee471050f645171382",
+        "contents_checksum": "0ab6622f1c0045d078cfffc74e035f85c57cefc8f03e455a5b0aba841fe5d517",
+        "size": 19603578,
+        "source": "components/google-cloud-sdk-cbt-darwin-x86_64-20240823153932.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2137,6 +2098,7 @@
         "description": "Provides the cbt tool for interacting with the Cloud Bigtable service.",
         "display_name": "Cloud Bigtable Command Line Tool (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "cbt-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -2151,16 +2113,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240624182041,
-        "version_string": "1.21.0"
+        "build_number": 20240823153932,
+        "version_string": "1.22.0"
       }
     },
     {
       "data": {
-        "checksum": "0dab71da969b9cf86f79793773e30406e2f6913774660083378235627c007b94",
-        "contents_checksum": "c928b188894801fa7d2367712fcbcb7c788d0650d975bbf36e60d19799a91101",
-        "size": 17394282,
-        "source": "components/google-cloud-sdk-cbt-linux-arm-20240624182041.tar.gz",
+        "checksum": "90720349954a12b375f2506d62754f942c788e2fcf5fce9b2e1d3329a1bede0c",
+        "contents_checksum": "224babcc9767c1e4bd974887dc9c961b19dca6fd888b6ad9c73bf5c1886e4d91",
+        "size": 18178427,
+        "source": "components/google-cloud-sdk-cbt-linux-arm-20240823153932.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2170,6 +2132,7 @@
         "description": "Provides the cbt tool for interacting with the Cloud Bigtable service.",
         "display_name": "Cloud Bigtable Command Line Tool (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "cbt-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -2184,16 +2147,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240624182041,
-        "version_string": "1.21.0"
+        "build_number": 20240823153932,
+        "version_string": "1.22.0"
       }
     },
     {
       "data": {
-        "checksum": "911a85bb4a86bda2d13d00ecec45a9d48ca105ad2d8f14c32dd98f7da65522ee",
-        "contents_checksum": "fd7dc528702f1f66086d83867737b3813ccfcc958cd841602afd7228b3231d41",
-        "size": 17275734,
-        "source": "components/google-cloud-sdk-cbt-linux-x86-20240624182041.tar.gz",
+        "checksum": "d246c378b7614a7ac7c47bf4d7e11c54869335b7e2d37f27a781e794d23c2824",
+        "contents_checksum": "4d824111595e4b11d0e2533428277cba49663a9e76b18cd6f2d5925223a7721d",
+        "size": 17979307,
+        "source": "components/google-cloud-sdk-cbt-linux-x86-20240823153932.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2203,6 +2166,7 @@
         "description": "Provides the cbt tool for interacting with the Cloud Bigtable service.",
         "display_name": "Cloud Bigtable Command Line Tool (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "cbt-linux-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -2217,16 +2181,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240624182041,
-        "version_string": "1.21.0"
+        "build_number": 20240823153932,
+        "version_string": "1.22.0"
       }
     },
     {
       "data": {
-        "checksum": "f1395612e02e4a10c8b381d388af26dc6463ade27bdf1fb8135fff82ce1f7f7a",
-        "contents_checksum": "7c5b9a2019d706ba0bfbf32f030472e6bc8630cfc72f14fbdbf3904eaf2a9dee",
-        "size": 18570041,
-        "source": "components/google-cloud-sdk-cbt-linux-x86_64-20240624182041.tar.gz",
+        "checksum": "b05c7bd1d24a0f60663d1bfc4133096c42beb251f5cfc389ffe72aa807cee025",
+        "contents_checksum": "01c561c96c2eebd9924d161eccc8806b385f047da0369f6e598aca93cd5ea44c",
+        "size": 19333762,
+        "source": "components/google-cloud-sdk-cbt-linux-x86_64-20240823153932.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2236,6 +2200,7 @@
         "description": "Provides the cbt tool for interacting with the Cloud Bigtable service.",
         "display_name": "Cloud Bigtable Command Line Tool (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "cbt-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -2250,16 +2215,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240624182041,
-        "version_string": "1.21.0"
+        "build_number": 20240823153932,
+        "version_string": "1.22.0"
       }
     },
     {
       "data": {
-        "checksum": "53cb4fc8f903c3deb266f48a364f0591e5ba38e4e9640a18c205c4c01da95e10",
-        "contents_checksum": "506dfe72815e11ff50d4f4c21dbb91b3c7fd8908e0fe598888599c4d18a1a86b",
-        "size": 17698876,
-        "source": "components/google-cloud-sdk-cbt-windows-x86-20240624182041.tar.gz",
+        "checksum": "e85042dc647c143a66d0dcebb827a6ee13f6e00d98dc24d49b6194602d6fdd74",
+        "contents_checksum": "7293621c8b8c3dcf5db0f3885932ca6f8ff0af51ea2c9b594db28bd282fcddca",
+        "size": 18404340,
+        "source": "components/google-cloud-sdk-cbt-windows-x86-20240823153932.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2269,6 +2234,7 @@
         "description": "Provides the cbt tool for interacting with the Cloud Bigtable service.",
         "display_name": "Cloud Bigtable Command Line Tool (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "cbt-windows-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -2283,16 +2249,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240624182041,
-        "version_string": "1.21.0"
+        "build_number": 20240823153932,
+        "version_string": "1.22.0"
       }
     },
     {
       "data": {
-        "checksum": "fefefe5120b24b0e685c281b8ffafb49566c117f5b1b74b6f44e0a56d35e72a9",
-        "contents_checksum": "ce6d3970696fcabd56d9e569030353d03d312e6e819163766a38af9aafbd825b",
-        "size": 18831679,
-        "source": "components/google-cloud-sdk-cbt-windows-x86_64-20240624182041.tar.gz",
+        "checksum": "3254d3680eb76946c43afe61181295864aa3f31f0e94c27c286f4221563a829b",
+        "contents_checksum": "a5fe7eba35090d213a194c34b610c8443778d238e6278ded7119fa350646b7a7",
+        "size": 19605578,
+        "source": "components/google-cloud-sdk-cbt-windows-x86_64-20240823153932.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2302,6 +2268,7 @@
         "description": "Provides the cbt tool for interacting with the Cloud Bigtable service.",
         "display_name": "Cloud Bigtable Command Line Tool (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "cbt-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -2316,8 +2283,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240624182041,
-        "version_string": "1.21.0"
+        "build_number": 20240823153932,
+        "version_string": "1.22.0"
       }
     },
     {
@@ -2330,6 +2297,7 @@
         "description": "Provides cloud-build-local executable.  See https://github.com/GoogleCloudPlatform/cloud-build-local",
         "display_name": "Google Cloud Build Local Builder"
       },
+      "gdu_only": true,
       "id": "cloud-build-local",
       "is_configuration": false,
       "is_hidden": true,
@@ -2365,6 +2333,7 @@
         "description": "Provides cloud-build-local executable.  See https://github.com/GoogleCloudPlatform/cloud-build-local",
         "display_name": "Google Cloud Build Local Builder (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "cloud-build-local-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -2398,6 +2367,7 @@
         "description": "Provides cloud-build-local executable.  See https://github.com/GoogleCloudPlatform/cloud-build-local",
         "display_name": "Google Cloud Build Local Builder (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "cloud-build-local-linux-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -2431,6 +2401,7 @@
         "description": "Provides cloud-build-local executable.  See https://github.com/GoogleCloudPlatform/cloud-build-local",
         "display_name": "Google Cloud Build Local Builder (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "cloud-build-local-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -2464,6 +2435,7 @@
         "description": "Provides a local emulator of Cloud Datastore.",
         "display_name": "Cloud Datastore Emulator"
       },
+      "gdu_only": false,
       "id": "cloud-datastore-emulator",
       "is_configuration": false,
       "is_hidden": false,
@@ -2477,10 +2449,10 @@
     },
     {
       "data": {
-        "checksum": "0f7a96ab1d83ba0e4f53149c6cfc555dfd80be065a4ca966b101feb27fd2061a",
-        "contents_checksum": "2a20a45ed2b832217af8be6ab9155a3aa718ae60eed21acc19a93aee536884f6",
-        "size": 47379482,
-        "source": "components/google-cloud-sdk-cloud-firestore-emulator-20240524155722.tar.gz",
+        "checksum": "708013ee1eb1fc34fc1b33e8b562e7c276e95749685050f347af0002d96be9ef",
+        "contents_checksum": "c26bdf735c3b31bec987291b9716851c02326e1ce5d425f2bdf78bc675dc1955",
+        "size": 48564778,
+        "source": "components/google-cloud-sdk-cloud-firestore-emulator-20240816183020.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2490,6 +2462,7 @@
         "description": "Provides a local emulator of Cloud Firestore.",
         "display_name": "Cloud Firestore Emulator"
       },
+      "gdu_only": false,
       "id": "cloud-firestore-emulator",
       "is_configuration": false,
       "is_hidden": false,
@@ -2497,8 +2470,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20240524155722,
-        "version_string": "1.19.7"
+        "build_number": 20240816183020,
+        "version_string": "1.19.8"
       }
     },
     {
@@ -2513,6 +2486,7 @@
         "description": "Provides cloud-run-proxy executable. See https://github.com/GoogleCloudPlatform/cloud-run-proxy",
         "display_name": "Cloud Run Proxy"
       },
+      "gdu_only": false,
       "id": "cloud-run-proxy",
       "is_configuration": false,
       "is_hidden": false,
@@ -2549,6 +2523,7 @@
         "description": "Provides cloud-run-proxy executable. See https://github.com/GoogleCloudPlatform/cloud-run-proxy",
         "display_name": "Cloud Run Proxy (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "cloud-run-proxy-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -2582,6 +2557,7 @@
         "description": "Provides cloud-run-proxy executable. See https://github.com/GoogleCloudPlatform/cloud-run-proxy",
         "display_name": "Cloud Run Proxy (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "cloud-run-proxy-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -2615,6 +2591,7 @@
         "description": "Provides cloud-run-proxy executable. See https://github.com/GoogleCloudPlatform/cloud-run-proxy",
         "display_name": "Cloud Run Proxy (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "cloud-run-proxy-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -2648,6 +2625,7 @@
         "description": "Provides cloud-run-proxy executable. See https://github.com/GoogleCloudPlatform/cloud-run-proxy",
         "display_name": "Cloud Run Proxy (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "cloud-run-proxy-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -2681,6 +2659,7 @@
         "description": "Provides cloud-run-proxy executable. See https://github.com/GoogleCloudPlatform/cloud-run-proxy",
         "display_name": "Cloud Run Proxy (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "cloud-run-proxy-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -2708,6 +2687,7 @@
         "description": "Provides a local emulator of Cloud Spanner.",
         "display_name": "Cloud Spanner Emulator"
       },
+      "gdu_only": false,
       "id": "cloud-spanner-emulator",
       "is_configuration": false,
       "is_hidden": false,
@@ -2723,15 +2703,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.5.19"
+        "version_string": "1.5.23"
       }
     },
     {
       "data": {
-        "checksum": "348756460ed8945f115b3f07163f36ea220595f13b0ec6f47ee803266f0f4b3d",
-        "contents_checksum": "ab4a339f052251c4c217f41ea0a69332477a47baaa688f664cddbfbca67b246e",
-        "size": 38355144,
-        "source": "components/google-cloud-sdk-cloud-spanner-emulator-linux-x86_64-20240624182041.tar.gz",
+        "checksum": "ac8b8cce33466c5ddd1b73904a9982eb3fba3a138224b4e95d416f7c03af8b39",
+        "contents_checksum": "8b30e0ca4efc137855976e4feaf16e7a720253039c6d95b35e9a8f106cea5cd2",
+        "size": 38917279,
+        "source": "components/google-cloud-sdk-cloud-spanner-emulator-linux-x86_64-20240830134514.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2742,6 +2722,7 @@
         "description": "Provides a local emulator of Cloud Spanner.",
         "display_name": "Cloud Spanner Emulator (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "cloud-spanner-emulator-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -2756,8 +2737,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240624182041,
-        "version_string": "1.5.19"
+        "build_number": 20240830134514,
+        "version_string": "1.5.23"
       }
     },
     {
@@ -2774,6 +2755,7 @@
         "description": "Provides cloud-sql-proxy executable. See https://github.com/GoogleCloudPlatform/cloud-sql-proxy",
         "display_name": "Cloud SQL Proxy v2"
       },
+      "gdu_only": false,
       "id": "cloud-sql-proxy",
       "is_configuration": false,
       "is_hidden": false,
@@ -2811,6 +2793,7 @@
         "description": "Provides cloud-sql-proxy executable. See https://github.com/GoogleCloudPlatform/cloud-sql-proxy",
         "display_name": "Cloud SQL Proxy v2 (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "cloud-sql-proxy-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -2844,6 +2827,7 @@
         "description": "Provides cloud-sql-proxy executable. See https://github.com/GoogleCloudPlatform/cloud-sql-proxy",
         "display_name": "Cloud SQL Proxy v2 (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "cloud-sql-proxy-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -2877,6 +2861,7 @@
         "description": "Provides cloud-sql-proxy executable. See https://github.com/GoogleCloudPlatform/cloud-sql-proxy",
         "display_name": "Cloud SQL Proxy v2 (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "cloud-sql-proxy-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -2910,6 +2895,7 @@
         "description": "Provides cloud-sql-proxy executable. See https://github.com/GoogleCloudPlatform/cloud-sql-proxy",
         "display_name": "Cloud SQL Proxy v2 (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "cloud-sql-proxy-linux-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -2943,6 +2929,7 @@
         "description": "Provides cloud-sql-proxy executable. See https://github.com/GoogleCloudPlatform/cloud-sql-proxy",
         "display_name": "Cloud SQL Proxy v2 (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "cloud-sql-proxy-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -2976,6 +2963,7 @@
         "description": "Provides cloud-sql-proxy executable. See https://github.com/GoogleCloudPlatform/cloud-sql-proxy",
         "display_name": "Cloud SQL Proxy v2 (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "cloud-sql-proxy-windows-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -3009,6 +2997,7 @@
         "description": "Provides cloud-sql-proxy executable. See https://github.com/GoogleCloudPlatform/cloud-sql-proxy",
         "display_name": "Cloud SQL Proxy v2 (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "cloud-sql-proxy-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -3041,6 +3030,7 @@
         "description": "Provides cloud_sql_proxy executable. See https://github.com/GoogleCloudPlatform/cloudsql-proxy",
         "display_name": "Cloud SQL Proxy"
       },
+      "gdu_only": true,
       "id": "cloud_sql_proxy",
       "is_configuration": false,
       "is_hidden": true,
@@ -3078,6 +3068,7 @@
         "description": "Provides cloud_sql_proxy executable. See https://github.com/GoogleCloudPlatform/cloudsql-proxy",
         "display_name": "Cloud SQL Proxy (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "cloud_sql_proxy-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -3111,6 +3102,7 @@
         "description": "Provides cloud_sql_proxy executable. See https://github.com/GoogleCloudPlatform/cloudsql-proxy",
         "display_name": "Cloud SQL Proxy (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "cloud_sql_proxy-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -3144,6 +3136,7 @@
         "description": "Provides cloud_sql_proxy executable. See https://github.com/GoogleCloudPlatform/cloudsql-proxy",
         "display_name": "Cloud SQL Proxy (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "cloud_sql_proxy-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -3177,6 +3170,7 @@
         "description": "Provides cloud_sql_proxy executable. See https://github.com/GoogleCloudPlatform/cloudsql-proxy",
         "display_name": "Cloud SQL Proxy (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "cloud_sql_proxy-linux-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -3210,6 +3204,7 @@
         "description": "Provides cloud_sql_proxy executable. See https://github.com/GoogleCloudPlatform/cloudsql-proxy",
         "display_name": "Cloud SQL Proxy (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "cloud_sql_proxy-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -3243,6 +3238,7 @@
         "description": "Provides cloud_sql_proxy executable. See https://github.com/GoogleCloudPlatform/cloudsql-proxy",
         "display_name": "Cloud SQL Proxy (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "cloud_sql_proxy-windows-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -3276,6 +3272,7 @@
         "description": "Provides cloud_sql_proxy executable. See https://github.com/GoogleCloudPlatform/cloudsql-proxy",
         "display_name": "Cloud SQL Proxy (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "cloud_sql_proxy-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -3306,6 +3303,7 @@
         "description": "Google Cloud Config Connector. See https://cloud.google.com/config-connector/docs/overview",
         "display_name": "config-connector"
       },
+      "gdu_only": true,
       "id": "config-connector",
       "is_configuration": false,
       "is_hidden": false,
@@ -3342,6 +3340,7 @@
         "description": "Google Cloud Config Connector. See https://cloud.google.com/config-connector/docs/overview",
         "display_name": "config-connector (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "config-connector-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -3375,6 +3374,7 @@
         "description": "Google Cloud Config Connector. See https://cloud.google.com/config-connector/docs/overview",
         "display_name": "config-connector (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "config-connector-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -3408,6 +3408,7 @@
         "description": "Google Cloud Config Connector. See https://cloud.google.com/config-connector/docs/overview",
         "display_name": "config-connector (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "config-connector-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -3441,6 +3442,7 @@
         "description": "Google Cloud Config Connector. See https://cloud.google.com/config-connector/docs/overview",
         "display_name": "config-connector (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "config-connector-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -3474,6 +3476,7 @@
         "description": "Google Cloud Config Connector. See https://cloud.google.com/config-connector/docs/overview",
         "display_name": "config-connector (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "config-connector-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -3494,10 +3497,10 @@
     },
     {
       "data": {
-        "checksum": "ae3adb2a9e4ccfba6b0d55457ba91e349a8cbeec5d667556c1e4a21109420394",
-        "contents_checksum": "8e708148fcae335c224df37c7c45ff44278fa12bb0b9d42ef396c61962ee6309",
-        "size": 20088401,
-        "source": "components/google-cloud-sdk-core-20240719191136.tar.gz",
+        "checksum": "c6f0d392c3c760bb03ce0d47f88011ec19f77e319319f6b9e468d92aa9be0b50",
+        "contents_checksum": "fd08abc11ea832085782f21f3e16a6aae190c0f899bd05dff8b127feb96005a9",
+        "size": 20816315,
+        "source": "components/google-cloud-sdk-core-20240906153039.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3511,6 +3514,7 @@
         "description": "Handles all core functionality for the Google Cloud CLI.",
         "display_name": "Google Cloud CLI Core Libraries"
       },
+      "gdu_only": false,
       "id": "core",
       "is_configuration": false,
       "is_hidden": false,
@@ -3518,16 +3522,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20240719191136,
-        "version_string": "2024.07.19"
+        "build_number": 20240906153039,
+        "version_string": "2024.09.06"
       }
     },
     {
       "data": {
-        "checksum": "b7f76cd9c7f391d8504d31fba7c180b7c3028646c0efda8fafdb1abd13056917",
-        "contents_checksum": "35b7e083b5dc365a7f2ff9fac444ad23ddfae564c22296c502183ee4eb9fab00",
-        "size": 2410,
-        "source": "components/google-cloud-sdk-core-nix-20240106004423.tar.gz",
+        "checksum": "197ac1b099e234bdc6e470083357fb6da39359bf43cea591acbb49812650a987",
+        "contents_checksum": "de33f987aac09df44d040f88a497a83c34d5fe5a94af0c8245264e4fdcb95ea6",
+        "size": 2306,
+        "source": "components/google-cloud-sdk-core-nix-20240830134514.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3540,6 +3544,7 @@
         "description": "Handles all core functionality for the Google Cloud CLI.",
         "display_name": "Google Cloud CLI Core Libraries (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "core-nix",
       "is_configuration": false,
       "is_hidden": true,
@@ -3554,8 +3559,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240106004423,
-        "version_string": "2024.01.06"
+        "build_number": 20240830134514,
+        "version_string": "2024.08.30"
       }
     },
     {
@@ -3576,6 +3581,7 @@
         "description": "Handles all core functionality for the Google Cloud CLI.",
         "display_name": "Google Cloud CLI Core Libraries (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "core-win",
       "is_configuration": false,
       "is_hidden": true,
@@ -3605,6 +3611,7 @@
         "description": "Provides docker-credential-gcr executable. See https://github.com/GoogleCloudPlatform/docker-credential-gcr",
         "display_name": "Google Container Registry's Docker credential helper"
       },
+      "gdu_only": false,
       "id": "docker-credential-gcr",
       "is_configuration": false,
       "is_hidden": false,
@@ -3642,6 +3649,7 @@
         "description": "Provides docker-credential-gcr executable. See https://github.com/GoogleCloudPlatform/docker-credential-gcr",
         "display_name": "Google Container Registry's Docker credential helper (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "docker-credential-gcr-darwin-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -3675,6 +3683,7 @@
         "description": "Provides docker-credential-gcr executable. See https://github.com/GoogleCloudPlatform/docker-credential-gcr",
         "display_name": "Google Container Registry's Docker credential helper (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "docker-credential-gcr-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -3708,6 +3717,7 @@
         "description": "Provides docker-credential-gcr executable. See https://github.com/GoogleCloudPlatform/docker-credential-gcr",
         "display_name": "Google Container Registry's Docker credential helper (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "docker-credential-gcr-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -3741,6 +3751,7 @@
         "description": "Provides docker-credential-gcr executable. See https://github.com/GoogleCloudPlatform/docker-credential-gcr",
         "display_name": "Google Container Registry's Docker credential helper (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "docker-credential-gcr-linux-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -3774,6 +3785,7 @@
         "description": "Provides docker-credential-gcr executable. See https://github.com/GoogleCloudPlatform/docker-credential-gcr",
         "display_name": "Google Container Registry's Docker credential helper (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "docker-credential-gcr-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -3807,6 +3819,7 @@
         "description": "Provides docker-credential-gcr executable. See https://github.com/GoogleCloudPlatform/docker-credential-gcr",
         "display_name": "Google Container Registry's Docker credential helper (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "docker-credential-gcr-windows-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -3840,6 +3853,7 @@
         "description": "Provides docker-credential-gcr executable. See https://github.com/GoogleCloudPlatform/docker-credential-gcr",
         "display_name": "Google Container Registry's Docker credential helper (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "docker-credential-gcr-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -3869,6 +3883,7 @@
         "description": "The enterprise-certificate-proxy component is used for certificate based access to Google Cloud resources. See https://github.com/googleapis/enterprise-certificate-proxy for more information.",
         "display_name": "enterprise-certificate-proxy"
       },
+      "gdu_only": true,
       "id": "enterprise-certificate-proxy",
       "is_configuration": false,
       "is_hidden": false,
@@ -3905,6 +3920,7 @@
         "description": "The enterprise-certificate-proxy component is used for certificate based access to Google Cloud resources. See https://github.com/googleapis/enterprise-certificate-proxy for more information.",
         "display_name": "enterprise-certificate-proxy (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "enterprise-certificate-proxy-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -3938,6 +3954,7 @@
         "description": "The enterprise-certificate-proxy component is used for certificate based access to Google Cloud resources. See https://github.com/googleapis/enterprise-certificate-proxy for more information.",
         "display_name": "enterprise-certificate-proxy (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "enterprise-certificate-proxy-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -3971,6 +3988,7 @@
         "description": "The enterprise-certificate-proxy component is used for certificate based access to Google Cloud resources. See https://github.com/googleapis/enterprise-certificate-proxy for more information.",
         "display_name": "enterprise-certificate-proxy (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "enterprise-certificate-proxy-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -4004,6 +4022,7 @@
         "description": "The enterprise-certificate-proxy component is used for certificate based access to Google Cloud resources. See https://github.com/googleapis/enterprise-certificate-proxy for more information.",
         "display_name": "enterprise-certificate-proxy (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "enterprise-certificate-proxy-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -4030,6 +4049,7 @@
         "description": "Default set of gcloud commands.",
         "display_name": "Default set of gcloud commands"
       },
+      "gdu_only": false,
       "id": "gcloud",
       "is_configuration": false,
       "is_hidden": true,
@@ -4055,6 +4075,7 @@
         "description": "Command line tool that calculates CRC32C hashes on local files.",
         "display_name": "Google Cloud CRC32C Hash Tool"
       },
+      "gdu_only": false,
       "id": "gcloud-crc32c",
       "is_configuration": false,
       "is_hidden": false,
@@ -4092,6 +4113,7 @@
         "description": "Command line tool that calculates CRC32C hashes on local files.",
         "display_name": "Google Cloud CRC32C Hash Tool (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "gcloud-crc32c-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -4125,6 +4147,7 @@
         "description": "Command line tool that calculates CRC32C hashes on local files.",
         "display_name": "Google Cloud CRC32C Hash Tool (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "gcloud-crc32c-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -4158,6 +4181,7 @@
         "description": "Command line tool that calculates CRC32C hashes on local files.",
         "display_name": "Google Cloud CRC32C Hash Tool (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "gcloud-crc32c-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -4191,6 +4215,7 @@
         "description": "Command line tool that calculates CRC32C hashes on local files.",
         "display_name": "Google Cloud CRC32C Hash Tool (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "gcloud-crc32c-linux-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -4224,6 +4249,7 @@
         "description": "Command line tool that calculates CRC32C hashes on local files.",
         "display_name": "Google Cloud CRC32C Hash Tool (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "gcloud-crc32c-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -4257,6 +4283,7 @@
         "description": "Command line tool that calculates CRC32C hashes on local files.",
         "display_name": "Google Cloud CRC32C Hash Tool (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "gcloud-crc32c-windows-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -4290,6 +4317,7 @@
         "description": "Command line tool that calculates CRC32C hashes on local files.",
         "display_name": "Google Cloud CRC32C Hash Tool (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "gcloud-crc32c-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -4310,10 +4338,10 @@
     },
     {
       "data": {
-        "checksum": "c0c348262e6e0cf59e569551ea49f32397af64456c4b177cde10769837affdcb",
-        "contents_checksum": "cbe989aff03e61af3e43395fa240ddc702451d928eb10a2ccffa713b27180d12",
-        "size": 17417303,
-        "source": "components/google-cloud-sdk-gcloud-deps-20240712142834.tar.gz",
+        "checksum": "97b7d739d37f7189c1630cccd1567aa9ce2f429a469b96178fbda7bce0972704",
+        "contents_checksum": "cbf91e06fc39d3cd7df3cf5ed31a77c84a3eb2ba6eb5ae9dcc34aacc8f5d0cd0",
+        "size": 17424388,
+        "source": "components/google-cloud-sdk-gcloud-deps-20240806142304.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4329,6 +4357,7 @@
         "description": "Set of third_party gcloud cli dependencies.",
         "display_name": "gcloud cli dependencies"
       },
+      "gdu_only": false,
       "id": "gcloud-deps",
       "is_configuration": false,
       "is_hidden": true,
@@ -4336,8 +4365,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20240712142834,
-        "version_string": "2024.07.12"
+        "build_number": 20240806142304,
+        "version_string": "2024.08.06"
       }
     },
     {
@@ -4356,6 +4385,7 @@
         "description": "Set of third_party gcloud cli dependencies.",
         "display_name": "gcloud cli dependencies (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "gcloud-deps-darwin-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -4390,6 +4420,7 @@
         "description": "Set of third_party gcloud cli dependencies.",
         "display_name": "gcloud cli dependencies (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "gcloud-deps-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -4424,6 +4455,7 @@
         "description": "Set of third_party gcloud cli dependencies.",
         "display_name": "gcloud cli dependencies (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "gcloud-deps-linux-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -4458,6 +4490,7 @@
         "description": "Set of third_party gcloud cli dependencies.",
         "display_name": "gcloud cli dependencies (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "gcloud-deps-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -4492,6 +4525,7 @@
         "description": "Set of third_party gcloud cli dependencies.",
         "display_name": "gcloud cli dependencies (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "gcloud-deps-windows-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -4526,6 +4560,7 @@
         "description": "Set of third_party gcloud cli dependencies.",
         "display_name": "gcloud cli dependencies (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "gcloud-deps-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -4553,6 +4588,7 @@
         "description": "Man pages for gcloud commands.",
         "display_name": "Man pages"
       },
+      "gdu_only": false,
       "id": "gcloud-man-pages",
       "is_configuration": false,
       "is_hidden": true,
@@ -4573,10 +4609,10 @@
     },
     {
       "data": {
-        "checksum": "146b28c492f0d9d9b61dddf900e283d8574780c50b371454186be6059de9090c",
-        "contents_checksum": "0949914541210ca57cdf03cdc92a1d46421148628fc886fbaef65e5a2e16cd0c",
-        "size": 7076612,
-        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20240719191136.tar.gz",
+        "checksum": "f2d1e365ef5004a9e099f63b863ef4bf99e48b5d1b3c5ae8f10dfe3525642c8d",
+        "contents_checksum": "6d327392f385c820f2f937c0a1b1da6649fd9c7cadd9c43540b4e4668cc41fd5",
+        "size": 7235706,
+        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20240906153039.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4587,6 +4623,7 @@
         "description": "Man pages for gcloud commands.",
         "display_name": "Man pages (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "gcloud-man-pages-nix",
       "is_configuration": false,
       "is_hidden": true,
@@ -4601,7 +4638,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240719191136,
+        "build_number": 20240906153039,
         "version_string": ""
       }
     },
@@ -4619,6 +4656,7 @@
         "description": "The auth plugin for Kubectl on GKE.",
         "display_name": "gke-gcloud-auth-plugin"
       },
+      "gdu_only": false,
       "id": "gke-gcloud-auth-plugin",
       "is_configuration": false,
       "is_hidden": false,
@@ -4656,6 +4694,7 @@
         "description": "The auth plugin for Kubectl on GKE.",
         "display_name": "gke-gcloud-auth-plugin (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "gke-gcloud-auth-plugin-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -4689,6 +4728,7 @@
         "description": "The auth plugin for Kubectl on GKE.",
         "display_name": "gke-gcloud-auth-plugin (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "gke-gcloud-auth-plugin-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -4722,6 +4762,7 @@
         "description": "The auth plugin for Kubectl on GKE.",
         "display_name": "gke-gcloud-auth-plugin (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "gke-gcloud-auth-plugin-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -4755,6 +4796,7 @@
         "description": "The auth plugin for Kubectl on GKE.",
         "display_name": "gke-gcloud-auth-plugin (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "gke-gcloud-auth-plugin-linux-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -4788,6 +4830,7 @@
         "description": "The auth plugin for Kubectl on GKE.",
         "display_name": "gke-gcloud-auth-plugin (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "gke-gcloud-auth-plugin-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -4821,6 +4864,7 @@
         "description": "The auth plugin for Kubectl on GKE.",
         "display_name": "gke-gcloud-auth-plugin (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "gke-gcloud-auth-plugin-windows-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -4854,6 +4898,7 @@
         "description": "The auth plugin for Kubectl on GKE.",
         "display_name": "gke-gcloud-auth-plugin (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "gke-gcloud-auth-plugin-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -4889,6 +4934,7 @@
         "description": "Provides the gsutil tool for interacting with Google Cloud Storage.",
         "display_name": "Cloud Storage Command Line Tool"
       },
+      "gdu_only": true,
       "id": "gsutil",
       "is_configuration": false,
       "is_hidden": false,
@@ -4902,10 +4948,10 @@
     },
     {
       "data": {
-        "checksum": "0e203c936ca846514c498e1bf3f18ecfd8f4e031eb65f1f915812fa31824d246",
-        "contents_checksum": "023019da3e1594d499efe2047aa7069fd138fba4022da534f245de4a9b25597c",
-        "size": 2042,
-        "source": "components/google-cloud-sdk-gsutil-nix-20240106004423.tar.gz",
+        "checksum": "a896e2401419d2767ad444547bc89e80d08af925b282383035de8cb75ebe6bc0",
+        "contents_checksum": "9fea4d1cb560bfc47fc80d4982fd886b4c283530b79fbd90bc1955003169996c",
+        "size": 1928,
+        "source": "components/google-cloud-sdk-gsutil-nix-20240830134514.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4916,6 +4962,7 @@
         "description": "Provides the gsutil tool for interacting with Google Cloud Storage.",
         "display_name": "Cloud Storage Command Line Tool (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "gsutil-nix",
       "is_configuration": false,
       "is_hidden": true,
@@ -4930,16 +4977,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240106004423,
-        "version_string": "5.27"
+        "build_number": 20240830134514,
+        "version_string": "5.30"
       }
     },
     {
       "data": {
-        "checksum": "8b63a83d67b850db7e46f468c9a5370bcdf67aa826c39e5d686c1154e378cf27",
-        "contents_checksum": "0f40962ad671c9f7eb0c6d0d9fe2ea0cfa406fa550764864959335988172d5e6",
-        "size": 4160,
-        "source": "components/google-cloud-sdk-gsutil-win-20240226203415.tar.gz",
+        "checksum": "5498449c9d5918d70aee2f40072fd493f5b5fcc2f86dccfbf71537e01b8a874b",
+        "contents_checksum": "5a3078a14d39ea2176019f1b6942be3ff8d0cee80501cc30f1ca5065b5069e89",
+        "size": 4050,
+        "source": "components/google-cloud-sdk-gsutil-win-20240830134514.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4950,6 +4997,7 @@
         "description": "Provides the gsutil tool for interacting with Google Cloud Storage.",
         "display_name": "Cloud Storage Command Line Tool (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "gsutil-win",
       "is_configuration": false,
       "is_hidden": true,
@@ -4961,8 +5009,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240226203415,
-        "version_string": "5.27"
+        "build_number": 20240830134514,
+        "version_string": "5.30"
       }
     },
     {
@@ -4973,6 +5021,7 @@
         "description": "Performs database migrations to Cloud Spanner databases.",
         "display_name": "Cloud Spanner Migration Tool"
       },
+      "gdu_only": true,
       "id": "harbourbridge",
       "is_configuration": false,
       "is_hidden": false,
@@ -5006,6 +5055,7 @@
         "description": "Performs database migrations to Cloud Spanner databases.",
         "display_name": "Cloud Spanner Migration Tool (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "harbourbridge-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -5035,6 +5085,7 @@
         "description": "Support tool for Cloud Service Mesh.",
         "display_name": "istioctl"
       },
+      "gdu_only": true,
       "id": "istioctl",
       "is_configuration": false,
       "is_hidden": false,
@@ -5070,6 +5121,7 @@
         "description": "Support tool for Cloud Service Mesh.",
         "display_name": "istioctl (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "istioctl-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -5103,6 +5155,7 @@
         "description": "Support tool for Cloud Service Mesh.",
         "display_name": "istioctl (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "istioctl-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -5136,6 +5189,7 @@
         "description": "Support tool for Cloud Service Mesh.",
         "display_name": "istioctl (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "istioctl-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -5169,6 +5223,7 @@
         "description": "Support tool for Cloud Service Mesh.",
         "display_name": "istioctl (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "istioctl-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -5198,6 +5253,7 @@
         "description": "Kubernetes Platform Toolkit for packaging, customizing and applying Resource configuration.",
         "display_name": "kpt"
       },
+      "gdu_only": false,
       "id": "kpt",
       "is_configuration": false,
       "is_hidden": false,
@@ -5215,15 +5271,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.0.0-beta.50"
+        "version_string": "1.0.0-beta.55"
       }
     },
     {
       "data": {
-        "checksum": "ae0dad6460ee54cc820b57ff6f384d294c30cadf42e834dc45f2e288ad627e19",
-        "contents_checksum": "74e9c5f7088cbd6c7824a18eddc4721889ebcdf50bb1958dca7557f3c1646cbe",
-        "size": 14487151,
-        "source": "components/google-cloud-sdk-kpt-darwin-arm-20240510142152.tar.gz",
+        "checksum": "12466bd606acf151837e299eebbbe0bc85e82f63d0f8793f4f4710de729b5ece",
+        "contents_checksum": "6c7cd9f04e3f0ac68148649e204c91d7c8d43bc7c539ba00f1b033f02d3723f5",
+        "size": 15062248,
+        "source": "components/google-cloud-sdk-kpt-darwin-arm-20240830134514.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5233,6 +5289,7 @@
         "description": "Kubernetes Platform Toolkit for packaging, customizing and applying Resource configuration.",
         "display_name": "kpt (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "kpt-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -5247,16 +5304,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240510142152,
-        "version_string": "1.0.0-beta.50"
+        "build_number": 20240830134514,
+        "version_string": "1.0.0-beta.55"
       }
     },
     {
       "data": {
-        "checksum": "e80ffcb2338f17d70bcf5e0d77b049817ad154851f8a68c5a4a112ee3f1fa3e5",
-        "contents_checksum": "2ccd31d47996bb1e7ad06ef860c2099a88be1b8a9deba0afbd12b9a1bce83e38",
-        "size": 15556773,
-        "source": "components/google-cloud-sdk-kpt-darwin-x86_64-20240510142152.tar.gz",
+        "checksum": "bb96aec242c9e0f3d8347465e5b5d3e2ef60cec1b07033b54adc9793b67f17c2",
+        "contents_checksum": "8ea274e558d477e1765078ec05300460543be2284e5215297250045637008337",
+        "size": 16143447,
+        "source": "components/google-cloud-sdk-kpt-darwin-x86_64-20240830134514.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5266,6 +5323,7 @@
         "description": "Kubernetes Platform Toolkit for packaging, customizing and applying Resource configuration.",
         "display_name": "kpt (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "kpt-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -5280,16 +5338,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240510142152,
-        "version_string": "1.0.0-beta.50"
+        "build_number": 20240830134514,
+        "version_string": "1.0.0-beta.55"
       }
     },
     {
       "data": {
-        "checksum": "eeb8b320e5d50954c584f84fd0b5d46549ccf7a402628362cdaca39e141bc132",
-        "contents_checksum": "b52727552507224193bd48871158707738f0582138f4dc6e0eb0a3f83231d61a",
-        "size": 13818240,
-        "source": "components/google-cloud-sdk-kpt-linux-arm-20240510142152.tar.gz",
+        "checksum": "e7229a7400d0cab563be434c79dc9a9b329782393d5bc589eeaf7707ee1a4d6e",
+        "contents_checksum": "9294394a5ec967b657a2a93fca6514b9d6c10046212ff0c5ddba5137aa9b6359",
+        "size": 14370245,
+        "source": "components/google-cloud-sdk-kpt-linux-arm-20240830134514.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5299,6 +5357,7 @@
         "description": "Kubernetes Platform Toolkit for packaging, customizing and applying Resource configuration.",
         "display_name": "kpt (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "kpt-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -5313,16 +5372,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240510142152,
-        "version_string": "1.0.0-beta.50"
+        "build_number": 20240830134514,
+        "version_string": "1.0.0-beta.55"
       }
     },
     {
       "data": {
-        "checksum": "db9b4541f14732e4569bcba320a989b8e54660d53088f45b265d234175bdd8e4",
-        "contents_checksum": "0f56e5d3cee14e5f8e6091938a4ed755de5dd4520643f65b11c2515f94c30631",
-        "size": 15264863,
-        "source": "components/google-cloud-sdk-kpt-linux-x86_64-20240510142152.tar.gz",
+        "checksum": "e14a80527f5e457b7a1cea93fecc331975021540da2bbdfa41c2fff9a6a89fa9",
+        "contents_checksum": "32f1578bfd060d897070aa309a3c94f4afd7d48bd3b14079a1faedba7d3e78af",
+        "size": 15847524,
+        "source": "components/google-cloud-sdk-kpt-linux-x86_64-20240830134514.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5332,6 +5391,7 @@
         "description": "Kubernetes Platform Toolkit for packaging, customizing and applying Resource configuration.",
         "display_name": "kpt (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "kpt-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -5346,16 +5406,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240510142152,
-        "version_string": "1.0.0-beta.50"
+        "build_number": 20240830134514,
+        "version_string": "1.0.0-beta.55"
       }
     },
     {
       "data": {
-        "checksum": "c93afe5174d13a67852539bed4a2de80df4d9e27e9267d6d37d78ea4732fcf97",
-        "contents_checksum": "244cd00939229a06b9d7a79582dc2839313cf95d58bc3ecc2e410af35b3f0c30",
-        "size": 35803,
-        "source": "components/google-cloud-sdk-kubectl-20240624182041.tar.gz",
+        "checksum": "50be8a89de9beb056eb1cfa1dcf3be6f5d4481c9835cecd1a544892431fb18ba",
+        "contents_checksum": "da6c76d1c9106266d9c671daec55382f363073c50df1aa8fc4ab8359313e8df9",
+        "size": 36077,
+        "source": "components/google-cloud-sdk-kubectl-20240906153039.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5372,6 +5432,7 @@
         "description": "Provides kubectl executables.",
         "display_name": "kubectl"
       },
+      "gdu_only": true,
       "id": "kubectl",
       "is_configuration": false,
       "is_hidden": false,
@@ -5379,16 +5440,16 @@
       "platform": {},
       "platform_required": true,
       "version": {
-        "build_number": 20240624182041,
-        "version_string": "1.27.15"
+        "build_number": 20240906153039,
+        "version_string": "1.29.8"
       }
     },
     {
       "data": {
-        "checksum": "ba31d657e3125d1a71e5712ec8fa44f5ea9ee6047ac45b82f1db7a5e6ad907e7",
-        "contents_checksum": "f55f74a6ae18d7dfc667e2d3e2731bbf49e92cbd9e992c84c05ed8617a2ae575",
-        "size": 76290494,
-        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20240624182041.tar.gz",
+        "checksum": "d6cef1c5037200c59575bc4d754697516ab724b2a1ffd2ae69d48b6d2815748c",
+        "contents_checksum": "1c5f8dc2dcd52e87029b548dca4fbefcf0b479928db492989a68de7356d1e373",
+        "size": 89999194,
+        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20240906153039.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5399,6 +5460,7 @@
         "description": "Provides kubectl executables.",
         "display_name": "kubectl (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "kubectl-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -5413,16 +5475,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20240624182041,
-        "version_string": "1.27.15"
+        "build_number": 20240906153039,
+        "version_string": "1.29.8"
       }
     },
     {
       "data": {
-        "checksum": "885fcd0694e94f99f23a48dfcf648c4bfd984bd5691e97986992f9c6e1532779",
-        "contents_checksum": "0aa804ed82d0e4667e774f7b14741d5ef499e5120e5b8f2b90252644b5ae37db",
-        "size": 80432565,
-        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20240624182041.tar.gz",
+        "checksum": "8ec00d2aaa807e7f0e82d71f854eb580c9a258ab8d4f93ee9a37ee0e46a54a89",
+        "contents_checksum": "99c0104f597b97d7c4dd2980e26012a8dca357d2c0635fa33032130b6ab6eba2",
+        "size": 96458011,
+        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20240906153039.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5433,6 +5495,7 @@
         "description": "Provides kubectl executables.",
         "display_name": "kubectl (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "kubectl-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -5447,16 +5510,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20240624182041,
-        "version_string": "1.27.15"
+        "build_number": 20240906153039,
+        "version_string": "1.29.8"
       }
     },
     {
       "data": {
-        "checksum": "3ad4928265226167ffaa197b18270a61d27a858ad42e5f9079513689d70345ec",
-        "contents_checksum": "f17c7860507b5248c5face0cda8a95ab2c015b13f90a6fd6e274748887eb3c65",
-        "size": 73474381,
-        "source": "components/google-cloud-sdk-kubectl-linux-arm-20240624182041.tar.gz",
+        "checksum": "c7ccd999f9460f86d082a8184008dba4d0c214b6e36a54971416ad42aa2fd818",
+        "contents_checksum": "2069a0a95ba5f5dace729eab30cd9e5cec04471b6f11e45054149e4c707cf246",
+        "size": 89797670,
+        "source": "components/google-cloud-sdk-kubectl-linux-arm-20240906153039.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5467,6 +5530,7 @@
         "description": "Provides kubectl executables.",
         "display_name": "kubectl (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "kubectl-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -5481,16 +5545,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20240624182041,
-        "version_string": "1.27.15"
+        "build_number": 20240906153039,
+        "version_string": "1.29.8"
       }
     },
     {
       "data": {
-        "checksum": "e3b28906976e1579dff93dc777fa348e21392d354ba3a493aec56e9a56798b91",
-        "contents_checksum": "6179b9854bb4e63cda81b2c236fa97650891e5c25291a5292311edcd1eab10f9",
-        "size": 71255708,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86-20240624182041.tar.gz",
+        "checksum": "919e327769b9d64fad073cd1247361e09ef122d68668f25c13374eca8b542591",
+        "contents_checksum": "ff23c2f812e986e587268c16978a5cf895527d410126014c8c71a65504da6aae",
+        "size": 87267435,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86-20240906153039.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5501,6 +5565,7 @@
         "description": "Provides kubectl executables.",
         "display_name": "kubectl (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "kubectl-linux-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -5515,16 +5580,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20240624182041,
-        "version_string": "1.27.15"
+        "build_number": 20240906153039,
+        "version_string": "1.29.8"
       }
     },
     {
       "data": {
-        "checksum": "9b98bb6004218eff092eaaf57e600c6820641ba00f2855577a61852590c7ed27",
-        "contents_checksum": "a3c7d039ffa798e43a3acb15670156e837d4f868e76627601f910177bcea481b",
-        "size": 76953404,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20240624182041.tar.gz",
+        "checksum": "acd8e6c36f56c935677e33376836d2469f59ddc546bfa235f6441818b4986719",
+        "contents_checksum": "02d9faf3daf528f37465d9c598ea74cc63c44b794bf8e73be21bc7976ee2add3",
+        "size": 94553450,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20240906153039.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5535,6 +5600,7 @@
         "description": "Provides kubectl executables.",
         "display_name": "kubectl (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "kubectl-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -5549,8 +5615,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20240624182041,
-        "version_string": "1.27.15"
+        "build_number": 20240906153039,
+        "version_string": "1.29.8"
       }
     },
     {
@@ -5565,6 +5631,7 @@
         "description": "Configure kubectl with OIDC credentials for GKE clusters.",
         "display_name": "kubectl-oidc"
       },
+      "gdu_only": false,
       "id": "kubectl-oidc",
       "is_configuration": false,
       "is_hidden": false,
@@ -5601,6 +5668,7 @@
         "description": "Configure kubectl with OIDC credentials for GKE clusters.",
         "display_name": "kubectl-oidc (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "kubectl-oidc-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -5634,6 +5702,7 @@
         "description": "Configure kubectl with OIDC credentials for GKE clusters.",
         "display_name": "kubectl-oidc (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "kubectl-oidc-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -5667,6 +5736,7 @@
         "description": "Configure kubectl with OIDC credentials for GKE clusters.",
         "display_name": "kubectl-oidc (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "kubectl-oidc-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -5700,6 +5770,7 @@
         "description": "Configure kubectl with OIDC credentials for GKE clusters.",
         "display_name": "kubectl-oidc (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "kubectl-oidc-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -5733,6 +5804,7 @@
         "description": "Configure kubectl with OIDC credentials for GKE clusters.",
         "display_name": "kubectl-oidc (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "kubectl-oidc-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -5753,10 +5825,10 @@
     },
     {
       "data": {
-        "checksum": "391b6fb5860780874a4b6c5c2443c047c43b99aa451347184c2c0bad1bb097b8",
-        "contents_checksum": "38c0ad032e37fd6ea90f5ab1eeaba408719851d3e4cf84927d039d60071c304f",
-        "size": 74873955,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86-20240624182041.tar.gz",
+        "checksum": "c552401d07580f144bb88cf124efef640952bd0d3b999268bef4b51b60ce2a72",
+        "contents_checksum": "97784429e8310675e3646fcc8ee828e5acccdc6e91ab41ad8266367afc8abb2d",
+        "size": 91686040,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86-20240906153039.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5767,6 +5839,7 @@
         "description": "Provides kubectl executables.",
         "display_name": "kubectl (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "kubectl-windows-x86",
       "is_configuration": false,
       "is_hidden": true,
@@ -5783,16 +5856,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20240624182041,
-        "version_string": "1.27.15"
+        "build_number": 20240906153039,
+        "version_string": "1.29.8"
       }
     },
     {
       "data": {
-        "checksum": "6fccb2f163c0d27639adccf8671ca76103759337f6b6954a809fef0262c6d1e2",
-        "contents_checksum": "86d9c6193f04f54bea5e57823e44a36a76034597560c1631b74b2a3730b257c9",
-        "size": 78995215,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20240624182041.tar.gz",
+        "checksum": "9f671bbf981cea2e789521bd9f1b961da83faa15cd1e8de48df71677c57c62cd",
+        "contents_checksum": "d621d95d0ca9c2a129921bfed462fe23673d13582d1215428c6fe3b5220899e2",
+        "size": 97077963,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20240906153039.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5803,6 +5876,7 @@
         "description": "Provides kubectl executables.",
         "display_name": "kubectl (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "kubectl-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -5819,8 +5893,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20240624182041,
-        "version_string": "1.27.15"
+        "build_number": 20240906153039,
+        "version_string": "1.29.8"
       }
     },
     {
@@ -5834,6 +5908,7 @@
         "description": "Provides kustomize executable.",
         "display_name": "Kustomize"
       },
+      "gdu_only": true,
       "id": "kustomize",
       "is_configuration": false,
       "is_hidden": false,
@@ -5869,6 +5944,7 @@
         "description": "Provides kustomize executable.",
         "display_name": "Kustomize (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "kustomize-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -5902,6 +5978,7 @@
         "description": "Provides kustomize executable.",
         "display_name": "Kustomize (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "kustomize-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -5935,6 +6012,7 @@
         "description": "Provides kustomize executable.",
         "display_name": "Kustomize (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "kustomize-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -5968,6 +6046,7 @@
         "description": "Provides kustomize executable.",
         "display_name": "Kustomize (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "kustomize-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -5997,6 +6076,7 @@
         "description": "Locally extract packages/versions from a container image.",
         "display_name": "On-Demand Scanning API extraction helper"
       },
+      "gdu_only": false,
       "id": "local-extract",
       "is_configuration": false,
       "is_hidden": false,
@@ -6014,15 +6094,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.5.9"
+        "version_string": "1.5.10"
       }
     },
     {
       "data": {
-        "checksum": "da75d4bc8029de5f57c456d46850b526fb40c6b5ce5c39a5f6838a62a5d62b6d",
-        "contents_checksum": "244bace62dc969078d250aa556781b4a001ab9c2c07e2059b5cb9b89b6335355",
-        "size": 14360355,
-        "source": "components/google-cloud-sdk-local-extract-darwin-arm-20230811080439.tar.gz",
+        "checksum": "c8799272d05b6ce12c720930ef36d31d39614fd67d7cf3941ddf4a12728e403a",
+        "contents_checksum": "cc395271db8f50967615252a23c4e4048b6b212deef3107a426a929a871a56b0",
+        "size": 20826459,
+        "source": "components/google-cloud-sdk-local-extract-darwin-arm-20240806142304.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6032,6 +6112,7 @@
         "description": "Locally extract packages/versions from a container image.",
         "display_name": "On-Demand Scanning API extraction helper (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "local-extract-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -6046,16 +6127,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20230811080439,
-        "version_string": "1.5.9"
+        "build_number": 20240806142304,
+        "version_string": "1.5.10"
       }
     },
     {
       "data": {
-        "checksum": "9ca57a302a039eb4eed4154d51750d2377bf1632540e098bc8c961668f671c51",
-        "contents_checksum": "67b9d72612c32ef0e106f4195e2b0f9b176c8d27ba3f70f5cbad8bdb3699742b",
-        "size": 14810125,
-        "source": "components/google-cloud-sdk-local-extract-darwin-x86_64-20230811080439.tar.gz",
+        "checksum": "a4691be369a9934a6bb931dcac1960e29f0cd90c151e5217dc6418d1265d87ba",
+        "contents_checksum": "0683c4693a7a0247162b974d10a918730d0f29335b43a3f2517e3dde3903d38c",
+        "size": 22218924,
+        "source": "components/google-cloud-sdk-local-extract-darwin-x86_64-20240806142304.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6065,6 +6146,7 @@
         "description": "Locally extract packages/versions from a container image.",
         "display_name": "On-Demand Scanning API extraction helper (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "local-extract-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -6079,16 +6161,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20230811080439,
-        "version_string": "1.5.9"
+        "build_number": 20240806142304,
+        "version_string": "1.5.10"
       }
     },
     {
       "data": {
-        "checksum": "e56993257f15b873e140f378521b91d502b81da666cbe19e3c7462db6c890341",
-        "contents_checksum": "7e86ea8bb9426bf5387982bfaa08889171b2ed43eafa4784031c254d665fd6b5",
-        "size": 14144939,
-        "source": "components/google-cloud-sdk-local-extract-linux-arm-20230811080439.tar.gz",
+        "checksum": "6276cfd32895ac4c35f74b4de91a0db22d2e00895ee1845ea5e0aacf261d3c8e",
+        "contents_checksum": "e9e37b4e1c05b9ba02e5b4c753fa0d62d0ae0687476ec673d8bcf4ecacd2ff1e",
+        "size": 24267243,
+        "source": "components/google-cloud-sdk-local-extract-linux-arm-20240806142304.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6098,6 +6180,7 @@
         "description": "Locally extract packages/versions from a container image.",
         "display_name": "On-Demand Scanning API extraction helper (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "local-extract-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -6112,16 +6195,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20230811080439,
-        "version_string": "1.5.9"
+        "build_number": 20240806142304,
+        "version_string": "1.5.10"
       }
     },
     {
       "data": {
-        "checksum": "5306d5786c058f82802cd764703b5a4b017da3fab1576dcde2ba9431fe7fbdd7",
-        "contents_checksum": "2d0fdc7c90af3a3e2a94685041a74e5c99f0c9010954f8ea18522d868e47a0cf",
-        "size": 15052723,
-        "source": "components/google-cloud-sdk-local-extract-linux-x86_64-20230811080439.tar.gz",
+        "checksum": "7b24b0e38088808f36a3816002a0c64f2f324e3e52ee0a15f3dba6a5be9e2365",
+        "contents_checksum": "338812d02a01b26ed57d789dd8e03c406f031939fa7f99813e285340ad6bb950",
+        "size": 25822714,
+        "source": "components/google-cloud-sdk-local-extract-linux-x86_64-20240806142304.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6131,6 +6214,7 @@
         "description": "Locally extract packages/versions from a container image.",
         "display_name": "On-Demand Scanning API extraction helper (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "local-extract-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -6145,8 +6229,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20230811080439,
-        "version_string": "1.5.9"
+        "build_number": 20240806142304,
+        "version_string": "1.5.10"
       }
     },
     {
@@ -6161,6 +6245,7 @@
         "description": "Provides log streaming services.",
         "display_name": "Log Streaming"
       },
+      "gdu_only": false,
       "id": "log-streaming",
       "is_configuration": false,
       "is_hidden": false,
@@ -6197,6 +6282,7 @@
         "description": "Provides log streaming services.",
         "display_name": "Log Streaming (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "log-streaming-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -6230,6 +6316,7 @@
         "description": "Provides log streaming services.",
         "display_name": "Log Streaming (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "log-streaming-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -6263,6 +6350,7 @@
         "description": "Provides log streaming services.",
         "display_name": "Log Streaming (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "log-streaming-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -6296,6 +6384,7 @@
         "description": "Provides log streaming services.",
         "display_name": "Log Streaming (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "log-streaming-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -6329,6 +6418,7 @@
         "description": "Provides log streaming services.",
         "display_name": "Log Streaming (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "log-streaming-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -6347,6 +6437,33 @@
         "version_string": "0.3.0"
       }
     },
+    {
+      "data": {
+        "checksum": "93cf97d2cc5a48abbcb1716204408a7484ed8f6bd91505931893529a5b6a36f3",
+        "contents_checksum": "43417665b73406183120cc305950ab0dcf288ac116d1421b0e804fda66ca114b",
+        "size": 401984136,
+        "source": "components/google-cloud-sdk-managed-flink-client-20240906153039.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "core"
+      ],
+      "details": {
+        "description": "Provides the Managed Flink Client.",
+        "display_name": "Managed Flink Client"
+      },
+      "gdu_only": false,
+      "id": "managed-flink-client",
+      "is_configuration": false,
+      "is_hidden": false,
+      "is_required": false,
+      "platform": {},
+      "platform_required": false,
+      "version": {
+        "build_number": 20240906153039,
+        "version_string": "0.5.0"
+      }
+    },
     {
       "dependencies": [
         "minikube-darwin-arm",
@@ -6359,6 +6476,7 @@
         "description": "Provides minikube executable. See https://kubernetes.io/docs/tasks/tools/install-minikube/",
         "display_name": "Minikube"
       },
+      "gdu_only": false,
       "id": "minikube",
       "is_configuration": false,
       "is_hidden": false,
@@ -6395,6 +6513,7 @@
         "description": "Provides minikube executable. See https://kubernetes.io/docs/tasks/tools/install-minikube/",
         "display_name": "Minikube (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "minikube-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -6428,6 +6547,7 @@
         "description": "Provides minikube executable. See https://kubernetes.io/docs/tasks/tools/install-minikube/",
         "display_name": "Minikube (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "minikube-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -6461,6 +6581,7 @@
         "description": "Provides minikube executable. See https://kubernetes.io/docs/tasks/tools/install-minikube/",
         "display_name": "Minikube (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "minikube-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -6494,6 +6615,7 @@
         "description": "Provides minikube executable. See https://kubernetes.io/docs/tasks/tools/install-minikube/",
         "display_name": "Minikube (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "minikube-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -6527,6 +6649,7 @@
         "description": "Provides minikube executable. See https://kubernetes.io/docs/tasks/tools/install-minikube/",
         "display_name": "Minikube (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "minikube-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -6554,6 +6677,7 @@
         "description": "Provides nomos executable.",
         "display_name": "Nomos CLI"
       },
+      "gdu_only": false,
       "id": "nomos",
       "is_configuration": false,
       "is_hidden": false,
@@ -6570,15 +6694,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.18.2-rc.2"
+        "version_string": "1.19.0-rc.2"
       }
     },
     {
       "data": {
-        "checksum": "78bfc25756970074fa09b214f9d924f9cf698fe5a0d44e2853f40e5cafb25275",
-        "contents_checksum": "93404e52e62716c64c088035390ded4d5ea12e3328ed319b1ca18b67ad88880e",
-        "size": 31591559,
-        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20240628141907.tar.gz",
+        "checksum": "7205bfba3075a21470186c514f6c50cb23f11f103bf183ec2b1f464d368bf4a6",
+        "contents_checksum": "661eae8fea9a42c5349bb1f854152826ac92ee3417cf3bc93be1bd0cf73c5397",
+        "size": 32860717,
+        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20240830134514.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6588,6 +6712,7 @@
         "description": "Provides nomos executable.",
         "display_name": "Nomos CLI (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "nomos-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -6602,16 +6727,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240628141907,
-        "version_string": "1.18.2-rc.2"
+        "build_number": 20240830134514,
+        "version_string": "1.19.0-rc.2"
       }
     },
     {
       "data": {
-        "checksum": "7fe7d46c755eb5a94df3d7c0031a0ab3b6b95124c6120be0b832c16047685db5",
-        "contents_checksum": "85aab3cdb4ff4c6112b285a57f69b59a3b88663e167e5de19e0d16b0b3e14123",
-        "size": 31771575,
-        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20240628141907.tar.gz",
+        "checksum": "2cf330716594c16056ac1ec05ab35332916246049deac4a3f1ecfbc79372a5c0",
+        "contents_checksum": "caf842840469999dbaa20826097e49cb99f1361c8f626442f0a5c5cc049dc3d4",
+        "size": 32725719,
+        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20240830134514.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6621,6 +6746,7 @@
         "description": "Provides nomos executable.",
         "display_name": "Nomos CLI (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "nomos-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -6635,8 +6761,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240628141907,
-        "version_string": "1.18.2-rc.2"
+        "build_number": 20240830134514,
+        "version_string": "1.19.0-rc.2"
       }
     },
     {
@@ -6651,6 +6777,7 @@
         "description": "Package a Go module zip file from Go source code.",
         "display_name": "Artifact Registry Go Module Package Helper"
       },
+      "gdu_only": false,
       "id": "package-go-module",
       "is_configuration": false,
       "is_hidden": false,
@@ -6687,6 +6814,7 @@
         "description": "Package a Go module zip file from Go source code.",
         "display_name": "Artifact Registry Go Module Package Helper (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "package-go-module-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -6720,6 +6848,7 @@
         "description": "Package a Go module zip file from Go source code.",
         "display_name": "Artifact Registry Go Module Package Helper (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "package-go-module-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -6753,6 +6882,7 @@
         "description": "Package a Go module zip file from Go source code.",
         "display_name": "Artifact Registry Go Module Package Helper (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "package-go-module-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -6786,6 +6916,7 @@
         "description": "Package a Go module zip file from Go source code.",
         "display_name": "Artifact Registry Go Module Package Helper (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "package-go-module-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -6819,6 +6950,7 @@
         "description": "Package a Go module zip file from Go source code.",
         "display_name": "Artifact Registry Go Module Package Helper (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "package-go-module-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -6848,6 +6980,7 @@
         "description": "Kubernetes Resource Model (KRM) package management tools utilites & commands.",
         "display_name": "pkg"
       },
+      "gdu_only": true,
       "id": "pkg",
       "is_configuration": false,
       "is_hidden": false,
@@ -6868,6 +7001,7 @@
         "description": "PowerShell cmdlets for the Google Cloud Platform.",
         "display_name": "Cloud Tools for PowerShell"
       },
+      "gdu_only": true,
       "id": "powershell",
       "is_configuration": false,
       "is_hidden": true,
@@ -6899,6 +7033,7 @@
         "description": "PowerShell cmdlets for the Google Cloud Platform.",
         "display_name": "Cloud Tools for PowerShell (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "powershell-windows",
       "is_configuration": false,
       "is_hidden": true,
@@ -6929,6 +7064,7 @@
         "description": "Provides the Pub/Sub emulator.",
         "display_name": "Cloud Pub/Sub Emulator"
       },
+      "gdu_only": false,
       "id": "pubsub-emulator",
       "is_configuration": false,
       "is_hidden": false,
@@ -6953,6 +7089,7 @@
         "description": "Provides skaffold executable.  See https://skaffold.dev/",
         "display_name": "Skaffold"
       },
+      "gdu_only": true,
       "id": "skaffold",
       "is_configuration": false,
       "is_hidden": false,
@@ -6971,15 +7108,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "2.11.1"
+        "version_string": "2.13.1"
       }
     },
     {
       "data": {
-        "checksum": "53c4ab91c11e5cbd68568f8599906e6e5192f3b4019e9761fddfdc45f9af7845",
-        "contents_checksum": "d24345e52dde87a54de371fe79441dd90afe4fe3079bebce79c4f7043f8ac506",
-        "size": 23881902,
-        "source": "components/google-cloud-sdk-skaffold-darwin-arm-20240412130805.tar.gz",
+        "checksum": "7a338bc422bbf435ff4fbd8a769bc35e47ae26194f3dc652ba4ee2728429b3aa",
+        "contents_checksum": "b61a508672f19d73c913cf3973d0bafbd7fa56a6cef5a807742ba584b57264ba",
+        "size": 24031362,
+        "source": "components/google-cloud-sdk-skaffold-darwin-arm-20240806142304.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6990,6 +7127,7 @@
         "description": "Provides skaffold executable.  See https://skaffold.dev/",
         "display_name": "Skaffold (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "skaffold-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -7004,16 +7142,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240412130805,
-        "version_string": "2.11.1"
+        "build_number": 20240806142304,
+        "version_string": "2.13.1"
       }
     },
     {
       "data": {
-        "checksum": "b7dcae5f81e8a66ecf964d9a7e6c009be0be26770daa64470c344a0824a70d6c",
-        "contents_checksum": "a1845e050a4fc99ce6bd24c4c8e30e9c7fe0baa7ca6d89ade4a9ac945a1335fd",
-        "size": 26019391,
-        "source": "components/google-cloud-sdk-skaffold-darwin-x86_64-20240412130805.tar.gz",
+        "checksum": "2e12912b0b0528a9c409c5a7a811eb01a84ffccacc16e9fea55e837e73d6cf18",
+        "contents_checksum": "fd07e94d1480dc716155bb69e4246955269238a63402a8b949341e9de6266d4a",
+        "size": 26180225,
+        "source": "components/google-cloud-sdk-skaffold-darwin-x86_64-20240806142304.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7024,6 +7162,7 @@
         "description": "Provides skaffold executable.  See https://skaffold.dev/",
         "display_name": "Skaffold (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "skaffold-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -7038,16 +7177,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240412130805,
-        "version_string": "2.11.1"
+        "build_number": 20240806142304,
+        "version_string": "2.13.1"
       }
     },
     {
       "data": {
-        "checksum": "0f285235cc2840a8e62d5e8591015c709287ebf01bd8f95b204a5b4d4b019b2a",
-        "contents_checksum": "061859c0ad969a5cb9a3bcd0b34760963c8c842b9902f9b22e97df4e94ff7a65",
-        "size": 23133354,
-        "source": "components/google-cloud-sdk-skaffold-linux-arm-20240412130805.tar.gz",
+        "checksum": "afe03c599a2c8d0767c94c13a3ff21dc142181e6def87956e9c0633a065424b2",
+        "contents_checksum": "6da2c1a02fc63d511f51caeac0c75559038a818fad104dd62848b50637033f50",
+        "size": 23278809,
+        "source": "components/google-cloud-sdk-skaffold-linux-arm-20240806142304.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7058,6 +7197,7 @@
         "description": "Provides skaffold executable.  See https://skaffold.dev/",
         "display_name": "Skaffold (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "skaffold-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -7072,16 +7212,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240412130805,
-        "version_string": "2.11.1"
+        "build_number": 20240806142304,
+        "version_string": "2.13.1"
       }
     },
     {
       "data": {
-        "checksum": "3e7164c21840917c2f565998cdbd20be3972ba5cc09ddad31f01cbd0233c34f6",
-        "contents_checksum": "99c37298757f59403dc8b7b080419ccb62bdb23fb88f559bd31b603cb9a2b4d6",
-        "size": 25252692,
-        "source": "components/google-cloud-sdk-skaffold-linux-x86_64-20240412130805.tar.gz",
+        "checksum": "700eb9d7d19b3e7a7113dfb591ede160f34f680886bcc9a0dff9e05a8a87e833",
+        "contents_checksum": "32f596987708c2f1a815df44988c164e7166367a793a893c15bb9b40f8e9a7fd",
+        "size": 25410249,
+        "source": "components/google-cloud-sdk-skaffold-linux-x86_64-20240806142304.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7092,6 +7232,7 @@
         "description": "Provides skaffold executable.  See https://skaffold.dev/",
         "display_name": "Skaffold (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "skaffold-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -7106,16 +7247,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240412130805,
-        "version_string": "2.11.1"
+        "build_number": 20240806142304,
+        "version_string": "2.13.1"
       }
     },
     {
       "data": {
-        "checksum": "8f864d4189e19ce50bcb52ba61802d70e4e83bb18b13ff32ded5086a7c867fe5",
-        "contents_checksum": "c340681db503b83f07f4ac5ea4f00c4c8db288eaaf6e19ddf6e4b52c29d13e48",
-        "size": 25741614,
-        "source": "components/google-cloud-sdk-skaffold-windows-x86_64-20240412130805.tar.gz",
+        "checksum": "ae5c5bc9cb9867c6ff8b6692e24c67114635c9a0d6b79c21be7b29bf7568dc37",
+        "contents_checksum": "e5187da844977624d9662c4c9880f818fa464b72bdc5635b073f8ed4f21e715b",
+        "size": 25902993,
+        "source": "components/google-cloud-sdk-skaffold-windows-x86_64-20240806142304.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7126,6 +7267,7 @@
         "description": "Provides skaffold executable.  See https://skaffold.dev/",
         "display_name": "Skaffold (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "skaffold-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -7140,8 +7282,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240412130805,
-        "version_string": "2.11.1"
+        "build_number": 20240806142304,
+        "version_string": "2.13.1"
       }
     },
     {
@@ -7152,6 +7294,7 @@
         "description": "Performs database migrations to Cloud Spanner databases.",
         "display_name": "Spanner migration tool"
       },
+      "gdu_only": true,
       "id": "spanner-migration-tool",
       "is_configuration": false,
       "is_hidden": false,
@@ -7167,15 +7310,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "3.2.5"
+        "version_string": "3.4.0"
       }
     },
     {
       "data": {
-        "checksum": "85b90a0016541d6aae62795404aacc7088e0b1701e9f57493bdb4f29c5210fc5",
-        "contents_checksum": "a5b9958d7ad96d243c7fd5d67ec93d8a4b8a62b668435c18d25b9ce4eb72e185",
-        "size": 24696653,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20240517151541.tar.gz",
+        "checksum": "c8a78c4159e296efc6e314c0850d114a16d3b2c96eb469ffabb88433399abbdc",
+        "contents_checksum": "a8df1dea184fd979baf978cc05b811f95a46e852e27163f472f26328a331ceb0",
+        "size": 25645658,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20240806142304.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7185,6 +7328,7 @@
         "description": "Performs database migrations to Cloud Spanner databases.",
         "display_name": "Spanner migration tool (Platform Specific)"
       },
+      "gdu_only": true,
       "id": "spanner-migration-tool-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -7199,8 +7343,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240517151541,
-        "version_string": "3.2.5"
+        "build_number": 20240806142304,
+        "version_string": "3.4.0"
       }
     },
     {
@@ -7211,6 +7355,7 @@
         "description": "Provides Windows command line ssh tools.",
         "display_name": "Windows command line ssh tools"
       },
+      "gdu_only": false,
       "id": "ssh-tools",
       "is_configuration": false,
       "is_hidden": true,
@@ -7241,6 +7386,7 @@
         "description": "Provides Windows command line ssh tools.",
         "display_name": "Windows command line ssh tools (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "ssh-tools-windows",
       "is_configuration": false,
       "is_hidden": true,
@@ -7268,6 +7414,7 @@
         "description": "Tools for working with Terraform data",
         "display_name": "Terraform Tools"
       },
+      "gdu_only": false,
       "id": "terraform-tools",
       "is_configuration": false,
       "is_hidden": false,
@@ -7304,6 +7451,7 @@
         "description": "Tools for working with Terraform data",
         "display_name": "Terraform Tools (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "terraform-tools-darwin-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -7337,6 +7485,7 @@
         "description": "Tools for working with Terraform data",
         "display_name": "Terraform Tools (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "terraform-tools-darwin-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -7370,6 +7519,7 @@
         "description": "Tools for working with Terraform data",
         "display_name": "Terraform Tools (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "terraform-tools-linux-arm",
       "is_configuration": false,
       "is_hidden": true,
@@ -7403,6 +7553,7 @@
         "description": "Tools for working with Terraform data",
         "display_name": "Terraform Tools (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "terraform-tools-linux-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -7436,6 +7587,7 @@
         "description": "Tools for working with Terraform data",
         "display_name": "Terraform Tools (Platform Specific)"
       },
+      "gdu_only": false,
       "id": "terraform-tools-windows-x86_64",
       "is_configuration": false,
       "is_hidden": true,
@@ -7456,10 +7608,10 @@
     },
     {
       "data": {
-        "checksum": "ed0feffc4e67046a2d15e3f524dc4f7c7278eaf571e06e38031842b357b55879",
-        "contents_checksum": "67a9405c609b6bc0567cfb517d77d2e591a801d3dc482824190fc1ca4f8643cb",
-        "size": 57601363,
-        "source": "components/google-cloud-sdk-tests-20240719191136.tar.gz",
+        "checksum": "93cc6bf1d627b67ea9afc82965a3680b978a8589ac9403112b190ff367de185d",
+        "contents_checksum": "b7a09d5ef025bd69f43cd7986f578e8481f46a50f25b80fd4b7e6ce7b7c039e5",
+        "size": 58125954,
+        "source": "components/google-cloud-sdk-tests-20240906153039.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7469,6 +7621,7 @@
         "description": "Collection of tests used to verity Google Cloud CLI",
         "display_name": "Google Cloud CLI tests"
       },
+      "gdu_only": true,
       "id": "tests",
       "is_configuration": false,
       "is_hidden": true,
@@ -7476,8 +7629,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20240719191136,
-        "version_string": "2024.07.19"
+        "build_number": 20240906153039,
+        "version_string": "2024.09.06"
       }
     }
   ],
@@ -7496,11 +7649,11 @@
   ],
   "post_processing_command": "components post-process",
   "release_notes_url": "RELEASE_NOTES",
-  "revision": 20240719191136,
+  "revision": 20240906153039,
   "schema_version": {
     "no_update": false,
     "url": "https://dl.google.com/dl/cloudsdk/channels/rapid/google-cloud-sdk.tar.gz",
     "version": 3
   },
-  "version": "485.0.0"
+  "version": "492.0.0"
 }
diff --git a/pkgs/tools/admin/google-cloud-sdk/data.nix b/pkgs/tools/admin/google-cloud-sdk/data.nix
index 04713f6ae395..3dd28394e0ba 100644
--- a/pkgs/tools/admin/google-cloud-sdk/data.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/data.nix
@@ -1,32 +1,32 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "485.0.0";
+  version = "492.0.0";
   googleCloudSdkPkgs = {
     x86_64-linux =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-485.0.0-linux-x86_64.tar.gz";
-        sha256 = "17y6gbn0qnmrmawijg9l3kgygd8mbg57rgf5fcx05x57m7jy07v7";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-492.0.0-linux-x86_64.tar.gz";
+        sha256 = "00vdmq7j67b6wdkz17wbh06lfzdq9yw4532p5jygbbg469smi8av";
       };
     x86_64-darwin =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-485.0.0-darwin-x86_64.tar.gz";
-        sha256 = "0zh6z567dm6a75xi8mz724xg7xw9n7xzp3kbaj01qmvwmri7rahi";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-492.0.0-darwin-x86_64.tar.gz";
+        sha256 = "0hg24ffqcwy3xg7wjjgg6y00djwcb46866msach9s2q419cvz2z0";
       };
     aarch64-linux =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-485.0.0-linux-arm.tar.gz";
-        sha256 = "0mw80qs8qzjyjlbirqzpc9r22dv5m6i90v3p016na4w4hgc15v33";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-492.0.0-linux-arm.tar.gz";
+        sha256 = "11ygy5qjx81nxlkgkyxwcd1z0ippkrshdxg7bfjgpw9c17zx3mp0";
       };
     aarch64-darwin =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-485.0.0-darwin-arm.tar.gz";
-        sha256 = "1x6s521iad1mzi7af0874qh421ldyxc1dd3952ayxi2zm8misg63";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-492.0.0-darwin-arm.tar.gz";
+        sha256 = "0y1f7bg0ji0vvaik7dlyhkqlgix89xj96dhsps51hal6m92dibpb";
       };
     i686-linux =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-485.0.0-linux-x86.tar.gz";
-        sha256 = "05b9lg3gnqknx8y5smz2msr61803zib827283bsf7zmmr7bnignh";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-492.0.0-linux-x86.tar.gz";
+        sha256 = "1f7fbfzyq8ycsn1whvrrncq7gycv4aswhgca8f8d1bpjcmcshs2n";
       };
   };
 }
