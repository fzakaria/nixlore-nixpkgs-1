From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zipline: update prisma patch
Date: Sun, 02 Feb 2025 00:35:24 +0000
Message-ID: <378695.patch.08ebf72d5615@nixpkgs.nixlore.dev>
In-Reply-To: <378695@nixpkgs.nixlore.dev>
References: <378695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378695/commits/08ebf72d561539137815b6921a4fc902bfbf3a43
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zipline/package.nix   |   4 +-
 pkgs/by-name/zi/zipline/prisma6.patch | 461 +++++++++++++-------------
 2 files changed, 239 insertions(+), 226 deletions(-)

diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
index 6e42d6cf9397..10e85d82b697 100644
--- a/pkgs/by-name/zi/zipline/package.nix
+++ b/pkgs/by-name/zi/zipline/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    # Update prisma to match the version in nixpkgs exactly (currently 6.0.1). To create this patch, change the
+    # Update prisma to match the version in nixpkgs exactly (currently 6.3.0). To create this patch, change the
     # versions in `package.json`, then run `nix run nixpkgs#yarn-berry -- install --mode update-lockfile`
     # to update `yarn.lock`.
     ./prisma6.patch
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
       yarn install --immutable --mode skip-build
     '';
 
-    outputHash = "sha256-kWE6YVhyH5Lk/SO0h624Zq9/6ztoUE3FNzHB0dyl5aI=";
+    outputHash = "sha256-c7U/PMlulbjzWx0w4jstgfjeDYPkmfcXIRCDEQxhirA=";
     outputHashMode = "recursive";
   };
 
diff --git a/pkgs/by-name/zi/zipline/prisma6.patch b/pkgs/by-name/zi/zipline/prisma6.patch
index 9d2ffdb53f9d..e2daba87c638 100644
--- a/pkgs/by-name/zi/zipline/prisma6.patch
+++ b/pkgs/by-name/zi/zipline/prisma6.patch
@@ -1,5 +1,5 @@
 diff --git a/package.json b/package.json
-index 9276e5f..ded1f51 100644
+index 41a84b7..eab012b 100644
 --- a/package.json
 +++ b/package.json
 @@ -39,9 +39,9 @@
@@ -9,9 +9,9 @@ index 9276e5f..ded1f51 100644
 -    "@prisma/client": "^5.1.1",
 -    "@prisma/internals": "^5.1.1",
 -    "@prisma/migrate": "^5.1.1",
-+    "@prisma/client": "6.0.1",
-+    "@prisma/internals": "6.0.1",
-+    "@prisma/migrate": "6.0.1",
++    "@prisma/client": "6.3.0",
++    "@prisma/internals": "6.3.0",
++    "@prisma/migrate": "6.3.0",
      "@sapphire/shapeshift": "^3.9.3",
      "@tabler/icons-react": "^2.41.0",
      "@tanstack/react-query": "^4.28.0",
@@ -20,12 +20,12 @@ index 9276e5f..ded1f51 100644
      "next": "^14.0.3",
      "otplib": "^12.0.1",
 -    "prisma": "^5.1.1",
-+    "prisma": "6.0.1",
++    "prisma": "6.3.0",
      "prismjs": "^1.29.0",
      "qrcode": "^1.5.3",
      "react": "^18.2.0",
 diff --git a/yarn.lock b/yarn.lock
-index 633a054..6ba71b9 100644
+index 633a054..73e8f77 100644
 --- a/yarn.lock
 +++ b/yarn.lock
 @@ -12,201 +12,6 @@ __metadata:
@@ -274,7 +274,7 @@ index 633a054..6ba71b9 100644
  "@otplib/core@npm:^12.0.1":
    version: 12.0.1
    resolution: "@otplib/core@npm:12.0.1"
-@@ -1197,186 +979,121 @@ __metadata:
+@@ -1197,186 +979,129 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -283,49 +283,52 @@ index 633a054..6ba71b9 100644
 -  resolution: "@prisma/client@npm:5.6.0"
 -  dependencies:
 -    "@prisma/engines-version": 5.6.0-32.e95e739751f42d8ca026f6b910f5a2dc5adeaeee
-+"@prisma/client@npm:6.0.1":
-+  version: 6.0.1
-+  resolution: "@prisma/client@npm:6.0.1"
++"@prisma/client@npm:6.3.0":
++  version: 6.3.0
++  resolution: "@prisma/client@npm:6.3.0"
    peerDependencies:
      prisma: "*"
++    typescript: ">=5.1.0"
    peerDependenciesMeta:
      prisma:
        optional: true
 -  checksum: 51abfba1c066ff6a79d5c6aad5eed6bdde6fbafa5a1d6e17f3aa2b0f8ed55541079b2526bc0372158953d1146c8dd9c6fbcd137cf7fb2ace1022b02cc55675ab
-+  checksum: a860cba31cd69fb845af0c2e6c461847e66560a2719d7786f1d3bd8de245c99e794aee7e94f1f8339d307161f57070dc6ef138283a57b5d92077f39e96ca40ba
++    typescript:
++      optional: true
++  checksum: 1f4cd89653cc96b3d6de7c7711e041e1fea9cca0b0af7b46d55159a9b4006d53aaec325eb52dfb4561a0a1fae471490f960695e8287a506764475f8383a55316
    languageName: node
    linkType: hard
  
 -"@prisma/debug@npm:5.6.0":
 -  version: 5.6.0
 -  resolution: "@prisma/debug@npm:5.6.0"
-+"@prisma/debug@npm:6.0.1":
-+  version: 6.0.1
-+  resolution: "@prisma/debug@npm:6.0.1"
-+  checksum: 526e0115ab9f6e6e357a92a29ff605fbf1152ab98d8663036ed7a4ac19c6e4e75932f6135bf00fc331c04612706e08ba5ebb7f96bbdad9c009fed856aad39499
++"@prisma/debug@npm:6.3.0":
++  version: 6.3.0
++  resolution: "@prisma/debug@npm:6.3.0"
++  checksum: 148bbdf9555b8636cb876ff03b287dd048a0c0a4aa848a4bd53021227953c6e8d84bf43604123c43f768ed3f52134680aca2026e67340dad05ac1474699e3e5e
 +  languageName: node
 +  linkType: hard
 +
-+"@prisma/engines-version@npm:5.23.0-27.5dbef10bdbfb579e07d35cc85fb1518d357cb99e":
-+  version: 5.23.0-27.5dbef10bdbfb579e07d35cc85fb1518d357cb99e
-+  resolution: "@prisma/engines-version@npm:5.23.0-27.5dbef10bdbfb579e07d35cc85fb1518d357cb99e"
-+  checksum: 0921f3435767deb611c86c5f1f92ca2752310f477e3ef9eecfbe5ec26613d45b0e321df10c22e3fea1272e78ace4ea093dcc6843a0c11cc6334d51682fc12be2
++"@prisma/engines-version@npm:6.3.0-17.acc0b9dd43eb689cbd20c9470515d719db10d0b0":
++  version: 6.3.0-17.acc0b9dd43eb689cbd20c9470515d719db10d0b0
++  resolution: "@prisma/engines-version@npm:6.3.0-17.acc0b9dd43eb689cbd20c9470515d719db10d0b0"
++  checksum: 545baff9f8bec9d43a1a3a280f87c9565562d885c2c28c03179c93626fca106f74a8f4f53a14fadb2664aea7748a871e4742986a494af0a9c219905dfdf0dda7
 +  languageName: node
 +  linkType: hard
 +
-+"@prisma/engines@npm:6.0.1":
-+  version: 6.0.1
-+  resolution: "@prisma/engines@npm:6.0.1"
++"@prisma/engines@npm:6.3.0":
++  version: 6.3.0
++  resolution: "@prisma/engines@npm:6.3.0"
    dependencies:
 -    "@types/debug": 4.1.12
 -    debug: 4.3.4
 -    strip-ansi: 6.0.1
 -  checksum: 8244201d8e9f479fe4697f4f38c70f628e96c1d64e9331ea436ce79a79159cd358a0bec95668c941db86a3462474148f89ad19c7f5bae28a6178cd9c61f3a6d4
