From: "James Duncan" <james@duncan.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: 525.0.0 -> 529.0.0
Date: Tue, 01 Jul 2025 14:12:38 +0000
Message-ID: <421511.patch.fc5fd5ee8c00@nixpkgs.nixlore.dev>
In-Reply-To: <421511@nixpkgs.nixlore.dev>
References: <421511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421511/commits/fc5fd5ee8c00e3493ef0854e54a951b1c8071323
X-GitHub-Login: JamesDuncanNz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../admin/google-cloud-sdk/components.json    | 592 ++++++++++++------
 pkgs/tools/admin/google-cloud-sdk/data.nix    |  22 +-
 2 files changed, 409 insertions(+), 205 deletions(-)

diff --git a/pkgs/tools/admin/google-cloud-sdk/components.json b/pkgs/tools/admin/google-cloud-sdk/components.json
index 7ff494d3210e..8d03b5379134 100644
--- a/pkgs/tools/admin/google-cloud-sdk/components.json
+++ b/pkgs/tools/admin/google-cloud-sdk/components.json
@@ -5,7 +5,7 @@
         "checksum": "5a65179c291bc480696ca323d2f8c4874985458303eff8f233e16cdca4e88e6f",
         "contents_checksum": "038c999c7a7d70d5133eab7dc5868c4c3d0358431dad250f9833306af63016c8",
         "size": 800,
