From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgadmin4: 9.19 -> 9.20
Date: Sat, 12 Dec 2026 13:35:01 +0000
Message-ID: <601350.patch.c1f8d7ac7009@nixpkgs.nixlore.dev>
In-Reply-To: <601350@nixpkgs.nixlore.dev>
References: <601350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601350/commits/c1f8d7ac7009526f7cc7235c8d61c536c2bac550
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://www.pgadmin.org/docs/pgadmin4/development/release_notes_9_20.html
Diff: https://github.com/pgadmin-org/pgadmin4/compare/REL-9_19...REL-9_20

fixes: CVE-2026-145782
fixes: CVE-2026-145783
fixes: CVE-2026-145784
fixes: CVE-2026-145785
fixes: CVE-2026-145786
fixes: CVE-2026-145787
fixes: CVE-2026-145788
fixes; CVE-2026-145789
fixes: CVE-2026-145792
fixes: CVE-2026-145793
fixes: CVE-2026-145794
fixes: CVE-2026-145795

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/pg/pgadmin4/missing-hashes.json | 50 ++++++++++----------
 pkgs/by-name/pg/pgadmin4/package.nix         | 17 ++-----
 2 files changed, 28 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/pg/pgadmin4/missing-hashes.json b/pkgs/by-name/pg/pgadmin4/missing-hashes.json