-+    "@prisma/debug": 6.0.1
-+    "@prisma/engines-version": 5.23.0-27.5dbef10bdbfb579e07d35cc85fb1518d357cb99e
-+    "@prisma/fetch-engine": 6.0.1
-+    "@prisma/get-platform": 6.0.1
-+  checksum: a61bdb842fa86a44337d876e14e9f903862d9d7eb133e30a217b94da1b0d839cbfc82532e738194ccf045a9aa452f19c1328ac6782076a83df71839e9fc5573b
++    "@prisma/debug": 6.3.0
++    "@prisma/engines-version": 6.3.0-17.acc0b9dd43eb689cbd20c9470515d719db10d0b0
++    "@prisma/fetch-engine": 6.3.0
++    "@prisma/get-platform": 6.3.0
++  checksum: f19720bbbe2a0e0498d92e889f0c4e02796559b6f5322a0aa514606a2a44cdcdc8a0ac6512ad73ff7bd9adbca189f4ebd3bfd29997ed5ad9e5b05a03cb02a414
    languageName: node
    linkType: hard
  
@@ -346,9 +349,9 @@ index 633a054..6ba71b9 100644
 -"@prisma/fetch-engine@npm:5.6.0":
 -  version: 5.6.0
 -  resolution: "@prisma/fetch-engine@npm:5.6.0"
-+"@prisma/fetch-engine@npm:6.0.1":
-+  version: 6.0.1
-+  resolution: "@prisma/fetch-engine@npm:6.0.1"
++"@prisma/fetch-engine@npm:6.3.0":
++  version: 6.3.0
++  resolution: "@prisma/fetch-engine@npm:6.3.0"
    dependencies:
 -    "@prisma/debug": 5.6.0
 -    "@prisma/get-platform": 5.6.0
@@ -368,36 +371,36 @@ index 633a054..6ba71b9 100644
 -    temp-dir: 2.0.0
 -    tempy: 1.0.1
 -  checksum: 53c7a90e3e578fd1e8971253ae9d92495464a9526235b96b461c93fd7b718c8712620f0ad3d9b633cb0e187af86a1f786d64888c3af0bebdc4cc9b0937fb7bfb
-+    "@prisma/debug": 6.0.1
-+    "@prisma/engines-version": 5.23.0-27.5dbef10bdbfb579e07d35cc85fb1518d357cb99e
-+    "@prisma/get-platform": 6.0.1
-+  checksum: ab4196aceb843ad81a888a44db674fba32c1af70cafcfb0f5987fe3eb7c4441de901b05e7ffbb1d6c5c3c33df79bc646f2d721c36c75e90799cd7133a7b15651
++    "@prisma/debug": 6.3.0
++    "@prisma/engines-version": 6.3.0-17.acc0b9dd43eb689cbd20c9470515d719db10d0b0
++    "@prisma/get-platform": 6.3.0
++  checksum: 0e9a34334cbd59480223d2773b731a74b3a4e84d60d44f5cd131c31d0853c15300eec4da4890d4e8ba7b523a988946536e2d887a40fca4d4cbe9a7c4c6394e06
    languageName: node
    linkType: hard
  
 -"@prisma/generator-helper@npm:5.6.0":
 -  version: 5.6.0
 -  resolution: "@prisma/generator-helper@npm:5.6.0"
-+"@prisma/generator-helper@npm:6.0.1":
-+  version: 6.0.1
-+  resolution: "@prisma/generator-helper@npm:6.0.1"
++"@prisma/generator-helper@npm:6.3.0":
++  version: 6.3.0
++  resolution: "@prisma/generator-helper@npm:6.3.0"
    dependencies:
 -    "@prisma/debug": 5.6.0
 -    "@types/cross-spawn": 6.0.5
 -    cross-spawn: 7.0.3
 -    kleur: 4.1.5
 -  checksum: b61af3b6e620bb72f1ddde3b6d90954f9707100a4eb6125f7c585fc9db0a26d23c8698bb8d2796893930e066fed9cfba526e23abce5da2f4b13b65f7904aea1d
-+    "@prisma/debug": 6.0.1
-+  checksum: abbfbeba06c9d038dae79ab347ed625ee60666a24ff04108536eca2cf05fd6096e69af3e3afb8a1f4d283d9a47ac594e4e1edfdc5c1d84959a1e5ed94b1323c5
++    "@prisma/debug": 6.3.0
++  checksum: 5c87ea6a2c4c8c3ccee1176f08d768e661272356f4d928d8e887c71336cb8e97c2a050d423dfdc4d1d33ca35fa47a4a65b8be46d36bf83be60c606d04a01829d
    languageName: node
    linkType: hard
  
 -"@prisma/get-platform@npm:5.6.0":
 -  version: 5.6.0
 -  resolution: "@prisma/get-platform@npm:5.6.0"
-+"@prisma/get-platform@npm:6.0.1":
-+  version: 6.0.1
-+  resolution: "@prisma/get-platform@npm:6.0.1"
++"@prisma/get-platform@npm:6.3.0":
++  version: 6.3.0
++  resolution: "@prisma/get-platform@npm:6.3.0"
    dependencies:
 -    "@prisma/debug": 5.6.0
 -    escape-string-regexp: 4.0.0
@@ -410,17 +413,17 @@ index 633a054..6ba71b9 100644
 -    terminal-link: 2.1.1
 -    ts-pattern: 5.0.5
 -  checksum: 691344e7c42ca7346dca3ea21293b36b34ff1688a3fb6f45405fc0119e4b55272f5bbb7e4f8556a0ba6308e52fe4b3f0dc0157c2c3399e8cd7d0028ae3568d22
-+    "@prisma/debug": 6.0.1
-+  checksum: 6aae982e6f4f8b89dcaf2da77b9aeede6853b28364d62c8bfd0912c324e0ec664810dc32cd69971c1f8df24d95f0d3f8edd455e240d810d3f0db4bd592fc1d4a
++    "@prisma/debug": 6.3.0
++  checksum: 6970d4bbf4ee82e6193e16615f57c242105d80708a2769a89b8b9dfda280b6dd994dbf5447088ce2d0fd74ea17a42402b485ab9b67e8bb02007df27a786566d1
    languageName: node
    linkType: hard
  
 -"@prisma/internals@npm:^5.1.1":
 -  version: 5.6.0
 -  resolution: "@prisma/internals@npm:5.6.0"
-+"@prisma/internals@npm:6.0.1":
-+  version: 6.0.1
-+  resolution: "@prisma/internals@npm:6.0.1"
++"@prisma/internals@npm:6.3.0":
++  version: 6.3.0
++  resolution: "@prisma/internals@npm:6.3.0"
    dependencies:
 -    "@antfu/ni": 0.21.8
 -    "@opentelemetry/api": 1.7.0
@@ -431,13 +434,13 @@ index 633a054..6ba71b9 100644
 -    "@prisma/get-platform": 5.6.0
 -    "@prisma/prisma-schema-wasm": 5.6.0-32.e95e739751f42d8ca026f6b910f5a2dc5adeaeee
 -    archiver: 6.0.1
-+    "@prisma/debug": 6.0.1
-+    "@prisma/engines": 6.0.1
-+    "@prisma/fetch-engine": 6.0.1
-+    "@prisma/generator-helper": 6.0.1
-+    "@prisma/get-platform": 6.0.1
-+    "@prisma/prisma-schema-wasm": 5.23.0-27.5dbef10bdbfb579e07d35cc85fb1518d357cb99e
-+    "@prisma/schema-files-loader": 6.0.1
++    "@prisma/debug": 6.3.0
++    "@prisma/engines": 6.3.0
++    "@prisma/fetch-engine": 6.3.0
++    "@prisma/generator-helper": 6.3.0
++    "@prisma/get-platform": 6.3.0
++    "@prisma/prisma-schema-wasm": 6.3.0-17.acc0b9dd43eb689cbd20c9470515d719db10d0b0
++    "@prisma/schema-files-loader": 6.3.0
      arg: 5.0.2
 -    checkpoint-client: 1.1.27
 -    cli-truncate: 2.1.0
@@ -472,16 +475,21 @@ index 633a054..6ba71b9 100644
 -    tmp: 0.2.1
 -    ts-pattern: 5.0.5
 -  checksum: 7a2130541a73e06b80f13b9c8ec6b5afb1ee28ee34a896e7c6fb9c057609159526f7152169f68e21b7b04d163da6f49332e322d00a3bce765a99e0d0fb339940
-+  checksum: 01c16a73641b04cf3e0766b82996643d418856d820908ed02e3db072b4522c2a912463f42e236fc831ac8829b5609de9ff0d05ebccd51a7b0d861319b8f387e2
++  peerDependencies:
++    typescript: ">=5.1.0"
++  peerDependenciesMeta:
++    typescript:
++      optional: true
++  checksum: 33c642e7b2b873fdbf99be39a407c1bb778dce8fcf9d138e9de58f2b4f1dae524142cf8c3ab52d52435628b4a14e378a9051edfcff726d38e8e1386a19354604
    languageName: node
    linkType: hard
  
 -"@prisma/migrate@npm:^5.1.1":
 -  version: 5.6.0
 -  resolution: "@prisma/migrate@npm:5.6.0"