-        "source": "components/google-cloud-sdk-alpha-20250530172306.tar.gz",
+        "source": "components/google-cloud-sdk-alpha-20250627154417.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -23,8 +23,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
-        "version_string": "2025.05.30"
+        "build_number": 20250627154417,
+        "version_string": "2025.06.27"
       }
     },
     {
@@ -1078,10 +1078,10 @@
     },
     {
       "data": {
-        "checksum": "49ded5eb81145efb93048c3d32c5732611706b69a9ff7ba80b0fa238435ca323",
-        "contents_checksum": "1c2e6a1a5bb9efb1a334294a389cce12b333ce30fb08900381fa1c9852e2e2fb",
-        "size": 4013598,
-        "source": "components/google-cloud-sdk-app-engine-python-20250509144819.tar.gz",
+        "checksum": "c8cf504f5e5d32fae1c9abdc7ffc676fc006e4707b45d945596299048917ba39",
+        "contents_checksum": "17e4f11e6672ec79535a2d495a4c1046e0efa62034cd63917e54fe737b2aa215",
+        "size": 4013324,
+        "source": "components/google-cloud-sdk-app-engine-python-20250627154417.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1101,8 +1101,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250509144819,
-        "version_string": "1.9.116"
+        "build_number": 20250627154417,
+        "version_string": "1.9.117"
       }
     },
     {
@@ -1377,7 +1377,7 @@
         "checksum": "707d412854a14450b4fddee199d258e75946fe51b44eb2980c8cd7e274c15760",
         "contents_checksum": "0b4e9d8e6394dc841aece07ca4da91920a460cbd7ec22495be4a2b4f46635b4d",
         "size": 797,
-        "source": "components/google-cloud-sdk-beta-20250530172306.tar.gz",
+        "source": "components/google-cloud-sdk-beta-20250627154417.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1395,8 +1395,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
-        "version_string": "2025.05.30"
+        "build_number": 20250627154417,
+        "version_string": "2025.06.27"
       }
     },
     {
@@ -1720,10 +1720,10 @@
     },
     {
       "data": {
-        "checksum": "76136a54df5808aa1c935a22396570a914cb32515354905c9d230f45f9e3ff3d",
-        "contents_checksum": "e21d946c83053b31e674c776a25414e7eb39bab0afdde703104f849c2b2bcc82",
-        "size": 1846801,
-        "source": "components/google-cloud-sdk-bq-20250516153006.tar.gz",
+        "checksum": "bc96e248a1bbf47c04caa0f89d32eea0a98e4bf0c6dd632ea291eca20e47c331",
+        "contents_checksum": "62fc47992a746c10601481be90ec50e2d92272b818f8f4eea4c3a5a0725e9001",
+        "size": 1850167,
+        "source": "components/google-cloud-sdk-bq-20250627154417.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1743,8 +1743,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250516153006,
-        "version_string": "2.1.17"
+        "build_number": 20250627154417,
+        "version_string": "2.1.19"
       }
     },
     {
@@ -3497,10 +3497,10 @@
     },
     {
       "data": {
-        "checksum": "1f4ca21d22dad5d4ae915bef399773a1f9da80078203eb1110f5ca60ecb74ea1",
-        "contents_checksum": "3c51a14acf53fbde6c3fb293e5d53d6181384ea26d783d25604b0fb04242f184",
-        "size": 22857172,
-        "source": "components/google-cloud-sdk-core-20250530172306.tar.gz",
+        "checksum": "1d4e33ab458818917aebbd64a7ed963b002bfddde947484b7ed16cc4ff6bfaf5",
+        "contents_checksum": "752821c3d4cfd583e63dd0066bb6daeb39cd4cc0d4fbb474fa88251c57e53206",
+        "size": 22984662,
+        "source": "components/google-cloud-sdk-core-20250627154417.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3522,8 +3522,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
-        "version_string": "2025.05.30"
+        "build_number": 20250627154417,
+        "version_string": "2025.06.27"
       }
     },
     {
@@ -4100,10 +4100,10 @@
     },
     {
       "data": {
-        "checksum": "0046cb15cfde72c923e16cb73557503b277fdfe137f89b5514e6292fb31befc2",
-        "contents_checksum": "85cb89a4844ac1ee81f4190ae28173fa53f39a4303c922daf799d77b73218822",
-        "size": 1406321,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-arm-20250110133808.tar.gz",
+        "checksum": "483d331c202760130c0b1f3ea9bf15a478331a26100380a08a9fa4fed876082d",
+        "contents_checksum": "c7432be979ca4a3cc0ca3f9bf3c1bb1414092951b8192d7bd8c8061b244598d1",
+        "size": 1463587,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-arm-20250613150750.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4128,16 +4128,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250110133808,
+        "build_number": 20250613150750,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "017db34be5d545f89707961bc02a3f9a951bd125e36c5046d804a3d8042aaba4",
-        "contents_checksum": "ec78262bd0f6610db4e280594cc962be34ac75ae4294d2178bedffc53aaab9b7",
-        "size": 1467111,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-x86_64-20250110133808.tar.gz",
+        "checksum": "3d3bee831b33e4f9fd46b6aea30a48d937b64c8236854562f9efe12f265b981a",
+        "contents_checksum": "d75b5df4174a338f9c44034ebe3b60f9044c36aec1b7251ea9d7ff5ef68246fb",
+        "size": 1529989,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-x86_64-20250613150750.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4162,16 +4162,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250110133808,
+        "build_number": 20250613150750,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "fe898d783ac6a0036b15470a0e6639c994a0bdd10ee645fb8d0ea27f42ff4d66",
-        "contents_checksum": "b25a88e22507bf5ff0c81eba98b939769d385f1cce4c1d802de9a6711a29b583",
-        "size": 1394341,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-arm-20250110133808.tar.gz",
+        "checksum": "7b0d8376f7d3083bb68924148a48b7662e07a610bbfaf0dfde70a5ea889096f2",
+        "contents_checksum": "d48e9f45e899d7df87790256c6e36fdf490b9c021aef21f86864bab985c14bfd",
+        "size": 1435420,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-arm-20250613150750.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4196,16 +4196,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250110133808,
+        "build_number": 20250613150750,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "23dbbfd2f178808fd9ed8c294d5ea90b59b0e279a9dca18478c88eefc8dc6ab7",
-        "contents_checksum": "0a92950d1303644a90e01645e99385be869ee391b524f3f159fe72e1385bd4c2",
-        "size": 1404996,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86-20250110133808.tar.gz",
+        "checksum": "b9f3b0d5a96e15d6befd1a63000e388bbbc4d8be2bfd2f171267fe689dd0f059",
+        "contents_checksum": "ecc0a383e39d6830f98f7a8f03578e72d48e387de3616f22e93a80dece75d92a",
+        "size": 1449173,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86-20250613150750.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4230,16 +4230,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250110133808,
+        "build_number": 20250613150750,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "3efcf2c00e6611443ae8bf8d848b1e37f62c305ec5bb0fc4cb2a67de24909f31",
-        "contents_checksum": "743df6a3c3a9e30d248a3a412b1b53da8ae2c0409468ec70d2ffe3ea3cf09cd3",
-        "size": 1478989,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86_64-20250110133808.tar.gz",
+        "checksum": "b01bd3b2939f1fcff0ee7f5c0484bdc8abb9e91078bc1fd52f7eaecddb9d6b2f",
+        "contents_checksum": "266dfaaf7e1083085e27196f449ea63fbd0aa547665d17d8d248895d4b197301",
+        "size": 1525557,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86_64-20250613150750.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4264,16 +4264,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250110133808,
+        "build_number": 20250613150750,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "0400673577fd1f33bc76ebb5124d4e44e323e9ed238e92a003a2ab5b6cb8aa88",
-        "contents_checksum": "4d9e012ae0a17b9ccfebc7f7cb39e9fc0a60d3bf657352849a368830cbb2f2e3",
-        "size": 1436096,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86-20250110133808.tar.gz",
+        "checksum": "2323a4d299920851d1b56ab70d8332b5bb83fe4291c25a30641114f3c6ae47b7",
+        "contents_checksum": "a6d9cb2bbd9bff32e1ef0d4b9e33fd14d3457a2e68e0a655295cb08ed22af491",
+        "size": 1481232,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86-20250613150750.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4298,16 +4298,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250110133808,
+        "build_number": 20250613150750,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "033bdad92adca3f5a7a36d337f98371b04419682265c05139f23d54997e0f0d9",
-        "contents_checksum": "dbb7f23381fdf5a376b9949fb2351564790862c8c63160a59538e6e19dbf939e",
-        "size": 1506156,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86_64-20250110133808.tar.gz",
+        "checksum": "1e3f6823e717e7ce3ef3384efd15153847aecb24c5f167f072c6942b1949ffac",
+        "contents_checksum": "69ef70a70f9e6f01fa304c782c3f7367c678f44e47e5210315aa66b1903eb5d5",
+        "size": 1553467,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86_64-20250613150750.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4332,7 +4332,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250110133808,
+        "build_number": 20250613150750,
         "version_string": "1.0.0"
       }
     },
