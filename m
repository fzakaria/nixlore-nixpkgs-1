From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] thunderbird-latest-bin: 137.0.2 -> 138.0
Date: Thu, 01 May 2025 04:21:15 +0000
Message-ID: <403212.patch.a7547236c92b@nixpkgs.nixlore.dev>
In-Reply-To: <403212@nixpkgs.nixlore.dev>
References: <403212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403212/commits/a7547236c92bc1e7fac0eb12e1b6e0dff89747e6
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../thunderbird-bin/release_sources.nix       | 926 +++++++++++++-----
 1 file changed, 661 insertions(+), 265 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
index 12bf7f3fdd0a..a0c9842af7d6 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
@@ -1,797 +1,1193 @@
 {
-  version = "137.0.2";
+  version = "138.0";
   sources = [
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/af/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/af/thunderbird-138.0.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "ae5d7a38a1bb7d7c40ddfa1d0c9805705cf56240f1184618fe93b65894c10600";
+      sha256 = "64fdf4680b09260c585714cb7d984ce71352a3661e58bb82d38c382a8d0736f0";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/ar/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/ar/thunderbird-138.0.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "e0d3b8c4dec89d23840af72298da9ad6b4d491e506fc2286935a02aeb6986c62";
+      sha256 = "147e0b42bd95f3077ae92dc81cbe0915c38cc1de2ac9f47255df2cd4d55324a5";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/ast/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/ast/thunderbird-138.0.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "cacb9092f8f7137e17389f2f60803cdda39b4bba2b8a8a369385458381b0a488";
+      sha256 = "f3e172f1490ff3f64b5252ace30fea7a507fa3e89315f8b6fe1764ffb40f4819";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/be/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/be/thunderbird-138.0.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "01e22df0769f9539e117f2a54d47a21e103f8e6caf55a5b3f221994ef1045c32";
+      sha256 = "534247e30e1eae2a66e58f11b411ca2aa19822caf914d17b5142c40f233992f5";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/bg/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/bg/thunderbird-138.0.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "9fac89c39c2dc4951abf43a09745f6f5d36eee188c9922d3ef9b66c9847f4626";
+      sha256 = "65baba48357e2e227f441595e97188c85dc9ebf827248c57757f1d31c0ffafa9";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/br/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/br/thunderbird-138.0.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "28626768b1ef4fd9028d46e2b1b7d1c2b039a2f32814b82892da7d5e46a5b0c4";
+      sha256 = "e5d974d0d9aa282e9dd44c76a7e75d5771df51a2968b2e7c32b85035838358d9";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/ca/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/ca/thunderbird-138.0.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "0c750eca6961a4fa50d5a4a9e1de1f1be679196f21781289f2d17c012ac35401";
+      sha256 = "cfbbaf729db657c9a4a97392b89a6d1a5f8572c462c5290d650df7a5c09b430e";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/cak/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/cak/thunderbird-138.0.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "e2a501cecc4e172d153cb925e2ef2b4d0ef6f30dd54103076ff3ee44dc35fdd2";
+      sha256 = "c577b3aa1755ed4e800b18b404b47efcc796130d1fcec9c4f2b869b571a21de2";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/cs/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/cs/thunderbird-138.0.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "0449dcdf3bd206b682a99d79bb8eb95b92f46e1b8977c1da659838f5c433b83f";
+      sha256 = "ce291b64225d038ee205f4479600976a05cd885ac054e6e491ef8243c65b60a3";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/cy/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/cy/thunderbird-138.0.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "5180a1bf23a5fab9af458f366a188868792ebbbda024526be551f6a3da545628";
+      sha256 = "dbfde8e005481a7a85290a4ef488bd857b8fbdbf283397d5ded5e14ff96717d0";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/da/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/da/thunderbird-138.0.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "bacb26b2d47ae51978f177e5e2735c25f0692196fbec0195df0aed0be14c7f90";
+      sha256 = "e3f85cb3d23a3a0967e350b2af7e237e2910d109dc5d60338036439c4cb5b7dc";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/de/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/de/thunderbird-138.0.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "702d8eac33a01b2de5cecccea98b518ae6e3d7c53fd3aa409cbe6a40200d0042";
+      sha256 = "84b267c315db1387743c7a98881301d5b52d86565364b6434dedc332c24dbccb";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/dsb/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/dsb/thunderbird-138.0.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "6f044b1734f5e222c3ab1a605cbe7edabf79f3fa3492d4b0d9191c5399dac704";
+      sha256 = "106e5f40574bda04fea801e5c020feeadcf19d5ac8c84fbb7c01a1a0c10297de";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/el/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/el/thunderbird-138.0.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "0f30952f82ba4f29a1848e7f65f99c56588558e6cd76a8e991d0ffc092ad3065";
+      sha256 = "c9b05df41578db2be3ac14e51b1ffe8f25f6508920697198f869a2309bc76380";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/en-CA/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/en-CA/thunderbird-138.0.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "4a51f57126732583213bca7b143759e3cfda49d1bdae00dbc83a92084fbd7ba6";
+      sha256 = "0f26330e24379f9666cd1a5ca7e7be291df5671ade35d8b8d2a18383f77626aa";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/en-GB/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/en-GB/thunderbird-138.0.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "b17e9015ca14d60dfe89295dca40d454646b63715773e99362d494c6b6a070d5";
+      sha256 = "72c61292114fa7dd145e15d31c8e17b655bcd807a3eec75e5d070aae05a468f2";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/en-US/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/en-US/thunderbird-138.0.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "0ec67084fc238ec3c9c359e705f7e730a7adfe2376b20ad9020b94f8e109a035";
+      sha256 = "12943e11b8138d63a1fa3bae87b2672d0f49293ef9a636dc2882120dab0b363b";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/es-AR/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/es-AR/thunderbird-138.0.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "f61de8011dd94e1ec621e2b281c6e5a4b4f36f8b3c9a034ec90220c6c4f6b598";
+      sha256 = "c702825a985a59361a90d7de727fd40def2c7fcc516bfbd8fc35355b6cab1b22";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/es-ES/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/es-ES/thunderbird-138.0.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "9558d3b3cb3da1fec0f267fe0582777884204ac16605bc49717134a16545a147";
+      sha256 = "c2fc30b5b6ad606ed053c7157d67320205c5bea969dc18b0eb35022bb8caf4fc";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/es-MX/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/es-MX/thunderbird-138.0.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "098164af16704687a0e38722e8fac1652b9d7e0f535ed2a7783aae16c3170876";
+      sha256 = "f373a89c663b1f9e2d06785be2e9b4d0959e25c0ae94241b63411a08b9a152cb";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/et/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/et/thunderbird-138.0.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "6d0976ebf8f66b79d4f21da174217d1610df670761874749461d07ddc4a8747a";
+      sha256 = "7d9ddae2a13ada417c020503babb60746ae086130749b9e6557f63b5dcb27030";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/eu/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/eu/thunderbird-138.0.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "fe2a5302d8ec78d2a26387e866cc5ca79881d7765b1ca8bfe8a5652163460a2c";
+      sha256 = "a32fa57bcedf635ef313b485bb1bf9fa8def31973cb596742bfedd823b976680";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/fi/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/fi/thunderbird-138.0.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "7908fa449c2cb699c3b33f2f507ca140f0cd9069e79622e2cd2c7a5b670b136a";
+      sha256 = "8ff78e521bbc2b5a78fd5feb04b5bcde125aaad28c0fe501dd0ea951ffd19fb4";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/fr/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/fr/thunderbird-138.0.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "7502cd60b63f762edff89bec49772463ceafa9193fdd29e3194e14efeba3c600";
+      sha256 = "25d06dc1549941d6c20c809cae6787ad9cbf710e1911d770153573d0a225407f";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/fy-NL/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/fy-NL/thunderbird-138.0.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "6c2bf9f223b89ac986d00b6d5ba547e0de45e90a201426d759371e1d50210a00";
+      sha256 = "0e3e0b1430de1b7aa04f026469ab6a63eb04c5908b3ffb8b1e81525197a8dda2";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/ga-IE/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/ga-IE/thunderbird-138.0.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "a4f1c4867865cd488044a14a1bd6b45124ead59c0d5f1f8597da26fb3191cc40";
+      sha256 = "1d138f305d3a1c844cabdc8622347f8155fbf479440f42cc4d846ee120f0ff72";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/gd/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/gd/thunderbird-138.0.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "edc9f6ced184e1fe3a3c61b199844d327345be36f5497d7f43fa1b423de494b3";
+      sha256 = "5682890b95452f5f7a77542e2c7960af05891489a397eab8455069a776652097";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/gl/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/gl/thunderbird-138.0.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "ad871ab290cc41aaffce75e11c7c1c4148f5ffa1c6417e784146a6f6d6e7fa70";
+      sha256 = "72027c297852f34c82041b0c23fd0a94104e961db126e25221190723eba6c940";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/he/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/he/thunderbird-138.0.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "b826105ef00b6e04397657d8dd0a12410e3dae2dfdfc6562ac69306846b25e26";
+      sha256 = "9f238944fd38c6a9bf219db2b607719e57bdfbc6661c3f07bea22fa4ea75edc1";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/hr/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/hr/thunderbird-138.0.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "a1ae8628e1073d7aafeb3b2f763c1cd35794e930d71865ebd4acefe825f99792";
+      sha256 = "18f0ebdb3c7bc0b2598a36e4f0644c35e93477c7e5c3dd28e0ca07a9bd32e2ee";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/hsb/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/hsb/thunderbird-138.0.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "22a29aed60af3e22f182cae117a695b87f53ee9862211eb7baaa60c8c97ad408";
+      sha256 = "d59444d9d1fc890e89d0b3ab1943d73946f113dd1b189409e9747e257066b5e9";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/hu/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/hu/thunderbird-138.0.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "424122a45fa2f849cdecf1f0f5af4150b71c8c8f2bb2c224ad77c96b6acd77c8";
+      sha256 = "85184f70839dc59abdeead78c153e1d511dbc8abcfff7625d0e1e6640586301d";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/hy-AM/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/hy-AM/thunderbird-138.0.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "3848b8abecaa0920ba88f61053fe9281a36721c7a51a96622289d19a7c345815";
+      sha256 = "d06446fc1bcea84de70e978ecc1eab108044010f6ffe9333bab78ba042e5efcf";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/id/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/id/thunderbird-138.0.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "b6fad622eea4625914f8035e40123db1eefe3aeccf1f6d4542d0a7de236746da";
+      sha256 = "7e804f301cec8614bb4c292c74bd7ed1f953b5dfc9dbe931b0e9ae45e4fdd394";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/is/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/is/thunderbird-138.0.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "1667c03203e4494fb2527a1397e82dfcaf9ac3845584eb7b897ff5dcd75a87dc";
+      sha256 = "f2ecb6052b86cc22561e5e715af4dc7c0cb7bcb5e216c7cea9c1b4f826c74e2b";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/it/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/it/thunderbird-138.0.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "688e3a07d08b11cc0bc4eb6de6e329fdbcd31e66d12cfbdaa2d20932edde1ddc";
+      sha256 = "9e1708df2061c9a8e2604a679a08413bef4aa4917f60140d1f72279f79937be3";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/ja/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/ja/thunderbird-138.0.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "67d0c965445fd607c310552bce34eaffa109d15d03ad0e390d2452ab759e55bb";
+      sha256 = "c896ed606a4d21a144d7bc680a11990e357247ed134a592e7b6d45934c599f6e";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/ka/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/ka/thunderbird-138.0.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "0cc83d519010d5aca0a1088bbc6f9b6670848e15e633e1d1e830690615526719";
+      sha256 = "ed9ddf23a6443b1616a7b1023e510dd1b9b7c2a14c9d32e128c46320c8d64997";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/kab/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/kab/thunderbird-138.0.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "60a7ecbacdbe16f318b97b2f91e252950b4b53c6eb20dc42cedf4f1041d2a8c7";
+      sha256 = "8677110a7251074720e4601ed77fb7565d1b10aff8c0b418e2ccb52fb039d522";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/kk/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/kk/thunderbird-138.0.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "de123dbe631c770989e513f99a12efdc1695f9ec30bdc7c9845b517bb01ebfb1";
+      sha256 = "f8c70f3ca118b79563f5ef7a6897d037952644770e1ad148ee49a3140bba9203";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/ko/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/ko/thunderbird-138.0.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "0ff80afbcf5a12858f4c499f2f804e9df63dc131b6cc63a49b99c08082be20dd";
+      sha256 = "58131f12c591ba6ee4adebaeca08bb504e0b8025302be1e8fe7e63780c1516f9";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/lt/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/lt/thunderbird-138.0.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "daeb3c247d474068717c63de75476fef8bb2350ca7feb812281fdf3fefd13cdf";
+      sha256 = "3786e3dd8cdcbee49801ec92001b77c87a70295bab7c11cdb940efdf7fff4f64";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/lv/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/lv/thunderbird-138.0.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "4dd2fa518588b7904ea00b9a6d5e77f347dd3f8ad2429d367c702c2ee0953523";
+      sha256 = "375ca952b7ba6e57f3bb83ad479d9fd9b193a85d990c8eec6ddae0c9fa7145f1";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/ms/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/ms/thunderbird-138.0.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "eed23aff6bd123bbb4dd0c960831382317b94082b910d9283b526dd1282feb5f";
+      sha256 = "aba6fe4532c0cf6c731fa9674906644ceaa8f30705050df7c59fcc4c8fa9854b";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/nb-NO/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/nb-NO/thunderbird-138.0.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "5f87f61bfe721ee703df67a46af77ac4db5b580357bd86574b35187fef9d3278";
+      sha256 = "58b793833a52ceb8a85fb191c762f71743e6f707741a5b9f1fc2e343d9f0fdf7";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/nl/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/nl/thunderbird-138.0.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "7f4843d4659394f64e10629d09c3773b34ee2267a5b6e5cc26a6ae34f0670edc";
+      sha256 = "bc9e6c53f71c72c6ed05e11269d790a244ecf2d3733598621934aa6b37e8f6c5";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/nn-NO/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/nn-NO/thunderbird-138.0.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "6a599c1e9d3985754f858895cdb79c87ab5fcba72d8da9d0f75e908771e41230";
+      sha256 = "2fdbc111d9c2fc25d4a2ba002d9ea1335d6dc797d66b4a55d9fe0dfbc69e18e9";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/pa-IN/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/pa-IN/thunderbird-138.0.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "26e79ba7cd9d7e26e8d678fb30da01ed064788bd3d10c29566a558e3e34ab732";
+      sha256 = "0d39c0853c09e4cf49664e2b9fdad048a9d16fbba8f78d113826d7fb478b49c1";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/pl/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/pl/thunderbird-138.0.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "44e75be88335d1149199e2c461d583f3284dd7b62cbd35776a28e0c51b82df19";
+      sha256 = "5b55e9f00652b254bd7ae42b449ac029abf957857f0f70e1ace50ca92022d369";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/pt-BR/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/pt-BR/thunderbird-138.0.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "7e0e82870fe8a7d3fd83fd1f88da6a98dafb3401a1ef366432a27ddc8846a6ce";
+      sha256 = "7e45932dc35543e7a4184a2324149b796bde5aeb9d2538b09cb0f78b9b03243f";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/pt-PT/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/pt-PT/thunderbird-138.0.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "4b7bfe2966c997371c7b1839137989b1a9688f3c4de16051071920435738ad41";
+      sha256 = "927faee43fdc595faa2c21db8f99e917e58db0adb3d27f90baab2626aaff6ea6";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/rm/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/rm/thunderbird-138.0.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "9876da9d04088eba3cafccf37ea571767f799423122a34d25064f56ecce08e2c";
+      sha256 = "5c3afadcb972ed396f3b681a44d0e12e1fbc19c8156a66ee363db7d3ea7133db";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/ro/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/ro/thunderbird-138.0.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "a2fffe1150f5909086d148bc2d08c5fa4e5a5559e0b9969f8a47cfa5c000741f";
+      sha256 = "4e9c66e66ab986ba274d93570a7da8728d1bcd6a8341ba6eca3d557853ecffd9";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/ru/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/ru/thunderbird-138.0.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "3aa36619253ac6be7acabed21e3a8a93849f3d026832be8f5b4bd1e893b58bb8";
+      sha256 = "975e59c3caf443930e1fa9b93793e12857b6120ee5180a88abc1f4dbc66eba7f";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/sk/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/sk/thunderbird-138.0.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "37ce68e9f2d5f13aac3f4e754dd5d4e9e4024c900813b7ba188878dd870deff4";
+      sha256 = "11f0e51c950dfd37ac0f70d9babed753d489c48976f76b5a89c9efd91027519a";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/sl/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/sl/thunderbird-138.0.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "b486dcbdd0c355bbc6ec52f86e1b7485aff7bf06aeb6e3d26b317d2b0cc6dab6";
+      sha256 = "2de0bfff86032e3e6908891b5fc3da95f7d5d48e021715d1371536707a86276d";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/sq/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/sq/thunderbird-138.0.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "ac7936bef469ac219b076fa52ac83926b0522ebdcd7d8e6f82def2b5d9386b37";
+      sha256 = "2efd01733b459c829cf57063505283f9996d85a94961c254147d4ba3c4de22e5";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/sr/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/sr/thunderbird-138.0.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "80750d623a49101cbaaf01a1541d6f56322ca98a1b5f116c1c3963c83f1b48d1";
+      sha256 = "6d16c24d500b6f1ba78222388711858230f0eadd32330a5b5867f6dfa534807c";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/sv-SE/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/sv-SE/thunderbird-138.0.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "57375a51504a94cdc6d91b32593a15153e411e192565de1b87187129bae87944";
+      sha256 = "bf7a19ef6e0639705a88130be5bdc20f42f9c776bd61fa091e530e87ef1257a1";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/th/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/th/thunderbird-138.0.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "68b1c7c780bced5f8335b598d032355aaa407c0dac79d60163e90faf67a1e27b";
+      sha256 = "89aa450f310fe33997ed6797df954c7aceae440733e5d13d58bf9e2853dbc895";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/tr/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/tr/thunderbird-138.0.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "9b2edade61a6a2b1186926a25a93af175c5182915c1ba7b372334b3732e612ea";
+      sha256 = "a41b5be5953cd62339a2e7c6d7e5c1a8f5d4a4b4354750d8265518b0656fb2ad";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/uk/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/uk/thunderbird-138.0.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "c266db47fbb6a26dbf8858b031407f01387f006292a32957284548b1ae30e7d8";
+      sha256 = "706d4729984f029d5b2c67cf3e2931527280a79819d515b6b6f2939b88913292";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/uz/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/uz/thunderbird-138.0.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "3d3f9ec9e559d805e4c625b3b58032ee554a88ae7cc9424deaba8e85f64e0308";
+      sha256 = "3c3f6e237ad78024b441647e16a663cd8a83ab5e91523a0c85ad27550f8b3d26";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/vi/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/vi/thunderbird-138.0.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "a370e2206cc020487ced719e9395d4f15ebbbb012cd5cb46d30d8b54e910a238";
+      sha256 = "4e6dc1e8bda5d18861a0428fb98c122383c42fe2eb1413325ab8f2726bc8397c";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/zh-CN/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/zh-CN/thunderbird-138.0.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "5d539f1308df30a6f17bd4b138f9a4ebc1673fef7df47b741ce105b2a06abf8d";
+      sha256 = "81c79e37aab506d2b3f54e2148066de6eb41f081cf576863d7b5c603e20052b5";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/zh-TW/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-x86_64/zh-TW/thunderbird-138.0.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "9a11f3a2b9db47846e090055da2d5a06a0acb9c67e27edd2c3e60dbb0e312b45";
+      sha256 = "29325f40d85633b1814391a9691371d44c02d838524155c0783454a6c0deb97d";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/af/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/af/thunderbird-138.0.tar.xz";
       locale = "af";
       arch = "linux-i686";
-      sha256 = "f0dd8615c7b7a126c67e7a20aeadffb92e6e2b1d9a7d7c2fb2d3836406b82aca";
+      sha256 = "5fd640b861fe40c0f1ae64fad69fb848d7360f8130194559750a5af6937ffea4";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/ar/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/ar/thunderbird-138.0.tar.xz";
       locale = "ar";
       arch = "linux-i686";
-      sha256 = "bdf52baa6e0e726e1c0849d88d0dcaf4e41f71e8002ef405c7fed9d9bcbf33ea";
+      sha256 = "3c7188d7574cae5ddcf59a684c4975e8ee46fc3c8d6dca99b4383971aab07b8a";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/ast/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/ast/thunderbird-138.0.tar.xz";
       locale = "ast";
       arch = "linux-i686";
-      sha256 = "32c46e666cc2118810d2ed51ba30961b2c4b1796c882e13bf1653b9eba87d6b3";
+      sha256 = "a250d272a83b1f549a899e4f458ee68f8b34656c725ab55c56c958a365d9b34a";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/be/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/be/thunderbird-138.0.tar.xz";
       locale = "be";
       arch = "linux-i686";
-      sha256 = "75717aae6a3519d75702ce4e85213775d43fd35e4bfe0f2f3d21641e87dbf2c2";
+      sha256 = "e4b5816de3e650bbb54198c5d3c6464205a76ad01ee062e715a4d145bfc831ff";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/bg/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/bg/thunderbird-138.0.tar.xz";
       locale = "bg";
       arch = "linux-i686";
-      sha256 = "451c308d1ce2af29ac8b84fbc584fd803def2581c01376da61b06b390d1ed158";
+      sha256 = "96fb1682feb8558a757b1955f9d4472ea8ef04d3b3b0e6de6a0f045aa225a5f2";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/br/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/br/thunderbird-138.0.tar.xz";
       locale = "br";
       arch = "linux-i686";
-      sha256 = "f259ef04d2fb04a82eac78b33684de3fb33de17e2a5b99b6c31b220806a99cb6";
+      sha256 = "f51d1cda7e11b8d190dae712344f30d35b35ceeb293c4166fce6fd33fde4d5e6";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/ca/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/ca/thunderbird-138.0.tar.xz";
       locale = "ca";
       arch = "linux-i686";
-      sha256 = "e1e473934f1627450df0fe321465c31c966604ef50e49a58b208d2d078cec324";
+      sha256 = "dac42c3bcf4ac0a7e64bd2107a3476491b7fb735091bbad629532f5b00a61f83";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/cak/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/cak/thunderbird-138.0.tar.xz";
       locale = "cak";
       arch = "linux-i686";
-      sha256 = "fc127649b2b9c6089719728f75e7f458bb53ce161e56b45eb17d44d8702ba7c6";
+      sha256 = "bc5ff22837bd969c63981d03004479b741bd063bd6cb19330160ffe9a534ce16";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/cs/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/cs/thunderbird-138.0.tar.xz";
       locale = "cs";
       arch = "linux-i686";
-      sha256 = "bd43d88883d7acc57b99d32e5f66bb81d187eeae5d125d843e2ac6ef1794cc5c";
+      sha256 = "5b1aa46fcd22a03244f775ff7e9a84403b6dd429ea5b102e643e739e0472d9a3";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/cy/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/cy/thunderbird-138.0.tar.xz";
       locale = "cy";
       arch = "linux-i686";
-      sha256 = "7debf3558a37130cfa86d9cd052f56e8fdccb65f9d12a1bbb17e69343c0755e7";
+      sha256 = "f5569f6730425e6d27b17022c815bdf9f197438a02041612e0d3cdd4cdc49e5f";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/da/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/da/thunderbird-138.0.tar.xz";
       locale = "da";
       arch = "linux-i686";
-      sha256 = "7cc4dd2befdd63e0a6f56983a60ab06737ca291a3c5f6f2d3bca1f1cc20d848e";
+      sha256 = "da07b68eecbf81b5a4b3cde8dd90e04f9dc3fb67fe8919e13f2fad5059b978b3";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/de/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/de/thunderbird-138.0.tar.xz";
       locale = "de";
       arch = "linux-i686";
-      sha256 = "6413bababe4d376fb985050cf3cdb3b2e8697f9dd40f47dfe3b49bb97d22d139";
+      sha256 = "00633551387d1e307f0ea06750d5351a2e6fdf548982240d3576bc082790738b";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/dsb/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/dsb/thunderbird-138.0.tar.xz";
       locale = "dsb";
       arch = "linux-i686";
-      sha256 = "af0aec455e9363acd6b040f3883bae4d4083fd94917db0aba7400346f65888f1";
+      sha256 = "2f679e3ff34ddd4f412cbf65a6cf91b6784bb4b44f44d7cea034587051b000df";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/el/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/el/thunderbird-138.0.tar.xz";
       locale = "el";
       arch = "linux-i686";
-      sha256 = "f7b67c4e5bc22ba384f70d55f668eed3a37f6ae744e5d6c5ffb60abdc0fe9147";
+      sha256 = "ddf321317a2ff559f323278c0445e1b536dd459686f26dfe1bdb24d326affe37";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/en-CA/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/en-CA/thunderbird-138.0.tar.xz";
       locale = "en-CA";
       arch = "linux-i686";
-      sha256 = "c1c3a77dd2b8ed6a7f99adc9054d8ce18af7d344a60be2d0d3b33ce624447fdf";
+      sha256 = "fd08166c30272b77a4fd78adb6b54590d84a9a89b2769d9fcccd6ef78dce9fd6";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/en-GB/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/en-GB/thunderbird-138.0.tar.xz";
       locale = "en-GB";
       arch = "linux-i686";
-      sha256 = "96271b334294eef59d80f6a9537f431a4ca7edde9de87aec6b33059f3e294403";
+      sha256 = "9b64e73ca9720ce39905adcfe02d57882376d1019e654ede02d85be7940b21ef";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/en-US/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/en-US/thunderbird-138.0.tar.xz";
       locale = "en-US";
       arch = "linux-i686";
-      sha256 = "0940febe5627b2bd3e9bf22fd8a7a50f9df801bde679fe733d15baba8ef503b6";
+      sha256 = "918ab83e535c5d8840ad8e7d982f74e3e65134fc0dac33d25b0cae861cefa6f1";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/es-AR/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/es-AR/thunderbird-138.0.tar.xz";
       locale = "es-AR";
       arch = "linux-i686";
-      sha256 = "f2fb8bcc6ae60fcf8ced844c76225291ddfcafbb08153d9dc3054a653a7aa5a1";
+      sha256 = "1bc0b0837ef69b5f28349f2654abf96d50b332e8f9c92fe07e7a1de6d237fd18";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/es-ES/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/es-ES/thunderbird-138.0.tar.xz";
       locale = "es-ES";
       arch = "linux-i686";
-      sha256 = "436ccaba77d91844f61ee7d6b1f718de8a4d2a33de1c52c143cff8ae96b4e75f";
+      sha256 = "0fc7a5a2cb635b74e57d1bdd9e21fbbf5ee60a5ad6f0f598ae89b66f2478b1dc";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/es-MX/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/es-MX/thunderbird-138.0.tar.xz";
       locale = "es-MX";
       arch = "linux-i686";
-      sha256 = "dd384bad1f9bb4cf2adfc95fba180162938a565fd9b6d7132f96d94b3127b866";
+      sha256 = "aef7510e8fcb4935414ab18d7324222ac82ec55e0cf06bec633abb11e15c470d";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/et/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/et/thunderbird-138.0.tar.xz";
       locale = "et";
       arch = "linux-i686";
-      sha256 = "cc50c635c43cec81fe74b5cd752639d2eb2f38424420f2a61df96cc58c8757e0";
+      sha256 = "77dcd00eec5b23d2644fc940e48dbd482b55a95c78e493ee15a16ce6954220b8";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/eu/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/eu/thunderbird-138.0.tar.xz";
       locale = "eu";
       arch = "linux-i686";
-      sha256 = "8762de548f2349d9a23cfe4e796ecfc3d41c3367de1f0b848c4fbb5a9689e647";
+      sha256 = "eb90556f98a24c2535e5669c50e30f2d1da7a89a60a748ed4ef1b90024bf8dbe";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/fi/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/fi/thunderbird-138.0.tar.xz";
       locale = "fi";
       arch = "linux-i686";
-      sha256 = "9371179b70826a5fe250f8d43f8abe40417ed45f2eb09929ece3bb94c8bb1e87";
+      sha256 = "3e808020a678dab5eb5474b27b1cb1ccf6692e71a4f7857f939e30b3787acfb9";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/fr/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/fr/thunderbird-138.0.tar.xz";
       locale = "fr";
       arch = "linux-i686";
-      sha256 = "f09541985f41bdaa85bca6e516a6f2d12a6ee53dff8e66104935aacf8ec35d5f";
+      sha256 = "c36d28bd920b354ced5830e69ff2974e32fb9118788525c19d8f094200ec4486";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/fy-NL/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/fy-NL/thunderbird-138.0.tar.xz";
       locale = "fy-NL";
       arch = "linux-i686";
-      sha256 = "e0273c98f2bcd78ac28d3200a6d23fc659902d319c246a1a3bf99dc37ca78530";
+      sha256 = "7c9b4387c85306c52ca0dacc02462cd490155c2cee4fd13284e65beb6940376f";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/ga-IE/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/ga-IE/thunderbird-138.0.tar.xz";
       locale = "ga-IE";
       arch = "linux-i686";
-      sha256 = "6fb9b6c78270951b2e11ced2bfb629bd49ea3382c28503e087780ba4d8a9e76c";
+      sha256 = "f02540484a879d22efc458adef7b44a2475e6f45336a6aaa480c7b3c78b3d7fe";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/gd/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/gd/thunderbird-138.0.tar.xz";
       locale = "gd";
       arch = "linux-i686";
-      sha256 = "148c840a6e1230e19adc9fc4149c45302411a410a2303587b01939920a4c12dd";
+      sha256 = "823f94aa12cd09d8c9f7be552b43fabb28d3a233b85e4fbc363df1892167d719";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/gl/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/gl/thunderbird-138.0.tar.xz";
       locale = "gl";
       arch = "linux-i686";
-      sha256 = "1b118445b22df9edbf62b344574c7de836687fc18581bdbd9950777b27a51e98";
+      sha256 = "09e5fe5da5fa4183289ef8a29b93c0ccd0b6cc423a265650878c1df3a22792cc";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/he/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/he/thunderbird-138.0.tar.xz";
       locale = "he";
       arch = "linux-i686";
-      sha256 = "4aa4cbe802ff22537d8d8cba59ee8c86a5248e6eabea984a91985312df61074d";
+      sha256 = "d89180bdd589dc19e1a583dfc08b535b59933eb23c71cf9a929a82d81c8f8e30";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/hr/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/hr/thunderbird-138.0.tar.xz";
       locale = "hr";
       arch = "linux-i686";
-      sha256 = "3f58b5033000415df754faed5108e1217ee3012d33c5a551fd0eaeb72787f5aa";
+      sha256 = "0968b415bd5a80513f2f207794e3a709bb2bdd50664892a1802a9f5d2a0ed12c";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/hsb/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/hsb/thunderbird-138.0.tar.xz";
       locale = "hsb";
       arch = "linux-i686";
-      sha256 = "8aa886e0525985b0eac3dd4dfe8763747e5d6088f1acba7d10345f64e9f9f866";
+      sha256 = "6ec1068c47441579f318141ae2ec5563de806f12556aeff5e094f82d325117b9";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/hu/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/hu/thunderbird-138.0.tar.xz";
       locale = "hu";
       arch = "linux-i686";
-      sha256 = "6b07d051705d6505036222f4bb5564591df6d3937699e00ce26d19f91a5fd841";
+      sha256 = "26e19104c4d765a36b175a75aa5a38f761f4229f8fdf762d42afed3ee62e194f";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/hy-AM/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/hy-AM/thunderbird-138.0.tar.xz";
       locale = "hy-AM";
       arch = "linux-i686";
-      sha256 = "159ae407bb5b5b563b39027f93197f65adc41839c32fa123fba79446bc888e12";
+      sha256 = "e167c02796d5060267a891e6be57b48a7c8db6564511a6d0a4ce6b4994778d4b";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/id/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/id/thunderbird-138.0.tar.xz";
       locale = "id";
       arch = "linux-i686";
-      sha256 = "121cef25930e31fe214b58e533a659c9e658b7534ac434de0d7270bd0f8d5edf";
+      sha256 = "2ee9a53a06198993c8d15ab442be3bc2469710e0ac0ed0e3789a45c4871c7e32";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/is/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/is/thunderbird-138.0.tar.xz";
       locale = "is";
       arch = "linux-i686";
-      sha256 = "6f1a0ef5f9190fbef44a32e08f3407b9570f525477e23924c2a8dae777a4a7e3";
+      sha256 = "ce076e50e61fdab1325943ea5d737f5c6735b9d78c6024664bae009444705459";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/it/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/it/thunderbird-138.0.tar.xz";
       locale = "it";
       arch = "linux-i686";
-      sha256 = "4461fa1b25a2e6bd5c75ff245fa1944beba603eb5bca220e444eb4d048a44d2e";
+      sha256 = "81dbbf1b24de5e52bbd2dda13fc9d2eb9acce94ea7d8c23b88cc30dad9eca5e5";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/ja/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/ja/thunderbird-138.0.tar.xz";
       locale = "ja";
       arch = "linux-i686";
-      sha256 = "e52a165580718dd0ed49f9a8935b0edd47d5beb948c424ae58bef0924c02419a";
+      sha256 = "229dc4fc326e8bd0b7470309fc542b7b3e6c2d2cfd7e1b0d1b2079efe6be1a4b";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/ka/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/ka/thunderbird-138.0.tar.xz";
       locale = "ka";
       arch = "linux-i686";
-      sha256 = "e8d7124db5fcd1489b38dc721d7044cde60af8973c02d7b223907ad518c38033";
+      sha256 = "f17830a868e5c6c41697be236890acc0033425f3986df7e8cbd1f4204889c864";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/kab/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/kab/thunderbird-138.0.tar.xz";
       locale = "kab";
       arch = "linux-i686";
-      sha256 = "a846f8dce95859b4a14e3bee8ce17d16b8219fe805115e3640e5d361153e4edd";
+      sha256 = "3cd470da64cbd00b099bb802ddcd728c0eab42737e516c81e7eef54e52029844";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/kk/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/kk/thunderbird-138.0.tar.xz";
       locale = "kk";
       arch = "linux-i686";
-      sha256 = "d1ff1117063726859c3ceedd99c7227d5651bee3c7f762c0133cf7718312179c";
+      sha256 = "302c0c136a32aad0806949399c59e98086da6c18f2fcc4cafdc778fd3f12fbe2";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/ko/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/ko/thunderbird-138.0.tar.xz";
       locale = "ko";
       arch = "linux-i686";
-      sha256 = "14a200de5bdfad5b3a0e503bc68a5c33e982e853090a63d90b080c9f07e3372d";
+      sha256 = "806b9800c693ced1491c73d41e1e8a862209b6a438c31f191487c74f62d9580a";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/lt/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/lt/thunderbird-138.0.tar.xz";
       locale = "lt";
       arch = "linux-i686";
-      sha256 = "a23e7a7f8ba1f344050639d15099cfc5dae5f7a92ecdad68a566f6107117d9e7";
+      sha256 = "9e5934f03b74b7a689e1c7671f1a2a79eecb1be0d3fb4395ad91c9d037b1423c";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/lv/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/lv/thunderbird-138.0.tar.xz";
       locale = "lv";
       arch = "linux-i686";
-      sha256 = "aef3ab2e7e4ecddbf8660470cac7614842a16d8fa286f1d16ebd2aa6e7e18df9";
+      sha256 = "057dabbf5ec961784e8bb5e97658751f3259c04e231936ec10f06663dbbc98a8";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/ms/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/ms/thunderbird-138.0.tar.xz";
       locale = "ms";
       arch = "linux-i686";
-      sha256 = "cf0bc0cc209c094658b66dbab3968b06f76d3e911f4b369f8a3cbdfcf41b6a97";
+      sha256 = "35111cec8d250f453e3a096a5ea8f72aa53b5bbddfdd5fb6f3109c7092942d30";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/nb-NO/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/nb-NO/thunderbird-138.0.tar.xz";
       locale = "nb-NO";
       arch = "linux-i686";
-      sha256 = "bc81cff91e3e5956a84993e653b9d6c733594237234a025adfa02586c55061d7";
+      sha256 = "37fc21db8edbf9d1ca1117e76861e28e7ce93877148edea118be7890df62a29e";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/nl/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/nl/thunderbird-138.0.tar.xz";
       locale = "nl";
       arch = "linux-i686";
-      sha256 = "7c5ee0b960014e9bd3f45cedd135f70f0853d449420819392af70d3942afefa3";
+      sha256 = "bb847f5558c1c08cd231eca04324d15c93ed66b3f73e5b5492ab32176117bf0e";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/nn-NO/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/nn-NO/thunderbird-138.0.tar.xz";
       locale = "nn-NO";
       arch = "linux-i686";
-      sha256 = "e4efc803bc2092490205ec76d06f59120fcd9f5c2830789a8b163a5ab6576a80";
+      sha256 = "587d1363e74e5d39376c14e57c739df4f4c18bd30432571365518f1f81ec6395";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/pa-IN/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/pa-IN/thunderbird-138.0.tar.xz";
       locale = "pa-IN";
       arch = "linux-i686";
-      sha256 = "3911687e953ff046df76f7e868877c7c418abbeebe77bd04d91e4b4fb6487e65";
+      sha256 = "4e6124eed380c9cff61714b171540e6b0a22f909bb87c29490a5db6a63875159";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/pl/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/pl/thunderbird-138.0.tar.xz";
       locale = "pl";
       arch = "linux-i686";
-      sha256 = "9aaf6d5818cc1573d0ddf082824d6dbd44fd2b8cb21b86f74eea576fe1cf0422";
+      sha256 = "baa3782e2505c4abb2c00ae327bda44969313d48c9fd1f03afb45cb7396fc7e6";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/pt-BR/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/pt-BR/thunderbird-138.0.tar.xz";
       locale = "pt-BR";
       arch = "linux-i686";
-      sha256 = "9f629d7283bc69eeaa857b775c111ac6a0f1ce5cf9f38fa681e3c2bbd54da3cb";
+      sha256 = "4c9f967e2a1e0bde4183b21a9b23fa42592bcfb2337398f5b048e20588c26335";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/pt-PT/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/pt-PT/thunderbird-138.0.tar.xz";
       locale = "pt-PT";
       arch = "linux-i686";
-      sha256 = "7c9ac18764da4bf253bdd9676f8338dfba29cc41f177829822f94807c9301c74";
+      sha256 = "b4b0fcc4337e6274b3c78248cada7dd27b503a7c6841beed94e10ed55c7cf288";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/rm/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/rm/thunderbird-138.0.tar.xz";
       locale = "rm";
       arch = "linux-i686";
-      sha256 = "680624f5b8f1c385911a93d9f2768c6d79e69c4aec8ce3483d135d041dc15e5a";
+      sha256 = "349aeabf51a8d5366e0f5a6ef59d35aee7df7414b010c348af146da24322ad4f";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/ro/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/ro/thunderbird-138.0.tar.xz";
       locale = "ro";
       arch = "linux-i686";
-      sha256 = "205b1795e12c42378f3adf7a6fa836890ff947ff0ce501dc2b9a2583249b9761";
+      sha256 = "f766778c5ff05e297bfbe588aa99772c039509838033a73d089594c88f8ebc4e";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/ru/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/ru/thunderbird-138.0.tar.xz";
       locale = "ru";
       arch = "linux-i686";
-      sha256 = "6063eb8440a86eb46b2b81970c05732330f308643b9d05ab5e7d6c4f125332ba";
+      sha256 = "25e3e22525ff012cf847f423cfbaaec1dc0c819936ea23091189ba18930ddfb2";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/sk/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/sk/thunderbird-138.0.tar.xz";
       locale = "sk";
       arch = "linux-i686";
-      sha256 = "4cff70dac85571595e8e955aff4b9018ba5df967fa4daf3af31c953371e3c9dd";
+      sha256 = "48392c60e37a32bf233b28c2924a1dc8c98aed44126acbe37bcf3b28f05b23a9";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/sl/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/sl/thunderbird-138.0.tar.xz";
       locale = "sl";
       arch = "linux-i686";
-      sha256 = "5398642c216335c656459497213ef980578c6891881e5bf6dca4a5603beeb9a8";
+      sha256 = "69763d29cf10354acce9abada26a7aed7d0f3c646ddb44426ddab82ff9cc215e";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/sq/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/sq/thunderbird-138.0.tar.xz";
       locale = "sq";
       arch = "linux-i686";
-      sha256 = "f7e30919e45e74daf12e2af5b7b36b180bc989cb9fed0c54c8fdd3b939c74c50";
+      sha256 = "a34bd9eb79e27af57fe4a45c1def3de30b4d0977738667f6c7ddb5aa4eacd8d6";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/sr/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/sr/thunderbird-138.0.tar.xz";
       locale = "sr";
       arch = "linux-i686";
-      sha256 = "a4504b464fbd73a133dea56601ccb63470ba23bb03b0409db2946ad629d127cb";
+      sha256 = "6ab84bb97034faf916d645e5bcf15eea77ec422848829c3d8f573d00bdc9519e";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/sv-SE/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/sv-SE/thunderbird-138.0.tar.xz";
       locale = "sv-SE";
       arch = "linux-i686";
-      sha256 = "7363aeb9a55babb603f46e2b0bf5772b026db1df9d9b24393b166f05ee9135fc";
+      sha256 = "b28063b955e22d3aaa51c0eb4b21742ead0ec121ee482247b577cfe6e4ef5ff1";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/th/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/th/thunderbird-138.0.tar.xz";
       locale = "th";
       arch = "linux-i686";
-      sha256 = "6b297c6ddf991939c7c85e2f885ec86c87e1e4991476ad048be607b1588a0594";
+      sha256 = "80c07bec145e773a78338a5fcbc1504a1fb697833c624e7d76ead086578e7682";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/tr/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/tr/thunderbird-138.0.tar.xz";
       locale = "tr";
       arch = "linux-i686";
-      sha256 = "906c98176c4326cbf047d168788993ab5376b0cc9a6de0c7dbfe383b2551d7b6";
+      sha256 = "40e7d9d8faa12b468cb77300f2c573d43821df83258f12c2c6289c042ee3c948";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/uk/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/uk/thunderbird-138.0.tar.xz";
       locale = "uk";
       arch = "linux-i686";
-      sha256 = "bdcc09d5443160fef9f19cca15df1806b7765d19e28f8c68bab6857872f5533c";
+      sha256 = "0d6c27b935b9f179fdeb8cdb285a58b5bbc3e6024e9f94f70b5353578365609d";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/uz/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/uz/thunderbird-138.0.tar.xz";
       locale = "uz";
       arch = "linux-i686";
-      sha256 = "04d3d5110e7112bb427da51f8a49c8574f6108a2f59052fd6ec26465d641b9d9";
+      sha256 = "0b5dac32806af474c5584232f538707c7b2245dfbb44bf40629e1f17b0ce986b";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/vi/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/vi/thunderbird-138.0.tar.xz";
       locale = "vi";
       arch = "linux-i686";
-      sha256 = "3209f5b180b436ec906906f4bfc1b8ed5ea844bcb04d5eaca1138e4fadac0481";
+      sha256 = "7ad809af1d163d15dbb1cd96f5fdc608d5ddfffb60c2444b6ac627177b6d164e";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/zh-CN/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/zh-CN/thunderbird-138.0.tar.xz";
       locale = "zh-CN";
       arch = "linux-i686";
-      sha256 = "b09bccc90b73c1d6129e6742960eba2997f4af7d6cfb3a34e95636dbc425ad18";
+      sha256 = "13fa06c06a1372c8fec99d610c9cbecf290e9a64362924473ce7344c5a176a63";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/zh-TW/thunderbird-137.0.2.tar.xz";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/linux-i686/zh-TW/thunderbird-138.0.tar.xz";
       locale = "zh-TW";
       arch = "linux-i686";
-      sha256 = "7a56de1924681479a56460025cc909abf0f1f66e6cb4ed4f23f6a120a4fb20b4";
+      sha256 = "ed34b77d32e6508867c62ad3952120ed2ca7a3a7ea9c9ea6aa66baf04b7bd3e4";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/af/Thunderbird%20138.0.dmg";
+      locale = "af";
+      arch = "mac";
+      sha256 = "428fb01ad25996a8020869ee76d0582b2ce3bbde2c1b24fa4c94270e1934772a";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/ar/Thunderbird%20138.0.dmg";
+      locale = "ar";
+      arch = "mac";
+      sha256 = "0a216794cbeb7d408a6f2043c3e0d99caeaefac75d4054c66dc65487ce2faa01";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/ast/Thunderbird%20138.0.dmg";
+      locale = "ast";
+      arch = "mac";
+      sha256 = "e55d044c4ccbbeedba636ae62d14cf2a63fbc62a6e4a1506446f5b304abf6147";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/be/Thunderbird%20138.0.dmg";
+      locale = "be";
+      arch = "mac";
+      sha256 = "623eb4a32bef99739c1ce05a05968e0d7f8a8d031c6897289a770f22b4817b12";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/bg/Thunderbird%20138.0.dmg";
+      locale = "bg";
+      arch = "mac";
+      sha256 = "244dc0a1a5f71e6bcae5083e1db304d3a58dbcc8db193704e4a03b0ddade5d94";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/br/Thunderbird%20138.0.dmg";
+      locale = "br";
+      arch = "mac";
+      sha256 = "2a99a91783ed596fd0f5976195687a21a77ececd0f50a66faf3e25e0539d30e5";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/ca/Thunderbird%20138.0.dmg";
+      locale = "ca";
+      arch = "mac";
+      sha256 = "665a1c451fc35ce5b457a460552475663d19fb1284b09d0e9776be7ec86645f7";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/cak/Thunderbird%20138.0.dmg";
+      locale = "cak";
+      arch = "mac";
+      sha256 = "4aea1a6027f593b3b2518909f4261b16466b95ec8d6031fff52e272f329713a2";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/cs/Thunderbird%20138.0.dmg";
+      locale = "cs";
+      arch = "mac";
+      sha256 = "30dacef8b5e4d6506bc3324ce4d8a4227d771f5b18d939c3d5e38e6f3e6e21c1";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/cy/Thunderbird%20138.0.dmg";
+      locale = "cy";
+      arch = "mac";
+      sha256 = "cd7fa6cf4d38845f01f417ecf6e400c8163d578d7799dbf21153b87d99240cdf";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/da/Thunderbird%20138.0.dmg";
+      locale = "da";
+      arch = "mac";
+      sha256 = "ccbf9373ca3df88190ddf1b73641fd2a3e678f4dd56884c36495f2af293e0ae1";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/de/Thunderbird%20138.0.dmg";
+      locale = "de";
+      arch = "mac";
+      sha256 = "226f0d05402a083e45dd8ee3fa6899a653f16e206e525e72907975b8d49d242f";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/dsb/Thunderbird%20138.0.dmg";
+      locale = "dsb";
+      arch = "mac";
+      sha256 = "b627cac3ac062a5b65f95e8a7a15d668c504d83c736b9b9b4399c0e8c0f35b53";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/el/Thunderbird%20138.0.dmg";
+      locale = "el";
+      arch = "mac";
+      sha256 = "6eab5d42086a396662ae4d66ce1438d394cdcffcf54c72c9a387c261fd2a7d71";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/en-CA/Thunderbird%20138.0.dmg";
+      locale = "en-CA";
+      arch = "mac";
+      sha256 = "ee1ce2aa2492025445b0375caf7900264c012f54998eb79bdc49e229b66ce3a6";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/en-GB/Thunderbird%20138.0.dmg";
+      locale = "en-GB";
+      arch = "mac";
+      sha256 = "9b00c46d53ad7b70b6416d648157b2c5338ced32af6f2fb498ae17f39cd41014";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/en-US/Thunderbird%20138.0.dmg";
+      locale = "en-US";
+      arch = "mac";
+      sha256 = "494f6f07a0613615fcf13208b2a790b2556dc369057ad2fdf981a26f07ca4e2c";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/es-AR/Thunderbird%20138.0.dmg";
+      locale = "es-AR";
+      arch = "mac";
+      sha256 = "1141ee31042d70b4b542cbbd3d50ed46aefc58d976fbefca8ad1a1467caaa1d7";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/es-ES/Thunderbird%20138.0.dmg";
+      locale = "es-ES";
+      arch = "mac";
+      sha256 = "1f2510901b8ccb5bc4967540af7aba1c336982161c390287f8fd62e36c2f0fed";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/es-MX/Thunderbird%20138.0.dmg";
+      locale = "es-MX";
+      arch = "mac";
+      sha256 = "68744eca0fb60c21013679268c4bd7d3177ec5338a2cc3686b10dba4bcf46420";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/et/Thunderbird%20138.0.dmg";
+      locale = "et";
+      arch = "mac";
+      sha256 = "b2e0c14d9d46b962ce49dff060cfc0ba6f4ff5640fdacfd9eb2339468e37944f";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/eu/Thunderbird%20138.0.dmg";
+      locale = "eu";
+      arch = "mac";
+      sha256 = "bded7d5524f64dcc4843c1e52f5a8f1a09ac6f4b2a5fd2e26ea54b3c91afb231";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/fi/Thunderbird%20138.0.dmg";
+      locale = "fi";
+      arch = "mac";
+      sha256 = "716d4f05904bb6534e99c3d70b0330d2dc476ae456b4f06afb8a13c9c5d94dad";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/fr/Thunderbird%20138.0.dmg";
+      locale = "fr";
+      arch = "mac";
+      sha256 = "b3d4c166a74324a8f522926c1520f486f4ecd102b5a50fa528696aed58e3733b";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/fy-NL/Thunderbird%20138.0.dmg";
+      locale = "fy-NL";
+      arch = "mac";
+      sha256 = "7fbe53aee665667b74e29e252bdc60668b9caf63f71c36a0b288dc3b2beefa07";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/ga-IE/Thunderbird%20138.0.dmg";
+      locale = "ga-IE";
+      arch = "mac";
+      sha256 = "121f55b6795a1869243c39b538c66c97dbc0d757a08f8a5fd74de3a8e8894c87";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/gd/Thunderbird%20138.0.dmg";
+      locale = "gd";
+      arch = "mac";
+      sha256 = "1203897cb88811dfcb7c239ae3bec5aab67ebada5566bb0765ffae40a07c1cb3";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/gl/Thunderbird%20138.0.dmg";
+      locale = "gl";
+      arch = "mac";
+      sha256 = "0d8a2b2a234071c31c0db398df48ed9be3f0fea3ea251cff940257411c7a1c2c";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/he/Thunderbird%20138.0.dmg";
+      locale = "he";
+      arch = "mac";
+      sha256 = "2cf3797a1b3308aa2e1c6b579f207c4fddd4eb4637ed96714c98b72f7fc288ca";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/hr/Thunderbird%20138.0.dmg";
+      locale = "hr";
+      arch = "mac";
+      sha256 = "a44c849011829e1abc09fdeb6da7005a40bddd9cd0abb8edb15028d8dc6ea676";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/hsb/Thunderbird%20138.0.dmg";
+      locale = "hsb";
+      arch = "mac";
+      sha256 = "da120a0cd7d4d555e8bf2ddc5ad120520bd976caa4baaaea2c63978baa76f2ba";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/hu/Thunderbird%20138.0.dmg";
+      locale = "hu";
+      arch = "mac";
+      sha256 = "e7c62976bd5d9ce518c00175f6ace371cc36df769b1b0bff7daa7ab4d42b2acd";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/hy-AM/Thunderbird%20138.0.dmg";
+      locale = "hy-AM";
+      arch = "mac";
+      sha256 = "425457a3379cbe465b75d0e1d162dfe4d02ed8cdc1c77b2d5715737a63a637d2";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/id/Thunderbird%20138.0.dmg";
+      locale = "id";
+      arch = "mac";
+      sha256 = "6620f4cbea8af2b45fcc8d8b284a13062e335a36be9e51e90b8c96a18d8c27d4";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/is/Thunderbird%20138.0.dmg";
+      locale = "is";
+      arch = "mac";
+      sha256 = "055193aae1d1baac507daa525a9ce9825a4a5d9c7dae9c49b1d48d56132d6236";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/it/Thunderbird%20138.0.dmg";
+      locale = "it";
+      arch = "mac";
+      sha256 = "4d2c9cad745d22f23d45e9719d9ae4540c557ee4ef4b3dae565cbb290ad27730";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/ja-JP-mac/Thunderbird%20138.0.dmg";
+      locale = "ja-JP-mac";
+      arch = "mac";
+      sha256 = "202e3310166d964433e615a150860e7a5f1f1eae05fa436de02897cf4189b437";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/ka/Thunderbird%20138.0.dmg";
+      locale = "ka";
+      arch = "mac";
+      sha256 = "865ba2cf373babc190326bfc8d2cfaf7772e391f2ff14adaafc89228734a28f2";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/kab/Thunderbird%20138.0.dmg";
+      locale = "kab";
+      arch = "mac";
+      sha256 = "d08f8c1c154c6a3d795c497c6afafd77e3ee3a5b95e2608b80ac714240765428";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/kk/Thunderbird%20138.0.dmg";
+      locale = "kk";
+      arch = "mac";
+      sha256 = "1a1588719ed440f4e3347cc643b48be4accacb45a4f5a4dd432ce58dceb335f9";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/ko/Thunderbird%20138.0.dmg";
+      locale = "ko";
+      arch = "mac";
+      sha256 = "38acb02de11c9b97787d90a9c1bc68e4c574ca39211bcc9b6a6c615e5f808b5e";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/lt/Thunderbird%20138.0.dmg";
+      locale = "lt";
+      arch = "mac";
+      sha256 = "e8dd7b0f472afd13ebc784d2caf4d4680050d563e033c57f3067093d009821a3";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/lv/Thunderbird%20138.0.dmg";
+      locale = "lv";
+      arch = "mac";
+      sha256 = "f2ca22dd2dc17e03e748f99233f5fa60993dcbe6a41079daa3cda3d51d725997";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/ms/Thunderbird%20138.0.dmg";
+      locale = "ms";
+      arch = "mac";
+      sha256 = "95c6de9d51e55006cb358666a05f33bb7d24d366c5fdfb9c4775ff12427dd222";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/nb-NO/Thunderbird%20138.0.dmg";
+      locale = "nb-NO";
+      arch = "mac";
+      sha256 = "d98dae7f743b06157e70ecf8ba2088d2c79b19344df00fbe7047b595256a007f";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/nl/Thunderbird%20138.0.dmg";
+      locale = "nl";
+      arch = "mac";
+      sha256 = "f312ad383580908734b6ebac34627f4e73e0c194ba987f5968a38f10d7591fda";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/nn-NO/Thunderbird%20138.0.dmg";
+      locale = "nn-NO";
+      arch = "mac";
+      sha256 = "2d8f05500848c031e5be033064b7a1a574e3aa79e35c9f10bffa45df0fa38da2";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/pa-IN/Thunderbird%20138.0.dmg";
+      locale = "pa-IN";
+      arch = "mac";
+      sha256 = "54b0a1b2212aaf78ef3fdeace924ca684bdc583ca63275fe4655ac90574c66e5";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/pl/Thunderbird%20138.0.dmg";
+      locale = "pl";
+      arch = "mac";
+      sha256 = "571a8dc5d94a2ea83daf38aba91f45e45c5c7bff0a9e4f9327790903ccdc8694";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/pt-BR/Thunderbird%20138.0.dmg";
+      locale = "pt-BR";
+      arch = "mac";
+      sha256 = "4038afdddd062b375dfbd5b723715d846e55d3357e4ec17657a77937eda72cb9";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/pt-PT/Thunderbird%20138.0.dmg";
+      locale = "pt-PT";
+      arch = "mac";
+      sha256 = "83b39a56be5c677e03ead579db488f814ceaf1afaef44d9b8830cf39abe3759e";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/rm/Thunderbird%20138.0.dmg";
+      locale = "rm";
+      arch = "mac";
+      sha256 = "00db47ceb79d242e4fbb1c26427def58e5a18c442b960d1a4f4bf203cabdae4a";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/ro/Thunderbird%20138.0.dmg";
+      locale = "ro";
+      arch = "mac";
+      sha256 = "2b62ebef2266322628d0aca8c7cbc0ffa7c01336ca075dd63a880acf7b4d998b";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/ru/Thunderbird%20138.0.dmg";
+      locale = "ru";
+      arch = "mac";
+      sha256 = "8288c373e65f66c6161bf5c60c1df76bbe1609d3fb5fbe875547be979a68b738";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/sk/Thunderbird%20138.0.dmg";
+      locale = "sk";
+      arch = "mac";
+      sha256 = "f31d7b725cafb69e6473ecd94d0cd44655ebf59c6f973dc1dd45d0f4cbcd4e6e";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/sl/Thunderbird%20138.0.dmg";
+      locale = "sl";
+      arch = "mac";
+      sha256 = "c0b07c55e09c71d8881c71d20286ce6dc9632662051f9d8411d07c7b6465becf";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/sq/Thunderbird%20138.0.dmg";
+      locale = "sq";
+      arch = "mac";
+      sha256 = "5ef176b3d49d50b90347ec4c06cf0150327f099bfb75dfe2b4da131107664ca4";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/sr/Thunderbird%20138.0.dmg";
+      locale = "sr";
+      arch = "mac";
+      sha256 = "3dc9f732e49688ac0aa1791f864b0a0421942087edd62ef3c78f313b208bfe1c";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/sv-SE/Thunderbird%20138.0.dmg";
+      locale = "sv-SE";
+      arch = "mac";
+      sha256 = "9befc823bb8288c5cb87eb7e7c6a4ca0611637346de0289a28d58682fd8ff50b";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/th/Thunderbird%20138.0.dmg";
+      locale = "th";
+      arch = "mac";
+      sha256 = "74d1ca327797b16a3011c6cc8df63b002e7881850bdd9f410c2bb9b6a46834ac";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/tr/Thunderbird%20138.0.dmg";
+      locale = "tr";
+      arch = "mac";
+      sha256 = "05508873350826d3107c10e764b97d37e04d6a7ed218ad7f81b84552aada8864";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/uk/Thunderbird%20138.0.dmg";
+      locale = "uk";
+      arch = "mac";
+      sha256 = "e538d57b7cabe86b94fd330509c8b8febfe602ebc585811d041458baffd0c1f5";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/uz/Thunderbird%20138.0.dmg";
+      locale = "uz";
+      arch = "mac";
+      sha256 = "37e639a3ca07c97e39df9b4c1fd16b5963afb67736232cbb2e61c2676717d5fb";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/vi/Thunderbird%20138.0.dmg";
+      locale = "vi";
+      arch = "mac";
+      sha256 = "6bbc6301416212c35d047ae2084504bfa96d95ea5a7de0dd60cfb5b7899458ee";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/zh-CN/Thunderbird%20138.0.dmg";
+      locale = "zh-CN";
+      arch = "mac";
+      sha256 = "b3417dedd953611404b4aa77ed6c114c025ec9f2047a29a73b96f10944533487";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/138.0/mac/zh-TW/Thunderbird%20138.0.dmg";
+      locale = "zh-TW";
+      arch = "mac";
+      sha256 = "36e3e7cd2b8cbe17c27f876b21f7769c410a4a38418127a93a177316943ef919";
     }
   ];
 }