-+"@prisma/migrate@npm:6.0.1":
-+  version: 6.0.1
-+  resolution: "@prisma/migrate@npm:6.0.1"
++"@prisma/migrate@npm:6.3.0":
++  version: 6.3.0
++  resolution: "@prisma/migrate@npm:6.3.0"
    dependencies:
 -    "@prisma/debug": 5.6.0
 -    "@prisma/get-platform": 5.6.0
@@ -500,11 +508,11 @@ index 633a054..6ba71b9 100644
 -    ora: 5.4.1
 -    pg: 8.11.3
 -    pkg-up: 3.1.0
-+    "@prisma/debug": 6.0.1
-+    "@prisma/engines-version": 5.23.0-27.5dbef10bdbfb579e07d35cc85fb1518d357cb99e
-+    "@prisma/generator-helper": 6.0.1
-+    "@prisma/get-platform": 6.0.1
-+    "@prisma/internals": 6.0.1
++    "@prisma/debug": 6.3.0
++    "@prisma/engines-version": 6.3.0-17.acc0b9dd43eb689cbd20c9470515d719db10d0b0
++    "@prisma/generator-helper": 6.3.0
++    "@prisma/get-platform": 6.3.0
++    "@prisma/internals": 6.3.0
      prompts: 2.4.2
 -    strip-ansi: 6.0.1
 -    strip-indent: 3.0.0
@@ -513,7 +521,7 @@ index 633a054..6ba71b9 100644
      "@prisma/generator-helper": "*"
      "@prisma/internals": "*"
 -  checksum: 587cf3ffb475d1fe4b8c508de6db88e30ba8adba178ded8c1eee422791eba98b74872e6c4b4125bd4ee4e4669fd14b22d28de44324b405d1257331dcea8733da
-+  checksum: 5f95c407c7924475711b1cc237b3d7e9dca8d419e1276e8dadb5cc00547a8590c07bf07f00861479dd7fbd396df511c61fe627541ad1ae9d0664aa2d07ccf0b2
++  checksum: f9993ebd269bc7b5d99f6a08650a9ea0d70edaa7cae9f79b123ac44066cfa5b77b8ec9bb306b26513867d7eac30086fa695757953cbb29f073b03c3df21f8a79
    languageName: node
    linkType: hard
  
@@ -521,24 +529,24 @@ index 633a054..6ba71b9 100644
 -  version: 5.6.0-32.e95e739751f42d8ca026f6b910f5a2dc5adeaeee
 -  resolution: "@prisma/prisma-schema-wasm@npm:5.6.0-32.e95e739751f42d8ca026f6b910f5a2dc5adeaeee"
 -  checksum: 36d7d5f706ffaddac3126d8b153d2ae0b7735f84708929ab1f3ee0d3de18e4bd471a1ddf2ae4fbc449dee04026b5157729ec7708eb96ad0b36e74957f1c3c950
-+"@prisma/prisma-schema-wasm@npm:5.23.0-27.5dbef10bdbfb579e07d35cc85fb1518d357cb99e":
-+  version: 5.23.0-27.5dbef10bdbfb579e07d35cc85fb1518d357cb99e
-+  resolution: "@prisma/prisma-schema-wasm@npm:5.23.0-27.5dbef10bdbfb579e07d35cc85fb1518d357cb99e"
-+  checksum: 2ed1d885967832476a695d6f6baeba766ae89f0e40b122a72213d97c343bb1be776634ffab50b2cc012a31e43a492f6c4f1da15509d1ebab85c2352770036d7f
++"@prisma/prisma-schema-wasm@npm:6.3.0-17.acc0b9dd43eb689cbd20c9470515d719db10d0b0":
++  version: 6.3.0-17.acc0b9dd43eb689cbd20c9470515d719db10d0b0
++  resolution: "@prisma/prisma-schema-wasm@npm:6.3.0-17.acc0b9dd43eb689cbd20c9470515d719db10d0b0"
++  checksum: ebfc795e262bb2c151619aca2d4cb65228a5ca8b84b8bceb39601ce35f860d38db63d707ca782851cf666ffbe138b7c0917ab0193ea8ef6a7dd46c50eb6b279f
 +  languageName: node
 +  linkType: hard
 +
-+"@prisma/schema-files-loader@npm:6.0.1":
-+  version: 6.0.1
-+  resolution: "@prisma/schema-files-loader@npm:6.0.1"
++"@prisma/schema-files-loader@npm:6.3.0":
++  version: 6.3.0
++  resolution: "@prisma/schema-files-loader@npm:6.3.0"
 +  dependencies:
-+    "@prisma/prisma-schema-wasm": 5.23.0-27.5dbef10bdbfb579e07d35cc85fb1518d357cb99e
++    "@prisma/prisma-schema-wasm": 6.3.0-17.acc0b9dd43eb689cbd20c9470515d719db10d0b0
 +    fs-extra: 11.1.1
-+  checksum: c55d445fbf6b7b6047e2014c939d31478b28457eaa4a48dd4586c8ebf49e72b6973532cef180696c5215d33b8e9031616a35b0717bf72e0f820a1fb9cc41519c
++  checksum: 4dbf3600571b19b2fe725e2a2f59c0ae025237e4e2c3a18d99395ce9bc83a9eff628155c3217269f27b90361459084102d77c0162a83a7157ff2d8f78c7641cf
    languageName: node
    linkType: hard
  
-@@ -1614,26 +1331,6 @@ __metadata:
+@@ -1614,26 +1339,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -565,7 +573,7 @@ index 633a054..6ba71b9 100644
  "@swc/helpers@npm:0.5.2":
    version: 0.5.2
    resolution: "@swc/helpers@npm:0.5.2"
-@@ -1688,20 +1385,6 @@ __metadata:
+@@ -1688,20 +1393,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -586,7 +594,7 @@ index 633a054..6ba71b9 100644
  "@types/body-parser@npm:*":
    version: 1.19.5
    resolution: "@types/body-parser@npm:1.19.5"
-@@ -1728,15 +1411,6 @@ __metadata:
+@@ -1728,15 +1419,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -602,7 +610,7 @@ index 633a054..6ba71b9 100644
  "@types/d3-array@npm:^3.0.3":
    version: 3.2.1
    resolution: "@types/d3-array@npm:3.2.1"
-@@ -1806,7 +1480,7 @@ __metadata:
+@@ -1806,7 +1488,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -611,7 +619,7 @@ index 633a054..6ba71b9 100644
    version: 4.1.12
    resolution: "@types/debug@npm:4.1.12"
    dependencies:
-@@ -1839,13 +1513,6 @@ __metadata:
+@@ -1839,13 +1521,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -625,7 +633,7 @@ index 633a054..6ba71b9 100644
  "@types/hast@npm:^2.0.0":
    version: 2.3.8
    resolution: "@types/hast@npm:2.3.8"
-@@ -1972,20 +1639,6 @@ __metadata:
+@@ -1972,20 +1647,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -646,7 +654,7 @@ index 633a054..6ba71b9 100644
  "@types/parse-json@npm:^4.0.0":
    version: 4.0.2
    resolution: "@types/parse-json@npm:4.0.2"
-@@ -2041,13 +1694,6 @@ __metadata:
+@@ -2041,13 +1702,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -660,7 +668,7 @@ index 633a054..6ba71b9 100644
  "@types/scheduler@npm:*":
    version: 0.16.6
    resolution: "@types/scheduler@npm:0.16.6"
-@@ -2106,23 +1752,6 @@ __metadata:
+@@ -2106,23 +1760,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -684,7 +692,7 @@ index 633a054..6ba71b9 100644
  "@typescript-eslint/eslint-plugin@npm:^6.11.0":
    version: 6.11.0
    resolution: "@typescript-eslint/eslint-plugin@npm:6.11.0"
-@@ -2436,15 +2065,6 @@ __metadata:
+@@ -2436,15 +2073,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -700,7 +708,7 @@ index 633a054..6ba71b9 100644
  "ansi-regex@npm:^5.0.1":
    version: 5.0.1
    resolution: "ansi-regex@npm:5.0.1"
-@@ -2515,35 +2135,6 @@ __metadata:
+@@ -2515,35 +2143,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -736,7 +744,7 @@ index 633a054..6ba71b9 100644
  "archy@npm:^1.0.0":
    version: 1.0.0
    resolution: "archy@npm:1.0.0"