@@ -4609,10 +4609,10 @@
     },
     {
       "data": {
-        "checksum": "5a46d8845fcb1ab2b32ee00f2478778bf3b30f0a50f35bf757ccbf57e470a9db",
-        "contents_checksum": "536b06842157e365e7b0a26424b2c0d90e7074e4eebfa1a1ce8cebe4ccdbb3e1",
-        "size": 8155739,
-        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20250530172306.tar.gz",
+        "checksum": "6ea5d564f4e87b20d3bddfd29475c536cdb75c56ae03103f6f0f1b0f431f8ba6",
+        "contents_checksum": "f2126ae4fe1b95c9e7fc0736f5ff59d9e6411aa3275b395438c5fdf72d336fc8",
+        "size": 8223523,
+        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20250627154417.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4638,7 +4638,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
+        "build_number": 20250627154417,
         "version_string": ""
       }
     },
@@ -4919,10 +4919,10 @@
     },
     {
       "data": {
-        "checksum": "0918565f0d1c5f59391c4ce7005f5fc156b6e05ea1234a9851095b02dd4ad380",
-        "contents_checksum": "a65ce603d995280c13ebd7636ac5794429b3d49b7ca160e5f4f3904170d19ce5",
-        "size": 12382702,
-        "source": "components/google-cloud-sdk-gsutil-20250418150427.tar.gz",
+        "checksum": "7f9985fde535fb0814789507c2640de9da6cac28f70e73f90bc6022019aed9c4",
+        "contents_checksum": "134cd0b20104c6b46a48c7906c57e2e4f57c6c73370966a21d0226cc3bcfaca2",
+        "size": 12962791,
+        "source": "components/google-cloud-sdk-gsutil-20250627154417.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4942,8 +4942,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250418150427,
-        "version_string": "5.34"
+        "build_number": 20250627154417,
+        "version_string": "5.35"
       }
     },
     {
@@ -5042,15 +5042,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.20.837"
+        "version_string": "1.20.840"
       }
     },
     {
       "data": {
-        "checksum": "61a62449e6ca63747938316082b6c884a7ea98b69d59cc22c517c0bdf8c8814d",
-        "contents_checksum": "c871ed3679ec1746ddf8b20d8aa83301b586fe43c8196f150bd87f7f8aa7c2bc",
-        "size": 26104512,
-        "source": "components/google-cloud-sdk-istioctl-darwin-arm-20250523104322.tar.gz",
+        "checksum": "6a535bbac66c704e8e080d2b84ef9cbd1db9fbfca6511d109318c0db0d83f50b",
+        "contents_checksum": "59c374ae3d319a922b39210cf40355a9b7003c36c2f255fbb4c797943efd85c3",
+        "size": 26105210,
+        "source": "components/google-cloud-sdk-istioctl-darwin-arm-20250620144631.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5075,16 +5075,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250523104322,
-        "version_string": "1.20.837"
+        "build_number": 20250620144631,
+        "version_string": "1.20.840"
       }
     },
     {
       "data": {
-        "checksum": "c60e582c87d882dc019e2b9eb47eeed8fc719f0e40e8254e3681294928208b89",
-        "contents_checksum": "0840b04bbf156892ac09d38de8f861f41da73da8bed069a59a1e6487590b2422",
-        "size": 27668533,
-        "source": "components/google-cloud-sdk-istioctl-darwin-x86_64-20250523104322.tar.gz",
+        "checksum": "08c324fc4f2d0e065e2e19be20b2738d0dfccf79b525cda110c9dc569dd48f4c",
+        "contents_checksum": "18f3b5572e8398f805d1a946896191242326b9699fb7454221714cd348bfed86",
+        "size": 27668902,
+        "source": "components/google-cloud-sdk-istioctl-darwin-x86_64-20250620144631.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5109,16 +5109,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250523104322,
-        "version_string": "1.20.837"
+        "build_number": 20250620144631,
+        "version_string": "1.20.840"
       }
     },
     {
       "data": {
-        "checksum": "015d86d1011c01c51d306625448cdfc42ad52c95a2dcc602b3c9f2e75f3d5a7d",
-        "contents_checksum": "ef4655b9ab532492494f8bb062a0b0da6a43755e96a5401ace059e169b60b797",
-        "size": 24614552,
-        "source": "components/google-cloud-sdk-istioctl-linux-arm-20250523104322.tar.gz",
+        "checksum": "38a6d56981f2558271d6f99cb21320557004b4547be540502a09b1939bacea98",
+        "contents_checksum": "fcf6cf1f2514481fd9ea1c3cb7cb9cc180d4bdf8564addfdb79a92d7f1c5a4fc",
+        "size": 24615117,
+        "source": "components/google-cloud-sdk-istioctl-linux-arm-20250620144631.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5143,16 +5143,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250523104322,
-        "version_string": "1.20.837"
+        "build_number": 20250620144631,
+        "version_string": "1.20.840"
       }
     },
     {
       "data": {
-        "checksum": "e1cbe033b24f860e0113cc6ddd7aa0439907e80c6dbda4d98123b6243d30ed0e",
-        "contents_checksum": "d79876542a175fd5e7878d7d40224f042d6c44905e71570025e4bb6b4fc6f785",
-        "size": 26939221,
-        "source": "components/google-cloud-sdk-istioctl-linux-x86_64-20250523104322.tar.gz",
+        "checksum": "30e19562ed7f120b9889a06516eec647d36a33285a20a525f81494eeb5cb33c7",
+        "contents_checksum": "84dd21ead564b4bb5c9916a50e66633ec768f0d2e3caa2e8ee58f4c0b060e6b0",
+        "size": 26939876,
+        "source": "components/google-cloud-sdk-istioctl-linux-x86_64-20250620144631.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5177,8 +5177,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250523104322,
-        "version_string": "1.20.837"
+        "build_number": 20250620144631,
+        "version_string": "1.20.840"
       }
     },
     {
@@ -5385,10 +5385,10 @@
     },
     {
       "data": {
-        "checksum": "ada62af1e365a44170ab5d4548e0b908e1070d77df30c74d06bc1d946c531309",
-        "contents_checksum": "cca10719b2395a96a7e17161742be006e696372de274c0652c78506bb39c31ef",
-        "size": 124150134,
-        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20250516153006.tar.gz",
+        "checksum": "1690452a54d93c496203b687da2767f02470a5f7925dda6109e9c2fd8946cce9",
+        "contents_checksum": "61a18902ef853a0b29d4e198368c244a4943c58add01a6182162a61900abf67f",
+        "size": 124153356,
+        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20250627154417.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5414,16 +5414,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250516153006,
+        "build_number": 20250627154417,
         "version_string": "1.32.4"
       }
     },
     {
       "data": {
-        "checksum": "89253330b616335dd0b5467c23e4e3ab1fde30c9fe65a56527cfaadc810a7821",
-        "contents_checksum": "66a991b24da7e984b3b7a652588e6fc384c064037c8ea683267f98a3b98d1fbf",
-        "size": 132977068,
-        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20250516153006.tar.gz",
+        "checksum": "766bbb0e4461041de3f4e240a1242731e73ae4cb3fd99e79cdf50b6820ad5728",
+        "contents_checksum": "a537e610ca2167d1cc26b94f09159d087cd9c8b531b043fbce9b130382ca1cd8",
+        "size": 132979994,
+        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20250627154417.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5449,16 +5449,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250516153006,
+        "build_number": 20250627154417,
         "version_string": "1.32.4"
       }
     },
     {
       "data": {
-        "checksum": "f4836337bb8f2438bafc9f4b54f29112407e00503935d868854d72f09ac3c1ed",
-        "contents_checksum": "92337cee71f5c7bf73b5f63d87f79ea185bf9b599a528786df5da71a44f82aa8",
-        "size": 122773179,
-        "source": "components/google-cloud-sdk-kubectl-linux-arm-20250516153006.tar.gz",
+        "checksum": "4c0a82ff686efa478852e436caffe6dfa6ff26fe2eebd998da08d618522a576f",
+        "contents_checksum": "8a101ea76f8cfaf2af774e32894eeb4a1571dc26fb44b5856c2fc2e2dbc2c6b1",
+        "size": 122774451,
+        "source": "components/google-cloud-sdk-kubectl-linux-arm-20250627154417.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5484,16 +5484,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250516153006,
+        "build_number": 20250627154417,
         "version_string": "1.32.4"
       }
     },
     {
       "data": {
-        "checksum": "cbb7e43c601bc296884d31808d2b21b7f5e4534319f964a87ecee908f966eb4f",
-        "contents_checksum": "fac8e16b3e35d28be6a3a043e1a4f5732bc9a320bd871154361918989825c7b8",
-        "size": 120479124,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86-20250516153006.tar.gz",
+        "checksum": "fd3f6f76b4a02e90b069a384d85c49e4c8c1e91ebd055e0c9d45bf3fa1e5db97",
+        "contents_checksum": "70c536fbf7c5992c2775a038c8e3860e9a2eb3f77fbd6d641ea5c1b1aebb963c",
+        "size": 120481861,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86-20250627154417.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5519,16 +5519,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250516153006,
+        "build_number": 20250627154417,
         "version_string": "1.32.4"
       }
     },
     {
       "data": {
-        "checksum": "1beeb68dcbae36d56496618398a364ef139f7c8dfb0a37644af9abaff88e806c",
-        "contents_checksum": "40b655866c317e3f577065e38f5889d83d464fbdc24a13a0105d563bbf760253",
-        "size": 130323919,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20250516153006.tar.gz",
+        "checksum": "8e35b176985f089345ebc13b7d0b09898f37586a3ecfd76c65fd9f8e8935354a",
+        "contents_checksum": "5ad77efdbd9babc8fed39a48265e50773694002d2d20dc5b32b7b90853433069",
+        "size": 130324723,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20250627154417.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5554,7 +5554,7 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250516153006,
+        "build_number": 20250627154417,
         "version_string": "1.32.4"
       }
     },