index 20a1600e3430..6802051b6574 100644
--- a/pkgs/by-name/pg/pgadmin4/missing-hashes.json
+++ b/pkgs/by-name/pg/pgadmin4/missing-hashes.json
@@ -1,29 +1,29 @@
 {
-  "@img/sharp-darwin-arm64@npm:0.35.5": "1c630af735a96c4169d151f732a4388a3c3ec39a995923281860c0e686a97c27d823a36857438abe502871bd93dd6388acae51e1a97be84a2d0b15d62ceb7d3e",
-  "@img/sharp-darwin-x64@npm:0.35.5": "21e707df0259a82bd041a9fc3f9670af61d9519624822eb3610ad831b1b73993c6f33119b83ce410753f8057266129929f0c61b80d1cb0ab4536b243bf542f84",
-  "@img/sharp-freebsd-wasm32@npm:0.35.5": "94f1b15f0eedea6be5321a622065928218a44357a13fb9fbe476d218cf47f1c38c54ffaf0aca56fd7aa78e78fc8f76a2ceb9039287a3ec4e5378c016bae9c595",
-  "@img/sharp-libvips-darwin-arm64@npm:1.3.4": "b3064cae2136907da8822536163862d270505891cc7387eafd0daabdb9215139a9b85efe367b43dbcd698ca2ed67337fdb3a49a251fa32d167e1b4e97486e12b",
-  "@img/sharp-libvips-darwin-x64@npm:1.3.4": "05bc332aa2005702a16239c2f0582fce594ee2e5dfd0447e26d50acac42649c94cd47abe1af72ec5a43384ec8e60c7979894efcc2b04a6cc6d88eb6d3d670fce",
-  "@img/sharp-libvips-linux-arm64@npm:1.3.4": "fadd97daee40bd0a02579c12d168271ec796d22fdf4bfc24ec0de6ee68f715bad43ef6dd910795185bc4a6b9a49d6b50f6b5c964cac692b7497635492d427099",
-  "@img/sharp-libvips-linux-arm@npm:1.3.4": "987e758b080c9552092f46a74d57e552ca263c610af939ab041337acccd13599b1fc4a6c6354db8eab2950bd1a55d8e59f914b5a09cb5a5122705de31cef7946",
-  "@img/sharp-libvips-linux-ppc64@npm:1.3.4": "7ebd627286f67c4d9ae376295767deb57d8e4fdeff0793dbc61799e984cbbd849d2ff81cdc878b63e87ca5464412fb9f1bb70a47162fac4cac527b763134673a",
-  "@img/sharp-libvips-linux-riscv64@npm:1.3.4": "dde0d5cde0c106a963deb077a1fe08830ff788e95a8c2e62822d8f9be1b7ba38d085883e854a7225d7967126abc10d072f09bd44ad42e10335a10c48e98828c6",
-  "@img/sharp-libvips-linux-s390x@npm:1.3.4": "593d21bd3207e28e3ba858de45f1eede86fcdca5bcfc25d9fab1ac3e90e59691bba2f3eda8209d3a1d1797a242df926b55f817b51eb6f3ba80c50e02f8acaa2a",
-  "@img/sharp-libvips-linux-x64@npm:1.3.4": "4d3b56abe6cdc0862c14b159d985e1d567b443d236a170f0b4429d7bc3a8dc6b0c3a32abb73c57d0b8268fe8430c0b0c3a64cf4697f680c014ebf92294a646dd",
-  "@img/sharp-libvips-linuxmusl-arm64@npm:1.3.4": "10014be43c5048df210bf03611fc5bcbe76963afaaacec4d0682912c668d73ae8497a1b3610d5d92cf0c1eb8a3e202fe6f37c640073964cac84960ca2272724b",
-  "@img/sharp-libvips-linuxmusl-x64@npm:1.3.4": "69b96c00c6bc7a944e3fb553e76af352baea4c49df036c6d34be10cbf06eb528450746ad35e96fb68d39dddad9d107b10f73f6546e3fc60e5cfcad5e13ddf9ae",
-  "@img/sharp-linux-arm64@npm:0.35.5": "8f1a8542cc8b7fc7d940da47d3080a9d19a826b1bdf41286e9dd4a4f8f7074c59056a3852fa942e961752aa156fe68667cc428b5e72e609b539de95216fbd904",
-  "@img/sharp-linux-arm@npm:0.35.5": "2541dd2d35a32e298fd11b685a0843108d2978d757faed507fb24e30f9a3bc49c43ebd644a50c7b5318c84e5b4c678af90aaab275e4de06f1a66e1ea49bc9ed2",
-  "@img/sharp-linux-ppc64@npm:0.35.5": "2a74c01e7058e2326da005962e1c2876fb01e546c5ec510c712fd5a87527469f60bf96511843c2fe873a0b5662c50b64b2a1df7ce6272101abd2c56f0a4ca096",
-  "@img/sharp-linux-riscv64@npm:0.35.5": "8fa4bfd0e2c339147bdc7a49df64be9d178eae75d4d26afaeb999105e965fc3768ea7bdcf5480f5e4f70e52429e4e5462dddc45b65f5708c6164902036726290",
-  "@img/sharp-linux-s390x@npm:0.35.5": "e1f0823f37569445ebaa07be16ed5e3ad301b0242db3b3159cfc4ccbf5e8ecc781287eabfa74e4bffbccd5c17b3df5c77c211bd20b5003ce3478a5227a675b1e",
-  "@img/sharp-linux-x64@npm:0.35.5": "0500c12e3af6443ad0341537bf674cec97ce3870835d21b88e1b9ff39ccf86fbe5185e6e6c8d1cb3498d0e6f82440ca728b2f27ec8ca7612757cdd0825e60354",
-  "@img/sharp-linuxmusl-arm64@npm:0.35.5": "6117d79979dae721889a5bdc51693a1861aafee36d83d1b076b928ae06f615894e274d85793798860ed735ec0c24e9652d8b90dd180d43adc3d2be21154a9b96",
-  "@img/sharp-linuxmusl-x64@npm:0.35.5": "360c7c444fa6c5eb0c0d1264b9950fe9290556cd8fc6d9a9ccc743aec568d31630bfa069e0a8ae1d530da8a947b9682c10b9e2030450f4dbed041aa4c4d05db6",
-  "@img/sharp-webcontainers-wasm32@npm:0.35.5": "a236d9f5ed150b0d5b282f8388aaa6096d610c146cfb84063e8d5bc831c43332d6b0da37590b8ef787c36d4b4d30784f5cf1f9568c8950b291c87813ba123ad8",
-  "@img/sharp-win32-arm64@npm:0.35.5": "d6ff7171fe25f0516fdb8d600f49a0ebf08861dbdd2fb6803af470486d9e1c0953cb1fa168defc7e581979548057bed7bc857c86ab7a88249507a97b209f1de6",
-  "@img/sharp-win32-ia32@npm:0.35.5": "3a3b3d50cd78de873ab253b899e0b68ef0e859faf922e40b8a169e81750d7be56a5b1430cdfccbee8b4b94bcf376b6f71b0777431e58ff569b697b85a6c41ea3",
-  "@img/sharp-win32-x64@npm:0.35.5": "bf5a05d79b7e04d0c742f6ce322f9e147919097d49f881d3a450358bc5c3d03ada859293c6756583dca5d7d81e9b73944df6ef0cd9c403a18aee0f4c466cf08c",
+  "@img/sharp-darwin-arm64@npm:0.35.6": "2ddafa111438b66d196af2cd48fddf1d46d56f1ab2fc48c97d38c3b33a3e3cc014950d8cfa9848f13c6ed552ebadbfff10b1d097797e0bd8dc065eebbe0bef87",
+  "@img/sharp-darwin-x64@npm:0.35.6": "46c24909ecf015621153c8ca12d7e8363d343b40f9e0108778b03e07c2d6362e7fc32f79adac2c3691a0ac57c638c2458c36f0d241eed48e6ce8390479b32b31",
+  "@img/sharp-freebsd-wasm32@npm:0.35.6": "b5248b11ee7faf0fd8015e3e85ebdabf45a6beb292c022a4c7a20dbaf83769ffeba9b0fd4736cdac52b45544c530eb49f68059d7714a673dd18d0c81b31c2157",
+  "@img/sharp-libvips-darwin-arm64@npm:1.3.5": "f461d27cd35fea4901102ac8a99bd520fa544c4fbbf1b7cffbab1cc4404389b6a1b762190559e8269c251d86bf92bd79deb95b6f93520ab8e3dd7ed98c19dc58",
+  "@img/sharp-libvips-darwin-x64@npm:1.3.5": "36f929fd0b52217ee825fb16f7d9481ac715f7879e8b3523cf6285d04d3b949446bd8fbd390737d68c9d491faede53484400ee202ec08a742f9eda9039f2a93b",
+  "@img/sharp-libvips-linux-arm64@npm:1.3.5": "cc63469a8791e08a336cdaec668345812928061adfba4c9fbf80e8ea31f382a10e02d27fab1909367eb6b05cddca4baee3f1e132f861d55891e11a5d8489b696",
+  "@img/sharp-libvips-linux-arm@npm:1.3.5": "94e627970c5627c5770434edfdc76f2cfcba17e0a0aee45822ca90676bf4a9408e58a607b5e830ef1dbe668e3cb1196ad1e38ecaf0c66360a246d097377fb923",
+  "@img/sharp-libvips-linux-ppc64@npm:1.3.5": "15862c9c697a1b47fba19e0e3e4465e6e354c17cdd849a14828014d65c3c2ebf09b0b73e7b870c5d316da5c6b25f797a98cd1e325f4cd617cad2a9eecdc7c16f",
+  "@img/sharp-libvips-linux-riscv64@npm:1.3.5": "d55888b1e70e2baf1f06c0ac93d91ef09ee44c99af74a6ad41a643baa17be2b29394d91560005338a078b7e5ed5986aa1d3f37050cdc149307fc00f01996b9b2",
+  "@img/sharp-libvips-linux-s390x@npm:1.3.5": "f64ff1168239f47ffe2b762daf973579485d83f1cb292f2b09156fac04da18cb57fc1aa5c4c128af7fd6fe4b8a1175caee71d6d4c8c92527f71fe19ba4b957ed",
+  "@img/sharp-libvips-linux-x64@npm:1.3.5": "3f0105f67b489e5778a11ac3b8607ec4d307d832be46b6e9d53b09ed6a6cec3399413d23748dbe8dfc3d4dd20c2181c89f028fa081b64939e95edc13aa1b1030",
+  "@img/sharp-libvips-linuxmusl-arm64@npm:1.3.5": "c050a223650ae36181a39dcc439e50a7b42ea617f19e99efaa38cc46e2cd80549ffbb067293a9fe409bce08ffc94f703df8131f0fae3968dbbf97ab45b5f96c2",
+  "@img/sharp-libvips-linuxmusl-x64@npm:1.3.5": "cc8a421d0cae5f71a8db8518904d74d6fd976fdc7e2dea7892f145dcf533e082069ebd3779c282247a88dd5ea3b7634732ab5d61ce2ab7dca6e5baf19908fda3",
+  "@img/sharp-linux-arm64@npm:0.35.6": "48f898a219983bffc48fc0f2d3151fc4d23002ab1575b1d2a359fc887768b9682425d655daef793c9b0073600ad6a880b46bbafda0b8fe902dfab529186607f3",
+  "@img/sharp-linux-arm@npm:0.35.6": "0ff9b0ca456aaac0d2738297eec8562db259fecd69c7a28bd01f497c27053b117a5b0293520ce245aeb1d8890e8a1af469198039bf3c2392f54cb077811018db",
+  "@img/sharp-linux-ppc64@npm:0.35.6": "f54c99323a92a4e0a07dd24b8224450b34cf74d69771fec32e59d3049dad4f7260171a8957d6cffcc2cce530f1dc9c88a1771210390118492928c5fc8cc1b842",
+  "@img/sharp-linux-riscv64@npm:0.35.6": "0057a7f33d9d235ad0817a33e58fe3ee6e42a70d9967ae6359f7a65725e27867d28e18b3e28f3aafe0c06deee18fd0877fa09e4405f037e5e1aae16e08160c6c",
+  "@img/sharp-linux-s390x@npm:0.35.6": "82a037d89616251446160bc3eadaf343c791f888fa8db72e445c3bb4755cec15d10b566cb1f69b906ba52bd553071764178b364b9b864e06de3b8d50804da806",
+  "@img/sharp-linux-x64@npm:0.35.6": "f863853c9b825b77e8920f340546e3c7672c38612778f54da69f2b3c8cf7aa5cfd702f38a2b0904b2525218fc7091c2a7921fab2f870edced8db63baa9428299",
+  "@img/sharp-linuxmusl-arm64@npm:0.35.6": "d0d58d25fc7a1b64e2a83ecdcc321e7cb751db4c1b200d68b3f4d88c771c0dddef2ba93514eba6af91508e54c2272aea874a857974ed9f1626071175b84f2299",
+  "@img/sharp-linuxmusl-x64@npm:0.35.6": "0ac15a914c749e4afb1b25f793059b25c9032ff9bac614932245743c7a67f0f15d6cd797cd8567242bac28c8c97867a671009f61e7554518faee4c507c984e09",
+  "@img/sharp-webcontainers-wasm32@npm:0.35.6": "b3df09b7a89b88f3c843324c73e46744b1542221bf900deede809afa2806a46c9443a109620a858b7199235d7891203b8735032b6a69e767332ecce2c3724a5f",
+  "@img/sharp-win32-arm64@npm:0.35.6": "6643108ba002e354e207b6bd66b1a48706959229c9f4f1a78eb0d094d6a19ad173597134e70f785748f53eb80235b00ddb72becad78702bb22066e5048030e0f",
+  "@img/sharp-win32-ia32@npm:0.35.6": "135d56c967d6285afc6098bacc8c60f3288db352cc1c8f157b51e3356f5e5d4307d654843a67f70dd0af379daa80349921f3960d8719bad7ea9c24f6b6319551",
+  "@img/sharp-win32-x64@npm:0.35.6": "9ffe6107355273f14c30cb96eea00d023d03f476778d5cdd560a457e845419a5d2b1e80229144e8b6a2e89fa6f3ca498bf267651a5fb7d1533633a3ee0f9706c",
   "@parcel/watcher-android-arm64@npm:2.6.0": "0f640015f902d28cb333c52a7c0c0dde0fd77aeaa989ca1ddd3038f408f80ea9c2a21cf180ec044ae8599e6ec6c772f853b53d8ec952992f1ba281e7db05a5b6",
   "@parcel/watcher-darwin-arm64@npm:2.6.0": "8c18d0692f64c209d61a70f054cb8dd9502519ef698730b9aaf8dc975aacc5bbc6c47f84b6ba0da1fd140aa5446673b2cfcaf79a2395951cd7889d900a37fe56",
   "@parcel/watcher-darwin-x64@npm:2.6.0": "0de8694d4f2c4c99176bbc18f667ebf3971b628306ee62b68b11df00b9aacdf1ecc54ea8ed6b54278d6dc291f1585a416c6732e8f6e696d6a6590c266a5c3c16",
diff --git a/pkgs/by-name/pg/pgadmin4/package.nix b/pkgs/by-name/pg/pgadmin4/package.nix
index e35249d42385..e3c959eb4e0d 100644
--- a/pkgs/by-name/pg/pgadmin4/package.nix
+++ b/pkgs/by-name/pg/pgadmin4/package.nix
@@ -2,7 +2,6 @@
   lib,
   python3,
   fetchFromGitHub,
-  fetchpatch,
   zlib,
   nixosTests,
   postgresqlTestHook,
@@ -15,14 +14,14 @@
 
 let
   pname = "pgadmin";
-  version = "9.19";
-  yarnHash = "sha256-Ij7NwZQIV8+cLveBnzuAx9K5TR3LBqwg3anVElydRGE=";
+  version = "9.20";
+  yarnHash = "sha256-OPeenZdaWsBt3XYCZgubvTztiUN7YJE989Eu1iI2pMk=";
 
   src = fetchFromGitHub {
     owner = "pgadmin-org";
     repo = "pgadmin4";
     rev = "REL-${lib.versions.major version}_${lib.versions.minor version}";
-    hash = "sha256-yxKAqljXA7c8xlY3up8pV0m6SMdAXQl0ixZIGibFw58=";
+    hash = "sha256-eCSrlyZRduI4EDbSEJMM+3MOXx3q0f6VBEqZu6x5HUE=";
   };
 
   # keep the scope, as it is used throughout the derivation and tests
@@ -63,16 +62,6 @@ pythonPackages.buildPythonApplication rec {
     ./expose-setup.py.patch
     # check for permission of /etc/pgadmin/config_system and don't fail
     ./check-system-config-dir.patch
-    # ignore internal column options such as PostgreSQL 18.7's pg_attver in generated SQL
-    # https://github.com/pgadmin-org/pgadmin4/pull/10780
-    (fetchpatch {
-      url = "https://github.com/pgadmin-org/pgadmin4/commit/88c3ac2db15ff8c53fa9b4f8b2d69c8f2b12e611.patch";
-      # 9.18 doesn't select attoptions for index columns
-      excludes = [
-        "web/pgadmin/browser/server_groups/servers/databases/schemas/tables/templates/indexes/sql/default/column_details.sql"
-      ];
-      hash = "sha256-if6GNnACJKiH9PTAPK6f+++96enXgcnujRb0ypH60Uw=";
-    })
   ];
 
   postPatch = ''