-@@ -2706,13 +2297,6 @@ __metadata:
+@@ -2706,13 +2305,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -750,7 +758,7 @@ index 633a054..6ba71b9 100644
  "async@npm:^3.2.4":
    version: 3.2.5
    resolution: "async@npm:3.2.5"
-@@ -2729,13 +2313,6 @@ __metadata:
+@@ -2729,13 +2321,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -764,7 +772,7 @@ index 633a054..6ba71b9 100644
  "atomic-sleep@npm:^1.0.0":
    version: 1.0.0
    resolution: "atomic-sleep@npm:1.0.0"
-@@ -2844,7 +2421,7 @@ __metadata:
+@@ -2844,7 +2429,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -773,7 +781,7 @@ index 633a054..6ba71b9 100644
    version: 4.1.0
    resolution: "bl@npm:4.1.0"
    dependencies:
-@@ -2855,17 +2432,6 @@ __metadata:
+@@ -2855,17 +2440,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -791,7 +799,7 @@ index 633a054..6ba71b9 100644
  "block-stream2@npm:^2.1.0":
    version: 2.1.0
    resolution: "block-stream2@npm:2.1.0"
-@@ -2919,27 +2485,13 @@ __metadata:
+@@ -2919,27 +2493,13 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -820,7 +828,7 @@ index 633a054..6ba71b9 100644
  "buffer-from@npm:^1.0.0":
    version: 1.1.2
    resolution: "buffer-from@npm:1.1.2"
-@@ -2954,13 +2506,6 @@ __metadata:
+@@ -2954,13 +2514,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -834,7 +842,7 @@ index 633a054..6ba71b9 100644
  "buffer@npm:^5.5.0":
    version: 5.7.1
    resolution: "buffer@npm:5.7.1"
-@@ -3094,7 +2639,7 @@ __metadata:
+@@ -3094,7 +2647,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -843,7 +851,7 @@ index 633a054..6ba71b9 100644
    version: 4.1.2
    resolution: "chalk@npm:4.1.2"
    dependencies:
-@@ -3111,20 +2656,6 @@ __metadata:
+@@ -3111,20 +2664,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -864,7 +872,7 @@ index 633a054..6ba71b9 100644
  "chokidar@npm:^3.5.1":
    version: 3.5.3
    resolution: "chokidar@npm:3.5.3"
-@@ -3158,13 +2689,6 @@ __metadata:
+@@ -3158,13 +2697,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -878,7 +886,7 @@ index 633a054..6ba71b9 100644
  "clean-stack@npm:^2.0.0":
    version: 2.2.0
    resolution: "clean-stack@npm:2.2.0"
-@@ -3172,32 +2696,6 @@ __metadata:
+@@ -3172,32 +2704,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -911,7 +919,7 @@ index 633a054..6ba71b9 100644
  "client-only@npm:0.0.1":
    version: 0.0.1
    resolution: "client-only@npm:0.0.1"
-@@ -3216,13 +2714,6 @@ __metadata:
+@@ -3216,13 +2722,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -925,7 +933,7 @@ index 633a054..6ba71b9 100644
  "clsx@npm:1.1.1":
    version: 1.1.1
    resolution: "clsx@npm:1.1.1"
-@@ -3298,15 +2789,6 @@ __metadata:
+@@ -3298,15 +2797,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -941,7 +949,7 @@ index 633a054..6ba71b9 100644
  "comma-separated-tokens@npm:^2.0.0":
    version: 2.0.3
    resolution: "comma-separated-tokens@npm:2.0.3"
-@@ -3314,13 +2796,6 @@ __metadata:
+@@ -3314,13 +2804,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -955,7 +963,7 @@ index 633a054..6ba71b9 100644
  "commander@npm:^4.0.0":
    version: 4.1.1
    resolution: "commander@npm:4.1.1"
-@@ -3335,25 +2810,6 @@ __metadata:
+@@ -3335,25 +2818,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -981,7 +989,7 @@ index 633a054..6ba71b9 100644
  "concat-map@npm:0.0.1":
    version: 0.0.1
    resolution: "concat-map@npm:0.0.1"
-@@ -3433,25 +2889,6 @@ __metadata:
+@@ -3433,25 +2897,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1007,7 +1015,7 @@ index 633a054..6ba71b9 100644
  "cross-env@npm:^7.0.3":
    version: 7.0.3
    resolution: "cross-env@npm:7.0.3"
-@@ -3464,17 +2901,6 @@ __metadata:
+@@ -3464,17 +2909,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1025,7 +1033,7 @@ index 633a054..6ba71b9 100644
  "cross-spawn@npm:^6.0.5":
    version: 6.0.5
    resolution: "cross-spawn@npm:6.0.5"
-@@ -3488,10 +2914,14 @@ __metadata:
+@@ -3488,10 +2922,14 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1044,7 +1052,7 @@ index 633a054..6ba71b9 100644
    languageName: node
    linkType: hard
  
-@@ -3616,7 +3046,7 @@ __metadata:
+@@ -3616,7 +3054,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1053,7 +1061,7 @@ index 633a054..6ba71b9 100644
    version: 4.3.4
    resolution: "debug@npm:4.3.4"
    dependencies:
-@@ -3712,16 +3142,7 @@ __metadata:
+@@ -3712,16 +3150,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1071,7 +1079,7 @@ index 633a054..6ba71b9 100644
    version: 1.1.1
    resolution: "define-data-property@npm:1.1.1"
    dependencies:
-@@ -3732,13 +3153,6 @@ __metadata:
+@@ -3732,13 +3161,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1085,7 +1093,7 @@ index 633a054..6ba71b9 100644
  "define-lazy-prop@npm:^3.0.0":
    version: 3.0.0
    resolution: "define-lazy-prop@npm:3.0.0"
-@@ -3757,29 +3171,6 @@ __metadata:
+@@ -3757,29 +3179,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1115,7 +1123,7 @@ index 633a054..6ba71b9 100644
  "delegates@npm:^1.0.0":
    version: 1.0.0
    resolution: "delegates@npm:1.0.0"
-@@ -3787,13 +3178,6 @@ __metadata:
+@@ -3787,13 +3186,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1129,7 +1137,7 @@ index 633a054..6ba71b9 100644
  "dequal@npm:^2.0.0, dequal@npm:^2.0.3":
    version: 2.0.3
    resolution: "dequal@npm:2.0.3"
-@@ -3929,13 +3313,6 @@ __metadata:
+@@ -3929,13 +3321,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1143,7 +1151,7 @@ index 633a054..6ba71b9 100644
  "dotenv@npm:^16.3.1":
    version: 16.3.1
    resolution: "dotenv@npm:16.3.1"
-@@ -3959,15 +3336,6 @@ __metadata:
+@@ -3959,15 +3344,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1159,7 +1167,7 @@ index 633a054..6ba71b9 100644
  "emoji-regex@npm:^8.0.0":
    version: 8.0.0
    resolution: "emoji-regex@npm:8.0.0"
-@@ -4031,7 +3399,7 @@ __metadata:
+@@ -4031,7 +3407,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1168,7 +1176,7 @@ index 633a054..6ba71b9 100644
    version: 2.2.1
    resolution: "env-paths@npm:2.2.1"
    checksum: 65b5df55a8bab92229ab2b40dad3b387fad24613263d103a97f91c9fe43ceb21965cd3392b1ccb5d77088021e525c4e0481adb309625d0cb94ade1d1fb8dc17e
-@@ -4101,22 +3469,6 @@ __metadata:
+@@ -4101,22 +3477,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1191,7 +1199,7 @@ index 633a054..6ba71b9 100644
  "es-iterator-helpers@npm:^1.0.12, es-iterator-helpers@npm:^1.0.15":
    version: 1.0.15
    resolution: "es-iterator-helpers@npm:1.0.15"
-@@ -4247,13 +3599,6 @@ __metadata:
+@@ -4247,13 +3607,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1205,7 +1213,7 @@ index 633a054..6ba71b9 100644
  "escape-string-regexp@npm:^1.0.5":
    version: 1.0.5
    resolution: "escape-string-regexp@npm:1.0.5"
-@@ -4261,10 +3606,10 @@ __metadata:
+@@ -4261,10 +3614,10 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1220,7 +1228,7 @@ index 633a054..6ba71b9 100644
    languageName: node
    linkType: hard
  