@@ -5764,10 +5764,10 @@
     },
     {
       "data": {
-        "checksum": "220d14b05c431400978f2c852b8a46d5b221ab266209d3323837e5efcf0f0740",
-        "contents_checksum": "3231b68572ed1e40dc0459e7b1b56eae27c50d841e771209d43d3f55f7e1837f",
-        "size": 126544899,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86-20250516153006.tar.gz",
+        "checksum": "ec75a585faa96888d2c2d121ae8d9ef0184d507cd53dda7e6e343291b2b48936",
+        "contents_checksum": "b2bc07ae992fc7bb4fd6fc2e566710b4475c09bc3eabff816cf63e021927b4c1",
+        "size": 126544613,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86-20250627154417.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5795,16 +5795,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250516153006,
+        "build_number": 20250627154417,
         "version_string": "1.32.4"
       }
     },
     {
       "data": {
-        "checksum": "df410904bf5570200508bb9f00cd8f667bf906b905b8cd91cabad1f012ba4a10",
-        "contents_checksum": "725b9734079c70712a6c1482f678e5d64ca5bf0e09905860c8fa4292475fdb09",
-        "size": 133831260,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20250516153006.tar.gz",
+        "checksum": "dcd27cc055151111229304cb435579e245c337561966afebfd0ff08f99ee8863",
+        "contents_checksum": "00a333cef194545d19f20ed3a1e495b7e31c0f6324bb7087506a4c23401d885e",
+        "size": 133832607,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20250627154417.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5832,7 +5832,7 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250516153006,
+        "build_number": 20250627154417,
         "version_string": "1.32.4"
       }
     },
@@ -7017,10 +7017,10 @@
     },
     {
       "data": {
-        "checksum": "caa382f9f254d7b87413c87e6a717501bea385cf3cceb6388d2756f00318f1b7",
-        "contents_checksum": "89669e0a6be302acf1cf7e773e61d02b5514ccd84ae1e34a4dd7fa6eff1c5bef",
-        "size": 65391378,
-        "source": "components/google-cloud-sdk-pubsub-emulator-20250221145621.tar.gz",
+        "checksum": "9ddea582a739853664119864700c13651615be5e06a27095a4c46be6d89306a0",
+        "contents_checksum": "f75c58ad281ef11be814455ee2f00aa822a776c89ec75b81b7c4a01955bb169d",
+        "size": 65442887,
+        "source": "components/google-cloud-sdk-pubsub-emulator-20250606142749.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7038,8 +7038,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250221145621,
-        "version_string": "0.8.19"
+        "build_number": 20250606142749,
+        "version_string": "0.8.20"
       }
     },
     {
@@ -7076,15 +7076,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.1.3"
+        "version_string": "0.1.5"
       }
     },
     {
       "data": {
-        "checksum": "696db050bab75ab473afbcde3272e8203362906cfc559fb1484b6d43b5a4403f",
-        "contents_checksum": "9f40db821778035824c9e105788881067b4ae3920b4429a3a3b3e75a0f88c0b5",
-        "size": 7532455,
-        "source": "components/google-cloud-sdk-run-compose-darwin-arm-20250530172306.tar.gz",
+        "checksum": "0f422ad33327d44f02bfe530da3f6cb631b4b6d1cd0c0d639e4ed001a61098af",
+        "contents_checksum": "5ab02a0547c301101d71e60fde8bfbb3631b55b364977e6da501f3fce914c3e7",
+        "size": 7618989,
+        "source": "components/google-cloud-sdk-run-compose-darwin-arm-20250627154417.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7109,16 +7109,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
-        "version_string": "0.1.3"
+        "build_number": 20250627154417,
+        "version_string": "0.1.5"
       }
     },
     {
       "data": {
-        "checksum": "74b79939b1dbf6843220bf1a02e22bbf8b25a1069cf2631684e017bc8ebc0475",
-        "contents_checksum": "51fe889cc2743c8688be44ad40225f0b9650781b79b640a097344565c127d3f1",
-        "size": 7981064,
-        "source": "components/google-cloud-sdk-run-compose-darwin-x86_64-20250530172306.tar.gz",
+        "checksum": "e92f922e6f62ef4a4ace1ccfc704e0a559809a5881f6b471e71dbe971ca6084e",
+        "contents_checksum": "0a968cf6ab98701446f04b6f06ac7fe957dc2b959497ff7b5389bbfe0db7b29e",
+        "size": 8075540,
+        "source": "components/google-cloud-sdk-run-compose-darwin-x86_64-20250627154417.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7143,16 +7143,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
-        "version_string": "0.1.3"
+        "build_number": 20250627154417,
+        "version_string": "0.1.5"
       }
     },
     {
       "data": {
-        "checksum": "c84da95bad5f8a8a02934ad56bf1bf703afc3bfda1d9518a0a53cb0f077b1989",
-        "contents_checksum": "c6cb96bf3dd9e7f9d8485a0a963f3634bc4c0274898e76279836fe72f904a01c",
-        "size": 7168080,
-        "source": "components/google-cloud-sdk-run-compose-linux-arm-20250530172306.tar.gz",
+        "checksum": "9fb11cb25cfff0d30d0fe94a7eb0521dc425fd32d6a5c978620c0c7b687ba7a8",
+        "contents_checksum": "4fbb6a65d98aeda412e7ff44e2667d1a30cb02f9eedbe9790c6869236ba6c24d",
+        "size": 7265974,
+        "source": "components/google-cloud-sdk-run-compose-linux-arm-20250627154417.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7177,16 +7177,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
-        "version_string": "0.1.3"
+        "build_number": 20250627154417,
+        "version_string": "0.1.5"
       }
     },
     {
       "data": {
-        "checksum": "1364ae05cd44c8087cb50bf0cbc6840752d311ba3ec4c1e653a84ddc2b084dbd",
-        "contents_checksum": "92bbc879f922feaf77a5b8aef0d26cf688079fe965f82629229710896a62b032",
-        "size": 7842562,
-        "source": "components/google-cloud-sdk-run-compose-linux-x86-20250530172306.tar.gz",
+        "checksum": "4fc6049012cd1e2df08db39324074c3e55429097ad59c9744fa2d40a00bb8100",
+        "contents_checksum": "6b6976efcd2053c364e16348b4a4aeb548f72e80f44681a395b1d5d3c5f80100",
+        "size": 7950180,
+        "source": "components/google-cloud-sdk-run-compose-linux-x86-20250627154417.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7211,16 +7211,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
-        "version_string": "0.1.3"
+        "build_number": 20250627154417,
+        "version_string": "0.1.5"
       }
     },
     {
       "data": {
-        "checksum": "7b0f52f7e1f958a08b126f6f55f6ea1175f29c1618ca9c406b0893f6b054dc14",
-        "contents_checksum": "63111aecb49763e975b56c34638ead896a15cb7938e0feb29451b1e38c09cb39",
-        "size": 7842575,
-        "source": "components/google-cloud-sdk-run-compose-linux-x86_64-20250530172306.tar.gz",
+        "checksum": "4cdebcdc61c0cb2cbc8fbb7b8931bed9035451ae9c36caf006e0f22130d7d073",
+        "contents_checksum": "16629584e828685db7411511b8df704c0a8d882a4a1afc0689adacc0ba117c0b",
+        "size": 7950166,
+        "source": "components/google-cloud-sdk-run-compose-linux-x86_64-20250627154417.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7245,16 +7245,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
-        "version_string": "0.1.3"
+        "build_number": 20250627154417,
+        "version_string": "0.1.5"
       }
     },
     {
       "data": {
-        "checksum": "dc61a55df18d889789b403027110b176c4f853616cb254e1b80982d48f36d029",
-        "contents_checksum": "b7b6ee4b5b994760b1c8ffa7c8ecb69baaff0dfa2b6f880669b0166cf795989f",
-        "size": 8045780,
-        "source": "components/google-cloud-sdk-run-compose-windows-x86-20250530172306.tar.gz",
+        "checksum": "c4395ef683718ca5418685077368a704a5d71d5f1631fc1ef68051b14eecd46a",
+        "contents_checksum": "cb0680cf6605eb97b7c781727bfa845fda7d984caedb0b33dffcda85facae1a8",
+        "size": 8136373,
+        "source": "components/google-cloud-sdk-run-compose-windows-x86-20250627154417.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7279,16 +7279,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
-        "version_string": "0.1.3"
+        "build_number": 20250627154417,
+        "version_string": "0.1.5"
       }
     },
     {
       "data": {
-        "checksum": "77d25fa5fb9c68b9db0936391b549744c49cdd3e57348a7c11ada1ff23e6a155",
-        "contents_checksum": "b7b6ee4b5b994760b1c8ffa7c8ecb69baaff0dfa2b6f880669b0166cf795989f",
-        "size": 8045783,
-        "source": "components/google-cloud-sdk-run-compose-windows-x86_64-20250530172306.tar.gz",
+        "checksum": "3c506de46e891a47da8c5724375cf880dceee84798cbb9069e7900185f1cb7ec",
+        "contents_checksum": "cb0680cf6605eb97b7c781727bfa845fda7d984caedb0b33dffcda85facae1a8",
+        "size": 8136376,
+        "source": "components/google-cloud-sdk-run-compose-windows-x86_64-20250627154417.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7313,8 +7313,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
-        "version_string": "0.1.3"
+        "build_number": 20250627154417,
+        "version_string": "0.1.5"
       }
     },
     {
@@ -7527,6 +7527,210 @@
         "version_string": "2.16.0"
       }
     },