-@@ -4601,14 +3946,14 @@ __metadata:
+@@ -4601,14 +3954,14 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1237,7 +1245,7 @@ index 633a054..6ba71b9 100644
    version: 5.1.1
    resolution: "execa@npm:5.1.1"
    dependencies:
-@@ -4908,17 +4253,6 @@ __metadata:
+@@ -4908,17 +4261,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1255,7 +1263,7 @@ index 633a054..6ba71b9 100644
  "find-my-way@npm:^7.7.0":
    version: 7.7.0
    resolution: "find-my-way@npm:7.7.0"
-@@ -4937,26 +4271,7 @@ __metadata:
+@@ -4937,26 +4279,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1283,7 +1291,7 @@ index 633a054..6ba71b9 100644
    version: 4.1.0
    resolution: "find-up@npm:4.1.0"
    dependencies:
-@@ -4966,6 +4281,16 @@ __metadata:
+@@ -4966,6 +4289,16 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1300,7 +1308,7 @@ index 633a054..6ba71b9 100644
  "flat-cache@npm:^3.0.4":
    version: 3.1.1
    resolution: "flat-cache@npm:3.1.1"
-@@ -5003,17 +4328,6 @@ __metadata:
+@@ -5003,17 +4336,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1318,7 +1326,7 @@ index 633a054..6ba71b9 100644
  "forwarded@npm:0.2.0":
    version: 0.2.0
    resolution: "forwarded@npm:0.2.0"
-@@ -5021,13 +4335,6 @@ __metadata:
+@@ -5021,13 +4343,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1332,7 +1340,7 @@ index 633a054..6ba71b9 100644
  "fs-constants@npm:^1.0.0":
    version: 1.0.0
    resolution: "fs-constants@npm:1.0.0"
-@@ -5046,15 +4353,6 @@ __metadata:
+@@ -5046,15 +4361,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1348,7 +1356,7 @@ index 633a054..6ba71b9 100644
  "fs-minipass@npm:^2.0.0":
    version: 2.1.0
    resolution: "fs-minipass@npm:2.1.0"
-@@ -5080,7 +4378,7 @@ __metadata:
+@@ -5080,7 +4386,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1357,7 +1365,7 @@ index 633a054..6ba71b9 100644
    version: 2.3.3
    resolution: "fsevents@npm:2.3.3"
    dependencies:
-@@ -5090,7 +4388,7 @@ __metadata:
+@@ -5090,7 +4396,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1366,7 +1374,7 @@ index 633a054..6ba71b9 100644
    version: 2.3.3
    resolution: "fsevents@patch:fsevents@npm%3A2.3.3#~builtin<compat/fsevents>::version=2.3.3&hash=df0bf1"
    dependencies:
-@@ -5168,13 +4466,6 @@ __metadata:
+@@ -5168,13 +4474,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1380,7 +1388,7 @@ index 633a054..6ba71b9 100644
  "get-stream@npm:^6.0.0, get-stream@npm:^6.0.1":
    version: 6.0.1
    resolution: "get-stream@npm:6.0.1"
-@@ -5290,28 +4581,6 @@ __metadata:
+@@ -5290,28 +4589,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1409,7 +1417,7 @@ index 633a054..6ba71b9 100644
  "globals@npm:^13.19.0":
    version: 13.23.0
    resolution: "globals@npm:13.23.0"
-@@ -5330,7 +4599,7 @@ __metadata:
+@@ -5330,7 +4607,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1418,7 +1426,7 @@ index 633a054..6ba71b9 100644
    version: 11.1.0
    resolution: "globby@npm:11.1.0"
    dependencies:
-@@ -5434,23 +4703,6 @@ __metadata:
+@@ -5434,23 +4711,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1442,7 +1450,7 @@ index 633a054..6ba71b9 100644
  "hasown@npm:^2.0.0":
    version: 2.0.0
    resolution: "hasown@npm:2.0.0"
-@@ -5550,7 +4802,7 @@ __metadata:
+@@ -5550,7 +4810,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1451,7 +1459,7 @@ index 633a054..6ba71b9 100644
    version: 7.0.0
    resolution: "http-proxy-agent@npm:7.0.0"
    dependencies:
-@@ -5560,17 +4812,6 @@ __metadata:
+@@ -5560,17 +4820,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1469,7 +1477,7 @@ index 633a054..6ba71b9 100644
  "http-response-object@npm:^3.0.1":
    version: 3.0.2
    resolution: "http-response-object@npm:3.0.2"
-@@ -5580,16 +4821,6 @@ __metadata:
+@@ -5580,16 +4829,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1486,7 +1494,7 @@ index 633a054..6ba71b9 100644
  "https-proxy-agent@npm:^5.0.0":
    version: 5.0.1
    resolution: "https-proxy-agent@npm:5.0.1"
-@@ -5600,6 +4831,16 @@ __metadata:
+@@ -5600,6 +4839,16 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1503,7 +1511,7 @@ index 633a054..6ba71b9 100644
  "human-signals@npm:^2.1.0":
    version: 2.1.0
    resolution: "human-signals@npm:2.1.0"
-@@ -5614,7 +4855,7 @@ __metadata:
+@@ -5614,7 +4863,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1512,7 +1520,7 @@ index 633a054..6ba71b9 100644
    version: 0.6.3
    resolution: "iconv-lite@npm:0.6.3"
    dependencies:
-@@ -5630,15 +4871,6 @@ __metadata:
+@@ -5630,15 +4879,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1528,7 +1536,7 @@ index 633a054..6ba71b9 100644
  "ignore@npm:^5.2.0":
    version: 5.2.4
    resolution: "ignore@npm:5.2.4"
-@@ -5670,7 +4902,7 @@ __metadata:
+@@ -5670,7 +4910,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1537,7 +1545,7 @@ index 633a054..6ba71b9 100644
    version: 4.0.0
    resolution: "indent-string@npm:4.0.0"
    checksum: 824cfb9929d031dabf059bebfe08cf3137365e112019086ed3dcff6a0a7b698cb80cf67ccccde0e25b9e2d7527aa6cc1fed1ac490c752162496caba3e6699612
-@@ -5694,13 +4926,6 @@ __metadata:
+@@ -5694,13 +4934,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1551,7 +1559,7 @@ index 633a054..6ba71b9 100644
  "ini@npm:~1.3.0":
    version: 1.3.8
    resolution: "ini@npm:1.3.8"
-@@ -5867,7 +5092,7 @@ __metadata:
+@@ -5867,7 +5100,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1560,7 +1568,7 @@ index 633a054..6ba71b9 100644
    version: 2.2.1
    resolution: "is-docker@npm:2.2.1"
    bin:
-@@ -5937,13 +5162,6 @@ __metadata:
+@@ -5937,13 +5170,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1574,7 +1582,7 @@ index 633a054..6ba71b9 100644
  "is-lambda@npm:^1.0.1":
    version: 1.0.1
    resolution: "is-lambda@npm:1.0.1"
-@@ -5981,14 +5199,7 @@ __metadata:
+@@ -5981,14 +5207,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1590,7 +1598,7 @@ index 633a054..6ba71b9 100644
    version: 3.0.3
    resolution: "is-path-inside@npm:3.0.3"
    checksum: abd50f06186a052b349c15e55b182326f1936c89a78bf6c8f2b707412517c097ce04bc49a0ca221787bc44e1049f51f09a2ffb63d22899051988d3a618ba13e9
-@@ -6069,13 +5280,6 @@ __metadata:
+@@ -6069,13 +5288,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1604,7 +1612,7 @@ index 633a054..6ba71b9 100644
  "is-weakmap@npm:^2.0.1":
    version: 2.0.1
    resolution: "is-weakmap@npm:2.0.1"
-@@ -6102,14 +5306,7 @@ __metadata:
+@@ -6102,14 +5314,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1620,7 +1628,7 @@ index 633a054..6ba71b9 100644
    version: 2.2.0
    resolution: "is-wsl@npm:2.2.0"
    dependencies:
-@@ -6186,13 +5383,6 @@ __metadata:
+@@ -6186,13 +5391,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1634,7 +1642,7 @@ index 633a054..6ba71b9 100644
  "js-tokens@npm:^3.0.0 || ^4.0.0, js-tokens@npm:^4.0.0":
    version: 4.0.0
    resolution: "js-tokens@npm:4.0.0"
-@@ -6211,13 +5401,6 @@ __metadata:
+@@ -6211,13 +5409,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1648,7 +1656,7 @@ index 633a054..6ba71b9 100644
  "json-buffer@npm:3.0.1":
    version: 3.0.1
    resolution: "json-buffer@npm:3.0.1"