+    {
+      "dependencies": [
+        "spanner-cli-darwin-arm",
+        "spanner-cli-darwin-x86_64",
+        "spanner-cli-linux-arm",
+        "spanner-cli-linux-x86_64",
+        "spanner-cli-windows-x86_64"
+      ],
+      "details": {
+        "description": "An interactive shell for Spanner.",
+        "display_name": "Spanner Cli"
+      },
+      "gdu_only": false,
+      "id": "spanner-cli",
+      "is_configuration": false,
+      "is_hidden": false,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "arm",
+          "x86_64"
+        ],
+        "operating_systems": [
+          "LINUX",
+          "MACOSX",
+          "WINDOWS"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 0,
+        "version_string": "1.0.0"
+      }
+    },
+    {
+      "data": {
+        "checksum": "1e85b8819e3a7d5373707fd1ace7c13aa9f9a4c5e74b8e8101c6685e2e3d55df",
+        "contents_checksum": "98ab7bef05a98221baec7e78dda795a7738208f706470dc6bc57551afeb9142a",
+        "size": 12730911,
+        "source": "components/google-cloud-sdk-spanner-cli-darwin-arm-20250620144631.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "spanner-cli"
+      ],
+      "details": {
+        "description": "An interactive shell for Spanner.",
+        "display_name": "Spanner Cli (Platform Specific)"
+      },
+      "gdu_only": false,
+      "id": "spanner-cli-darwin-arm",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "arm"
+        ],
+        "operating_systems": [
+          "MACOSX"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20250620144631,
+        "version_string": "1.0.0"
+      }
+    },
+    {
+      "data": {
+        "checksum": "50edc3f309a4516d3dc418fa85309f8d6221539b5912b54d223018e12bcc858d",
+        "contents_checksum": "6efcb266dcb164a14b2d614e6801aaec682e8919a5c8f4e178f6e02316f88218",
+        "size": 13044243,
+        "source": "components/google-cloud-sdk-spanner-cli-darwin-x86_64-20250620144631.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "spanner-cli"
+      ],
+      "details": {
+        "description": "An interactive shell for Spanner.",
+        "display_name": "Spanner Cli (Platform Specific)"
+      },
+      "gdu_only": false,
+      "id": "spanner-cli-darwin-x86_64",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "x86_64"
+        ],
+        "operating_systems": [
+          "MACOSX"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20250620144631,
+        "version_string": "1.0.0"
+      }
+    },
+    {
+      "data": {
+        "checksum": "80d1ea43f2fa7e70fcfdf94f6f32412b06cda7254f316fe7593bb02f53e29a92",
+        "contents_checksum": "77fe3fb5df1bb9e818bf1855ea4b471a2921fc4536ea496a773aa478a56c4d3c",
+        "size": 12057272,
+        "source": "components/google-cloud-sdk-spanner-cli-linux-arm-20250620144631.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "spanner-cli"
+      ],
+      "details": {
+        "description": "An interactive shell for Spanner.",
+        "display_name": "Spanner Cli (Platform Specific)"
+      },
+      "gdu_only": false,
+      "id": "spanner-cli-linux-arm",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "arm"
+        ],
+        "operating_systems": [
+          "LINUX"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20250620144631,
+        "version_string": "1.0.0"
+      }
+    },
+    {
+      "data": {
+        "checksum": "6b1143b01803cb95e2e1d7671d9d1143db308b02f6b31995360bb566bb832e54",
+        "contents_checksum": "858a283a05f94c7edb7376203bac1150842489e8a71fbe9d8b833291272fd785",
+        "size": 13048603,
+        "source": "components/google-cloud-sdk-spanner-cli-linux-x86_64-20250620144631.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "spanner-cli"
+      ],
+      "details": {
+        "description": "An interactive shell for Spanner.",
+        "display_name": "Spanner Cli (Platform Specific)"
+      },
+      "gdu_only": false,
+      "id": "spanner-cli-linux-x86_64",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "x86_64"
+        ],
+        "operating_systems": [
+          "LINUX"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20250620144631,
+        "version_string": "1.0.0"
+      }
+    },
+    {
+      "data": {
+        "checksum": "f1f1364f20281dac23ba79e7bd70095e4bc894dc96316b606101df4302aa20fd",
+        "contents_checksum": "bc7c10be794d1cbdb81b66dda4c7f59433b0c4bc394852eabe7f26b5e9a9fc79",
+        "size": 13238197,
+        "source": "components/google-cloud-sdk-spanner-cli-windows-x86_64-20250620144631.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "spanner-cli"
+      ],
+      "details": {
+        "description": "An interactive shell for Spanner.",
+        "display_name": "Spanner Cli (Platform Specific)"
+      },
+      "gdu_only": false,
+      "id": "spanner-cli-windows-x86_64",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "x86_64"
+        ],
+        "operating_systems": [
+          "WINDOWS"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20250620144631,
+        "version_string": "1.0.0"
+      }
+    },
     {
       "dependencies": [
         "spanner-migration-tool-linux-x86_64"
@@ -7551,15 +7755,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "3.9.0"
+        "version_string": "3.10.0"
       }
     },
     {
       "data": {
-        "checksum": "b352c9a52a43226442d3af353d31c9e0165174c9e112d45e9846d2a076febb46",
-        "contents_checksum": "4c8ce5c8751404cab2deb1a22057e5b2dedd22d7f8fb937f35e878a5aa68b1b1",
-        "size": 30419587,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20250509144819.tar.gz",
+        "checksum": "adf76aca6d1fd145f5ceaad4b0723c5d6c0cbeece3e99a8061c191c14d0cf302",
+        "contents_checksum": "b98d5d620e04335604b94684ba77590ad5189039087836556c5efd1e944ea978",
+        "size": 30429718,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20250620144631.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7584,8 +7788,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250509144819,
-        "version_string": "3.9.0"
+        "build_number": 20250620144631,
+        "version_string": "3.10.0"
       }
     },
     {
@@ -7849,10 +8053,10 @@
     },
     {
       "data": {
-        "checksum": "38dd41f5f68ed32e47945cafc9224d0b8de4e9b869561cdbb82185610311b959",
-        "contents_checksum": "0bedb80a10390995c553ce959ab8eac058e0e4186b9b5ae1896e549705de532a",
-        "size": 59703778,
-        "source": "components/google-cloud-sdk-tests-20250530172306.tar.gz",
+        "checksum": "f308782f7c94c3ab30d8f4e6c74031e24334ea0f354c1a3430ef3fff46b9dafa",
+        "contents_checksum": "eb8599ab76e6da999ecd9fa905b20000bc4b911998366209a210f2210c796651",
+        "size": 59809250,
+        "source": "components/google-cloud-sdk-tests-20250627154417.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7870,8 +8074,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
-        "version_string": "2025.05.30"
+        "build_number": 20250627154417,
+        "version_string": "2025.06.27"
       }
     }
   ],
@@ -7890,11 +8094,11 @@
   ],
   "post_processing_command": "components post-process",
   "release_notes_url": "RELEASE_NOTES",
-  "revision": 20250530172306,
+  "revision": 20250627154417,
   "schema_version": {
     "no_update": false,
     "url": "https://dl.google.com/dl/cloudsdk/channels/rapid/google-cloud-sdk.tar.gz",
     "version": 3
   },
-  "version": "525.0.0"
+  "version": "529.0.0"
 }
diff --git a/pkgs/tools/admin/google-cloud-sdk/data.nix b/pkgs/tools/admin/google-cloud-sdk/data.nix
index 571b04d6c049..0171f676c0f8 100644
--- a/pkgs/tools/admin/google-cloud-sdk/data.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/data.nix
@@ -1,27 +1,27 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "525.0.0";
+  version = "529.0.0";
   googleCloudSdkPkgs = {
     x86_64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-525.0.0-linux-x86_64.tar.gz";
-      sha256 = "1d4hf6bs38dngkj6nfhskhvg5jrn54c305bbv1ir6kiywqw570x8";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-529.0.0-linux-x86_64.tar.gz";
+      sha256 = "0sxih3rzr9hlzzzw37pnbr9q09qfyac42qxn4nf6agl3wlwqq0xr";
     };
     x86_64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-525.0.0-darwin-x86_64.tar.gz";