-@@ -6300,24 +5483,6 @@ __metadata:
+@@ -6300,24 +5491,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1673,7 +1681,7 @@ index 633a054..6ba71b9 100644
  "jsx-ast-utils@npm:^2.4.1 || ^3.0.0, jsx-ast-utils@npm:^3.3.5":
    version: 3.3.5
    resolution: "jsx-ast-utils@npm:3.3.5"
-@@ -6330,55 +5495,6 @@ __metadata:
+@@ -6330,55 +5503,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1729,7 +1737,7 @@ index 633a054..6ba71b9 100644
  "katex@npm:^0.16.9":
    version: 0.16.9
    resolution: "katex@npm:0.16.9"
-@@ -6399,13 +5515,6 @@ __metadata:
+@@ -6399,13 +5523,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1743,7 +1751,7 @@ index 633a054..6ba71b9 100644
  "kleur@npm:^3.0.3":
    version: 3.0.3
    resolution: "kleur@npm:3.0.3"
-@@ -6413,6 +5522,13 @@ __metadata:
+@@ -6413,6 +5530,13 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1757,7 +1765,7 @@ index 633a054..6ba71b9 100644
  "klona@npm:^2.0.5":
    version: 2.0.6
    resolution: "klona@npm:2.0.6"
-@@ -6436,15 +5552,6 @@ __metadata:
+@@ -6436,15 +5560,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1773,7 +1781,7 @@ index 633a054..6ba71b9 100644
  "levn@npm:^0.4.1":
    version: 0.4.1
    resolution: "levn@npm:0.4.1"
-@@ -6499,16 +5606,6 @@ __metadata:
+@@ -6499,16 +5614,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1790,7 +1798,7 @@ index 633a054..6ba71b9 100644
  "locate-path@npm:^5.0.0":
    version: 5.0.0
    resolution: "locate-path@npm:5.0.0"
-@@ -6527,55 +5624,6 @@ __metadata:
+@@ -6527,55 +5632,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1846,7 +1854,7 @@ index 633a054..6ba71b9 100644
  "lodash.merge@npm:^4.6.2":
    version: 4.6.2
    resolution: "lodash.merge@npm:4.6.2"
-@@ -6583,13 +5631,6 @@ __metadata:
+@@ -6583,13 +5639,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1860,7 +1868,7 @@ index 633a054..6ba71b9 100644
  "lodash.sortby@npm:^4.7.0":
    version: 4.7.0
    resolution: "lodash.sortby@npm:4.7.0"
-@@ -6597,35 +5638,13 @@ __metadata:
+@@ -6597,35 +5646,13 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1897,7 +1905,7 @@ index 633a054..6ba71b9 100644
  "longest-streak@npm:^3.0.0":
    version: 3.1.0
    resolution: "longest-streak@npm:3.1.0"
-@@ -6669,16 +5688,7 @@ __metadata:
+@@ -6669,16 +5696,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1915,7 +1923,7 @@ index 633a054..6ba71b9 100644
    version: 3.1.0
    resolution: "make-dir@npm:3.1.0"
    dependencies:
-@@ -6717,19 +5727,6 @@ __metadata:
+@@ -6717,19 +5735,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1935,7 +1943,7 @@ index 633a054..6ba71b9 100644
  "markdown-table@npm:^3.0.0":
    version: 3.0.3
    resolution: "markdown-table@npm:3.0.3"
-@@ -6944,13 +5941,6 @@ __metadata:
+@@ -6944,13 +5949,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1949,7 +1957,7 @@ index 633a054..6ba71b9 100644
  "memorystream@npm:^0.3.1":
    version: 0.3.1
    resolution: "memorystream@npm:0.3.1"
-@@ -7554,7 +6544,7 @@ __metadata:
+@@ -7554,7 +6552,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1958,7 +1966,7 @@ index 633a054..6ba71b9 100644
    version: 2.1.35
    resolution: "mime-types@npm:2.1.35"
    dependencies:
-@@ -7584,13 +6574,6 @@ __metadata:
+@@ -7584,13 +6582,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1972,7 +1980,7 @@ index 633a054..6ba71b9 100644
  "minimatch@npm:^3.0.4, minimatch@npm:^3.0.5, minimatch@npm:^3.1.1, minimatch@npm:^3.1.2":
    version: 3.1.2
    resolution: "minimatch@npm:3.1.2"
-@@ -7600,15 +6583,6 @@ __metadata:
+@@ -7600,15 +6591,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -1988,7 +1996,7 @@ index 633a054..6ba71b9 100644
  "minimatch@npm:^9.0.1":
    version: 9.0.3
    resolution: "minimatch@npm:9.0.3"
-@@ -7758,81 +6732,6 @@ __metadata:
+@@ -7758,81 +6740,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2070,7 +2078,7 @@ index 633a054..6ba71b9 100644
  "mri@npm:^1.1.0":
    version: 1.2.0
    resolution: "mri@npm:1.2.0"
-@@ -7847,7 +6746,7 @@ __metadata:
+@@ -7847,7 +6754,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2079,7 +2087,7 @@ index 633a054..6ba71b9 100644
    version: 2.1.3
    resolution: "ms@npm:2.1.3"
    checksum: aa92de608021b242401676e35cfa5aa42dd70cbdc082b916da7fb925c542173e36bce97ea3e804923fe92c0ad991434e4a38327e15a1b5b5f945d66df615ae6d
-@@ -7861,22 +6760,6 @@ __metadata:
+@@ -7861,22 +6768,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2102,7 +2110,7 @@ index 633a054..6ba71b9 100644
  "multer@npm:^1.4.5-lts.1":
    version: 1.4.5-lts.1
    resolution: "multer@npm:1.4.5-lts.1"
-@@ -7929,13 +6812,6 @@ __metadata:
+@@ -7929,13 +6820,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2116,7 +2124,7 @@ index 633a054..6ba71b9 100644
  "natural-compare@npm:^1.4.0":
    version: 1.4.0
    resolution: "natural-compare@npm:1.4.0"
-@@ -7950,13 +6826,6 @@ __metadata:
+@@ -7950,13 +6834,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2130,7 +2138,7 @@ index 633a054..6ba71b9 100644
  "next@npm:^14.0.3":
    version: 14.0.3
    resolution: "next@npm:14.0.3"
-@@ -8028,13 +6897,6 @@ __metadata:
+@@ -8028,13 +6905,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2144,7 +2152,7 @@ index 633a054..6ba71b9 100644
  "node-addon-api@npm:^6.1.0":
    version: 6.1.0
    resolution: "node-addon-api@npm:6.1.0"
-@@ -8053,21 +6915,7 @@ __metadata:
+@@ -8053,21 +6923,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2167,7 +2175,7 @@ index 633a054..6ba71b9 100644
    version: 2.7.0
    resolution: "node-fetch@npm:2.7.0"
    dependencies:
-@@ -8123,7 +6971,7 @@ __metadata:
+@@ -8123,7 +6979,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2176,7 +2184,7 @@ index 633a054..6ba71b9 100644
    version: 2.5.0
    resolution: "normalize-package-data@npm:2.5.0"
    dependencies:
-@@ -8142,36 +6990,6 @@ __metadata:
+@@ -8142,36 +6998,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2213,7 +2221,7 @@ index 633a054..6ba71b9 100644
  "npm-run-all@npm:^4.1.5":
    version: 4.1.5
    resolution: "npm-run-all@npm:4.1.5"
-@@ -8334,7 +7152,7 @@ __metadata:
+@@ -8334,7 +7160,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2222,7 +2230,7 @@ index 633a054..6ba71b9 100644
    version: 5.1.2
    resolution: "onetime@npm:5.1.2"
    dependencies:
-@@ -8352,27 +7170,6 @@ __metadata:
+@@ -8352,27 +7178,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2250,7 +2258,7 @@ index 633a054..6ba71b9 100644
  "open@npm:^9.1.0":
    version: 9.1.0
    resolution: "open@npm:9.1.0"
-@@ -8399,23 +7196,6 @@ __metadata:
+@@ -8399,23 +7204,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2274,7 +2282,7 @@ index 633a054..6ba71b9 100644
  "otplib@npm:^12.0.1":
    version: 12.0.1
    resolution: "otplib@npm:12.0.1"
-@@ -8427,16 +7207,7 @@ __metadata:
+@@ -8427,16 +7215,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2292,7 +2300,7 @@ index 633a054..6ba71b9 100644
    version: 2.3.0
    resolution: "p-limit@npm:2.3.0"
    dependencies:
-@@ -8454,15 +7225,6 @@ __metadata:
+@@ -8454,15 +7233,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2308,7 +2316,7 @@ index 633a054..6ba71b9 100644
  "p-locate@npm:^4.1.0":
    version: 4.1.0
    resolution: "p-locate@npm:4.1.0"
-@@ -8481,7 +7243,7 @@ __metadata:
+@@ -8481,7 +7251,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2317,7 +2325,7 @@ index 633a054..6ba71b9 100644
    version: 4.0.0
    resolution: "p-map@npm:4.0.0"
    dependencies:
-@@ -8490,23 +7252,6 @@ __metadata:
+@@ -8490,23 +7260,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2341,7 +2349,7 @@ index 633a054..6ba71b9 100644
  "p-try@npm:^2.0.0":
    version: 2.2.0
    resolution: "p-try@npm:2.2.0"
-@@ -8514,13 +7259,6 @@ __metadata:
+@@ -8514,13 +7267,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2355,7 +2363,7 @@ index 633a054..6ba71b9 100644
  "parent-module@npm:^1.0.0":
    version: 1.0.1
    resolution: "parent-module@npm:1.0.1"
-@@ -8559,13 +7297,6 @@ __metadata:
+@@ -8559,13 +7305,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2369,7 +2377,7 @@ index 633a054..6ba71b9 100644
  "path-exists@npm:^4.0.0":
    version: 4.0.0
    resolution: "path-exists@npm:4.0.0"
-@@ -8634,89 +7365,6 @@ __metadata:
+@@ -8634,89 +7373,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2459,7 +2467,7 @@ index 633a054..6ba71b9 100644
  "picocolors@npm:^1.0.0":
    version: 1.0.0
    resolution: "picocolors@npm:1.0.0"
-@@ -8792,24 +7440,6 @@ __metadata:
+@@ -8792,24 +7448,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2484,7 +2492,7 @@ index 633a054..6ba71b9 100644
  "pngjs@npm:^5.0.0":
    version: 5.0.0
    resolution: "pngjs@npm:5.0.0"
-@@ -8846,36 +7476,6 @@ __metadata:
+@@ -8846,36 +7484,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2521,31 +2529,36 @@ index 633a054..6ba71b9 100644
  "prebuild-install@npm:^7.1.1":
    version: 7.1.1
    resolution: "prebuild-install@npm:7.1.1"
-@@ -8932,14 +7532,18 @@ __metadata:
+@@ -8932,14 +7540,23 @@ __metadata:
    languageName: node
    linkType: hard
  
 -"prisma@npm:^5.1.1":
 -  version: 5.6.0
 -  resolution: "prisma@npm:5.6.0"
-+"prisma@npm:6.0.1":
-+  version: 6.0.1
-+  resolution: "prisma@npm:6.0.1"
++"prisma@npm:6.3.0":
++  version: 6.3.0
++  resolution: "prisma@npm:6.3.0"
    dependencies:
 -    "@prisma/engines": 5.6.0
-+    "@prisma/engines": 6.0.1
++    "@prisma/engines": 6.3.0
 +    fsevents: 2.3.3
++  peerDependencies:
++    typescript: ">=5.1.0"
 +  dependenciesMeta:
 +    fsevents:
++      optional: true
++  peerDependenciesMeta:
++    typescript:
 +      optional: true
    bin:
      prisma: build/index.js
 -  checksum: 77b80b89a771c6c218172cfc5b692e65755ba76ec5b6487ea3ac5b5fa05aea47c48a11cb9449517c4bc4770c3737d02fe3db576bd54c6e32fcf39f08607b546e
-+  checksum: 8c3527e53ee81820d1919bc00dcd5344fe5b01cb8a1d6227a3565f5e82a53de9c1a5cec4db617cf3a01adc0f70fb07ce83857023aac9b023abd7200c8f0fb3c5
++  checksum: c34150214b801f8a2783aee596687f9ab26b01b2fbcb441c8e745d090c9fbd98374ee507608032002c17cfaad415d3b0247af16a0953ef9731de6e8f6b9ddd92
    languageName: node
    linkType: hard
  
-@@ -8978,7 +7582,7 @@ __metadata:
+@@ -8978,7 +7595,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2554,7 +2567,7 @@ index 633a054..6ba71b9 100644
    version: 2.0.3
    resolution: "progress@npm:2.0.3"
    checksum: f67403fe7b34912148d9252cb7481266a354bd99ce82c835f79070643bb3c6583d10dbcfda4d41e04bbc1d8437e9af0fb1e1f2135727878f5308682a579429b7
-@@ -9043,7 +7647,7 @@ __metadata:
+@@ -9043,7 +7660,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2563,7 +2576,7 @@ index 633a054..6ba71b9 100644
    version: 2.3.1
    resolution: "punycode@npm:2.3.1"
    checksum: bb0a0ceedca4c3c57a9b981b90601579058903c62be23c5e8e843d2c2d4148a3ecf029d5133486fb0e1822b098ba8bba09e89d6b21742d02fa26bda6441a6fb2
-@@ -9308,17 +7912,6 @@ __metadata:
+@@ -9308,17 +7925,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2581,7 +2594,7 @@ index 633a054..6ba71b9 100644
  "read-pkg@npm:^3.0.0":
    version: 3.0.0
    resolution: "read-pkg@npm:3.0.0"
-@@ -9330,18 +7923,6 @@ __metadata:
+@@ -9330,18 +7936,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2600,7 +2613,7 @@ index 633a054..6ba71b9 100644
  "readable-stream@npm:3, readable-stream@npm:^3.0.2, readable-stream@npm:^3.1.1, readable-stream@npm:^3.4.0, readable-stream@npm:^3.6.0":
    version: 3.6.2
    resolution: "readable-stream@npm:3.6.2"
-@@ -9353,7 +7934,7 @@ __metadata:
+@@ -9353,7 +7947,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2609,7 +2622,7 @@ index 633a054..6ba71b9 100644
    version: 2.3.8
    resolution: "readable-stream@npm:2.3.8"
    dependencies:
-@@ -9368,7 +7949,7 @@ __metadata:
+@@ -9368,7 +7962,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2618,7 +2631,7 @@ index 633a054..6ba71b9 100644
    version: 4.4.2
    resolution: "readable-stream@npm:4.4.2"
    dependencies:
-@@ -9393,15 +7974,6 @@ __metadata:
+@@ -9393,15 +7987,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2634,7 +2647,7 @@ index 633a054..6ba71b9 100644
  "readdirp@npm:~3.6.0":
    version: 3.6.0
    resolution: "readdirp@npm:3.6.0"
-@@ -9555,13 +8127,6 @@ __metadata:
+@@ -9555,13 +8140,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2648,7 +2661,7 @@ index 633a054..6ba71b9 100644
  "require-directory@npm:^2.1.1":
    version: 2.1.1
    resolution: "require-directory@npm:2.1.1"
-@@ -9604,7 +8169,7 @@ __metadata:
+@@ -9604,7 +8182,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2657,7 +2670,7 @@ index 633a054..6ba71b9 100644
    version: 1.22.8
    resolution: "resolve@npm:1.22.8"
    dependencies:
-@@ -9630,7 +8195,7 @@ __metadata:
+@@ -9630,7 +8208,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2666,7 +2679,7 @@ index 633a054..6ba71b9 100644
    version: 1.22.8
    resolution: "resolve@patch:resolve@npm%3A1.22.8#~builtin<compat/resolve>::version=1.22.8&hash=c3c19d"
    dependencies:
-@@ -9656,16 +8221,6 @@ __metadata:
+@@ -9656,16 +8234,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2683,7 +2696,7 @@ index 633a054..6ba71b9 100644
  "ret@npm:~0.2.0":
    version: 0.2.2
    resolution: "ret@npm:0.2.2"
-@@ -9680,13 +8235,6 @@ __metadata:
+@@ -9680,13 +8248,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2697,7 +2710,7 @@ index 633a054..6ba71b9 100644
  "reusify@npm:^1.0.4":
    version: 1.0.4
    resolution: "reusify@npm:1.0.4"
-@@ -9701,7 +8249,7 @@ __metadata:
+@@ -9701,7 +8262,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2706,7 +2719,7 @@ index 633a054..6ba71b9 100644
    version: 3.0.2
    resolution: "rimraf@npm:3.0.2"
    dependencies:
-@@ -9890,7 +8438,7 @@ __metadata:
+@@ -9890,7 +8451,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2715,7 +2728,7 @@ index 633a054..6ba71b9 100644
    version: 7.5.4
    resolution: "semver@npm:7.5.4"
    dependencies:
-@@ -10005,14 +8553,7 @@ __metadata:
+@@ -10005,14 +8566,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2731,7 +2744,7 @@ index 633a054..6ba71b9 100644
    version: 3.0.7
    resolution: "signal-exit@npm:3.0.7"
    checksum: a2f098f247adc367dffc27845853e9959b9e88b01cb301658cfe4194352d8d2bb32e18467c786a7fe15f1d44b233ea35633d076d5e737870b7139949d1ab6318
-@@ -10067,28 +8608,6 @@ __metadata:
+@@ -10067,28 +8621,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2760,7 +2773,7 @@ index 633a054..6ba71b9 100644
  "smart-buffer@npm:^4.2.0":
    version: 4.2.0
    resolution: "smart-buffer@npm:4.2.0"
-@@ -10156,15 +8675,6 @@ __metadata:
+@@ -10156,15 +8688,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2776,7 +2789,7 @@ index 633a054..6ba71b9 100644
  "spdx-correct@npm:^3.0.0":
    version: 3.2.0
    resolution: "spdx-correct@npm:3.2.0"
-@@ -10206,20 +8716,13 @@ __metadata:
+@@ -10206,20 +8729,13 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2798,7 +2811,7 @@ index 633a054..6ba71b9 100644
  "ssri@npm:^10.0.0":
    version: 10.0.5
    resolution: "ssri@npm:10.0.5"
-@@ -10229,13 +8732,6 @@ __metadata:
+@@ -10229,13 +8745,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2812,7 +2825,7 @@ index 633a054..6ba71b9 100644
  "streamsearch@npm:^1.1.0":
    version: 1.1.0
    resolution: "streamsearch@npm:1.1.0"
-@@ -10260,7 +8756,7 @@ __metadata:
+@@ -10260,7 +8769,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2821,7 +2834,7 @@ index 633a054..6ba71b9 100644
    version: 4.2.3
    resolution: "string-width@npm:4.2.3"
    dependencies:
-@@ -10368,7 +8864,7 @@ __metadata:
+@@ -10368,7 +8877,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2830,7 +2843,7 @@ index 633a054..6ba71b9 100644
    version: 6.0.1
    resolution: "strip-ansi@npm:6.0.1"
    dependencies:
-@@ -10407,15 +8903,6 @@ __metadata:
+@@ -10407,15 +8916,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2846,7 +2859,7 @@ index 633a054..6ba71b9 100644
  "strip-json-comments@npm:^3.1.1":
    version: 3.1.1
    resolution: "strip-json-comments@npm:3.1.1"
-@@ -10514,7 +9001,7 @@ __metadata:
+@@ -10514,7 +9014,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2855,7 +2868,7 @@ index 633a054..6ba71b9 100644
    version: 7.2.0
    resolution: "supports-color@npm:7.2.0"
    dependencies:
-@@ -10523,16 +9010,6 @@ __metadata:
+@@ -10523,16 +9023,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2872,7 +2885,7 @@ index 633a054..6ba71b9 100644
  "supports-preserve-symlinks-flag@npm:^1.0.0":
    version: 1.0.0
    resolution: "supports-preserve-symlinks-flag@npm:1.0.0"
-@@ -10600,7 +9077,7 @@ __metadata:
+@@ -10600,7 +9090,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2881,7 +2894,7 @@ index 633a054..6ba71b9 100644
    version: 3.1.6
    resolution: "tar-stream@npm:3.1.6"
    dependencies:
-@@ -10625,63 +9102,6 @@ __metadata:
+@@ -10625,63 +9115,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2945,7 +2958,7 @@ index 633a054..6ba71b9 100644
  "text-table@npm:^0.2.0":
    version: 0.2.0
    resolution: "text-table@npm:0.2.0"
-@@ -10763,15 +9183,6 @@ __metadata:
+@@ -10763,15 +9196,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2961,7 +2974,7 @@ index 633a054..6ba71b9 100644
  "to-fast-properties@npm:^2.0.0":
    version: 2.0.0
    resolution: "to-fast-properties@npm:2.0.0"
-@@ -10804,15 +9215,6 @@ __metadata:
+@@ -10804,15 +9228,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2977,7 +2990,7 @@ index 633a054..6ba71b9 100644
  "tr46@npm:~0.0.3":
    version: 0.0.3
    resolution: "tr46@npm:0.0.3"
-@@ -10859,13 +9261,6 @@ __metadata:
+@@ -10859,13 +9274,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -2991,7 +3004,7 @@ index 633a054..6ba71b9 100644
  "tsconfig-paths@npm:^3.14.2":
    version: 3.14.2
    resolution: "tsconfig-paths@npm:3.14.2"
-@@ -10878,7 +9273,7 @@ __metadata:
+@@ -10878,7 +9286,7 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -3000,7 +3013,7 @@ index 633a054..6ba71b9 100644
    version: 2.6.2
    resolution: "tslib@npm:2.6.2"
    checksum: 329ea56123005922f39642318e3d1f0f8265d1e7fcb92c633e0809521da75eeaca28d2cf96d7248229deb40e5c19adf408259f4b9640afd20d13aecc1430f3ad
-@@ -10942,13 +9337,6 @@ __metadata:
+@@ -10942,13 +9350,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -3014,7 +3027,7 @@ index 633a054..6ba71b9 100644
  "type-fest@npm:^0.20.2":
    version: 0.20.2
    resolution: "type-fest@npm:0.20.2"
-@@ -10956,27 +9344,6 @@ __metadata:
+@@ -10956,27 +9357,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -3042,7 +3055,7 @@ index 633a054..6ba71b9 100644
  "type-is@npm:^1.6.4":
    version: 1.6.18
    resolution: "type-is@npm:1.6.18"
-@@ -11128,15 +9495,6 @@ __metadata:
+@@ -11128,15 +9508,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -3058,7 +3071,7 @@ index 633a054..6ba71b9 100644
  "unist-util-generated@npm:^2.0.0":
    version: 2.0.1
    resolution: "unist-util-generated@npm:2.0.1"
-@@ -11349,24 +9707,6 @@ __metadata:
+@@ -11349,24 +9720,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -3083,7 +3096,7 @@ index 633a054..6ba71b9 100644
  "uvu@npm:^0.5.0":
    version: 0.5.6
    resolution: "uvu@npm:0.5.6"
-@@ -11466,15 +9806,6 @@ __metadata:
+@@ -11466,15 +9819,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -3099,7 +3112,7 @@ index 633a054..6ba71b9 100644
  "web-encoding@npm:^1.1.5":
    version: 1.1.5
    resolution: "web-encoding@npm:1.1.5"
-@@ -11502,23 +9833,6 @@ __metadata:
+@@ -11502,23 +9846,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -3123,7 +3136,7 @@ index 633a054..6ba71b9 100644
  "whatwg-url@npm:^5.0.0":
    version: 5.0.0
    resolution: "whatwg-url@npm:5.0.0"
-@@ -11791,17 +10105,6 @@ __metadata:
+@@ -11791,17 +10118,6 @@ __metadata:
    languageName: node
    linkType: hard
  
@@ -3141,25 +3154,25 @@ index 633a054..6ba71b9 100644
  "zipline@workspace:.":
    version: 0.0.0-use.local
    resolution: "zipline@workspace:."
-@@ -11817,9 +10120,9 @@ __metadata:
+@@ -11817,9 +10133,9 @@ __metadata:
      "@mantine/notifications": ^6.0.21
      "@mantine/prism": ^6.0.21
      "@mantine/spotlight": ^6.0.21
 -    "@prisma/client": ^5.1.1
 -    "@prisma/internals": ^5.1.1
 -    "@prisma/migrate": ^5.1.1
-+    "@prisma/client": 6.0.1
-+    "@prisma/internals": 6.0.1
-+    "@prisma/migrate": 6.0.1
++    "@prisma/client": 6.3.0
++    "@prisma/internals": 6.3.0
++    "@prisma/migrate": 6.3.0
      "@sapphire/shapeshift": ^3.9.3
      "@tabler/icons-react": ^2.41.0
      "@tanstack/react-query": ^4.28.0
-@@ -11859,7 +10162,7 @@ __metadata:
+@@ -11859,7 +10175,7 @@ __metadata:
      npm-run-all: ^4.1.5
      otplib: ^12.0.1
      prettier: ^3.1.0
 -    prisma: ^5.1.1
-+    prisma: 6.0.1
++    prisma: 6.3.0
      prismjs: ^1.29.0
      qrcode: ^1.5.3
      react: ^18.2.0