-      sha256 = "01gbxs0zddcx6s3xppfiqljffis70x0c6qbbwzap4wv6rd51xahg";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-529.0.0-darwin-x86_64.tar.gz";
+      sha256 = "1sfk07z9bs99kypfn0wjlw0j7zdyc5bfzl712fbsw6zx5yr4s96j";
     };
     aarch64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-525.0.0-linux-arm.tar.gz";
-      sha256 = "0lfls47gvr6495sfyd6v8aqqllgcx8v3429j39532ajg5x6f2hgk";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-529.0.0-linux-arm.tar.gz";
+      sha256 = "1av7ilxvlwj1hgsjqz1g82r8wsnx0qnp8nk6iqj94s51blvqc777";
     };
     aarch64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-525.0.0-darwin-arm.tar.gz";
-      sha256 = "0vibm5zs5izjad3szsqmcs0yak6ydibb4gz7aslg31hv6919gic4";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-529.0.0-darwin-arm.tar.gz";
+      sha256 = "1klzp0csslpnr7gc5l3g5hp33afsd93v6v6d2aj3m4lpa939iz3m";
     };
     i686-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-525.0.0-linux-x86.tar.gz";
-      sha256 = "1icf4nchbidf5b8qrqxa7jbymrxyc5l8mwikdn3q9a65f32ks87z";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-529.0.0-linux-x86.tar.gz";
+      sha256 = "1ss9a3vqp0j1v9h46ir3a51v4vpr2glfiww4f93cp2wjz5aq6m10";
     };
   };
 }
