From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] texlive.tlpdb.nix: avoid branching when processing hasCatalogue
Date: Sat, 14 Dec 2024 17:31:36 +0000
Message-ID: <365219.patch.a29f0c9330af@nixpkgs.nixlore.dev>
In-Reply-To: <365219@nixpkgs.nixlore.dev>
References: <365219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365219/commits/a29f0c9330af8816d83a13a9da1e467e0cafe218
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/tl2nix.sed | 10 ++-
 pkgs/tools/typesetting/tex/texlive/tlpdb.nix  | 76 +++++++++++++++++++
 2 files changed, 83 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/tl2nix.sed b/pkgs/tools/typesetting/tex/texlive/tl2nix.sed
index 5f52a45a079d..88a289bddac3 100644
--- a/pkgs/tools/typesetting/tex/texlive/tl2nix.sed
+++ b/pkgs/tools/typesetting/tex/texlive/tl2nix.sed
@@ -247,10 +247,14 @@ $a}
     x
 
     # change hasCatalogue default from false to true
+    /(^|\n)  hasCatalogue = true;(\n|$)/!{
+      s/$/\n  hasCatalogue = false;/M
+    }
     s/^  hasCatalogue = true;$//Mg
-    t had-catalogue
-    s/(\n?)$/\1  hasCatalogue = false;/
-    :had-catalogue
+
+    # clear empty lines
+    s/(^\n*|\n*$)//g
+    s/\n\n+/\n/g
 
     # print hold space if not empty
     /./Mp
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb.nix
index 7bce4ced3624..a6789c6ea67c 100644
--- a/pkgs/tools/typesetting/tex/texlive/tlpdb.nix
+++ b/pkgs/tools/typesetting/tex/texlive/tlpdb.nix
@@ -597,6 +597,7 @@ afm2pl = {
   sha512.doc = "ed65d77647bf21a2242acc980341bad46354644e908d464c2baa0c7f239dd9e776d524035c0ce205eaac19aac95034b0097abfe792b0f5fa19e81c46c3fda6be";
   hasManpages = true;
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 afm2pl.binfiles = [
   "afm2pl"
@@ -6401,6 +6402,7 @@ c90 = {
   sha512.doc = "9561381312a2e3fcd6a03da1082e9bdb5a2c30e241078adbb70d06060a21674fc8a40c5cb81ce87d31ff99c168d73e9b4074cb3a6114439d5a441dd0054cc682";
   sha512.source = "774c2aae917343ba9dd78785d2dc9123bf1dfd0920b638ee991a92a9a87199205fea04ea36304806c7213a2bb4ef06459f385558c9691a7dddff69cfe4d35fa0";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 cabin = {
   revision = 68373;
@@ -8393,6 +8395,7 @@ cmexb = {
   sha512.run = "584aa7d96c86be809a1da92955c92c9e73946fc236e9991925431bae4041001f6b4d7029b13004ada0435ae291a90fce8990e527188e1f35a3be922a39faefed";
   sha512.doc = "e6f362bfa79f6c32537245af645f8b6a343ef5a9204b9cd50cfab9337e9617554bfc3fc813fe4c65d2664fc617d460f15a4ea099961699bbee82381df0856760";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 cmextra = {
   revision = 57866;
@@ -14151,6 +14154,7 @@ context-chat = {
   sha512.run = "27b5dceae2d462c2e9c6aee0885163fd69b023b92b5f5f6dd52a30ab842c6e8eda8d690200e3a30bf3608d32e433d785aa8f90a6e83de25b485431e7c21efed1";
   sha512.doc = "3e5f06fcb75babfba4f3537cc303f85df5e4b593ebc79b81784618072e372df17c72932e339d126eb9d2586468534904b18ca39473f2b858c7637494c373399b";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 context-collating-marks = {
   revision = 68696;
@@ -14170,6 +14174,7 @@ context-companion-fonts = {
   stripPrefix = 0;
   sha512.run = "654f5c76c900578721201d8b72010def417dbf9b7245660f2d00a5f37694bc27e354f99a93c0077e784b15eaab6210a349264f1cb9c2b09b3fbeeca95bfa896d";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 context-cyrillicnumbers = {
   revision = 47085;
@@ -14248,6 +14253,7 @@ context-legacy = {
   scriptExts = [
     "rb"
   ];
+  hasCatalogue = false;
 };
 context-legacy.binfiles = [
   "texexec"
@@ -14343,6 +14349,7 @@ context-texlive = {
   sha512.doc = "fbf3b8624c7c0513f030d7c8053820d7a4403f0e2c192f8925a63643e76855fc780a8fc0d7d5cbf13d8172083fb7a43823b7547922b4c7838c479e1c12095e84";
   hasManpages = true;
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 context-texlive.binfiles = [
   "contextjit"
@@ -15638,6 +15645,7 @@ cweb-old = {
   stripPrefix = 0;
   sha512.run = "efb1c9b65f7c628905d2dac1373da96346b6b6c78f15e8c0c8055e86c1a52b09bdb5f78fb06106e350d10a8daa378eb45f5fe788c6c3d8b23f0b47c3db6f256a";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 cweb.binfiles = [
   "ctangle"
@@ -15705,6 +15713,7 @@ cyrillic-bin = {
   sha512.doc = "91da42251e165d17507b37eb48b35e157c75b06fa8822c9717fafd5e7aadc60bfeb084dc30a5ec32df22ae4e69c03c3f00e8a243d187881212ffe62c96b6235b";
   hasManpages = true;
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 cyrillic-bin.binfiles = [
   "rubibtex"
@@ -17000,6 +17009,7 @@ dnp = {
   stripPrefix = 0;
   sha512.run = "27a4c150b3b5e3fa23e0df55289154d44e3eaa55330544e426cdd3126f8ce0308abcc17fa5a011e12d83460616cad039cc483f08d7254b64d4dae933db6273d9";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 doc-pictex = {
   revision = 24927;
@@ -19862,6 +19872,7 @@ euxm = {
   stripPrefix = 0;
   sha512.run = "2f786231f801ba9a9c5f5176bfbd01f8e952c33c722c7508988628afa66d1ddd55c4de02c0ed9cfbaa35a8764833e822046f7125330145995433b517f7051bd8";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 evangelion-jfm = {
   revision = 69751;
@@ -22536,6 +22547,7 @@ garuda-c90 = {
   sha512.run = "a806538598cae0365968ab20936631a052dc65f9f6056c39197f7b1c7a5aad717a7a8b72ed2a1af347f8ce91f27d7dcd74b758db8f01fc7810a8d658990bcc28";
   sha512.source = "58f62ec8020489b69743c0591129967730f9ad0729f7cca343ab6e6fa6675122a1e37bf73f090cae050cb695a14dbfb3c52346e3c528e660484d2cb576aaca65";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 gastex = {
   revision = 69842;
@@ -23467,6 +23479,7 @@ glyphlist = {
   stripPrefix = 0;
   sha512.run = "c050808623d162ffbfba8742c9aee6c92555717eb3ed0a0cfb0e3cd6696c4f6d940aa494582011e6d0becc3c5572ddccac2598ac8d521b58a323768272f9125a";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 gmdoc = {
   revision = 21292;
@@ -24166,6 +24179,7 @@ gustlib = {
   sha512.run = "e752e4b53191a9c5b46d1aa5797d491b98ab2585873e9a9a1471aa89accd898cadc5a9332ab36828b4baa6a3d3d69b311794e1948b788db755dc8f066a68550b";
   sha512.doc = "9c1c0279f18a37b2a500e415364dd4404a7dca8b6e0f85b053db5511826eb401865984ee3471fbe607e4cfa605ab50c08e6c11b166dd629e84d9f07db4af7114";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 gustprog = {
   revision = 54074;
@@ -25567,6 +25581,7 @@ hyphen-afrikaans = {
   ];
   sha512.run = "0f969847994b3b377c752c23f802e8c51b4076efc2d43ad2560a72b83cea3bf0a64d7df18a59afe4289a4547a9f23cf81b0c365a499be85a2467579941fa9700";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-ancientgreek = {
   revision = 58652;
@@ -25595,6 +25610,7 @@ hyphen-ancientgreek = {
   ];
   sha512.run = "3f91560ecf78c5540fd4f5d9890f6aa7a57bcd3a41095985785505b82e40793b91a5da3a01bdc021b11c32db3dd7030a104686b34b496c9094acfb85509cd007";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-arabic = {
   revision = 54568;
@@ -25637,6 +25653,7 @@ hyphen-armenian = {
   sha512.run = "59538414bf5a4701199100fbd9d5247999a36bc28c7c6ef2a28deb9024e01605d48839f00f345c848365853ac3a9f1aab7402f44860532d7a5c099d2f27ee189";
   sha512.source = "d25e6347545e00a809db1dc8e48ef3fe67678b9ec93a1f3619d2a5a3d786d6e411c2e9f905120e3c5d01d9489c0a83035ce8025836249c88ee768bf07b8e2ca7";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-base = {
   revision = 70247;
@@ -25644,6 +25661,7 @@ hyphen-base = {
   stripPrefix = 0;
   sha512.run = "4a3c458a0ed0fc0300adedc233a4a5eb7302952cd507d666682caf74910476534b1bff9c86f6352da0c89d4ef2ee0dfc8e7b6c732a3b649f95659eb410a5651c";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-basque = {
   revision = 58652;
@@ -25689,6 +25707,7 @@ hyphen-belarusian = {
   ];
   sha512.run = "19b9bd10d2357d0cb6ecc9ddb5e46b65b3c0eec1b2917a78311f255c1609bbb86595ce617d331271a72de934ae4001597f4a04d61b3810e34f3b197b21cab193";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-bulgarian = {
   revision = 58685;
@@ -25710,6 +25729,7 @@ hyphen-bulgarian = {
   ];
   sha512.run = "9763e6ece053594b01cd9255a8a3551eb6b86ab082f6f9283664e256c55d43b9513b624774a650d83215d656334751f569496030187c1c78e2fe80f2d10f2f1f";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-catalan = {
   revision = 58609;
@@ -25731,6 +25751,7 @@ hyphen-catalan = {
   ];
   sha512.run = "37189e09ee902f2c5145f30180b51211091b07d7d04125c98f1b7c424ad27f6899424b78cd17c559509076eeeb957b4f268fb4130807e7fafb461174fed8200b";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-chinese = {
   revision = 58652;
@@ -25752,6 +25773,7 @@ hyphen-chinese = {
   ];
   sha512.run = "a78b70095fcfe297e2d85a49108affd5d48451ff4740461eed46d395410a665011614c9a89dff37e9477ee3803de6ebaa68595ac39222f2968a4124355ea7fa7";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-churchslavonic = {
   revision = 58609;
@@ -25773,6 +25795,7 @@ hyphen-churchslavonic = {
   ];
   sha512.run = "c44b3f5fec7b44958336dcfb1a43c5b71fd1715262278863f5fcd74d7ec0cc6f1d572b741256d791e6979f15e4b0fcda8058725e27f17e1deb6e5df5fdb007ab";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-coptic = {
   revision = 58652;
@@ -25794,6 +25817,7 @@ hyphen-coptic = {
   ];
   sha512.run = "fe36adfe900e23f2b0c3e9c3a3d96b608c49bf597222537d355d6a68e2f87f587db78a1921ab1c9a80ea175529e353524c35e99b83ef7f5515ab7c0aacd2f680";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-croatian = {
   revision = 58652;
@@ -25838,6 +25862,7 @@ hyphen-czech = {
   ];
   sha512.run = "f5c8b08c2db716dfa6d36fcf337b4e18372978d04e28ff2c8ed0a0b3866f4bb3efb7b498fedbfde5052fc504b8677ae553c2dce73701e219632d8c5460d7e826";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-danish = {
   revision = 58652;
@@ -25915,6 +25940,7 @@ hyphen-english = {
   ];
   sha512.run = "a305cf89138e4327844d43a7e21773e31ac97a4655e4d58ae9a46dc0df565e432330debf704c37b4ad552561357521eba0b676755544ceb9c4f21ace09d6dd2c";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-esperanto = {
   revision = 58652;
@@ -25936,6 +25962,7 @@ hyphen-esperanto = {
   ];
   sha512.run = "ed2976e9fb3eec5d2f0759348b284129e43bf161db571dd21270335388b8aec57e1b8393bc9b246f8a6e9cde22f93a4cb3c1a03dcadd64fdda3d70b576789050";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-estonian = {
   revision = 58652;
@@ -25957,6 +25984,7 @@ hyphen-estonian = {
   ];
   sha512.run = "0eb91153214aaca8c3b5816f5315f9afdeb7c19521c87c79ea2b35e82217bfb23c8bb774baf810206f4413fc663e441ebe6b4962880ca0dbcda9209d2acce3b8";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-ethiopic = {
   revision = 58652;
@@ -25980,6 +26008,7 @@ hyphen-ethiopic = {
   sha512.run = "a1532603758e7f774acba7c13ee74f0046ff187598ca86b2e93b91da31317f03fdbab5d4d7c0814978fb2ac159bd6e5a48e6e734c19758da21ad0a031844f52b";
   sha512.source = "9d6c8c1b0ce5c40d388937328461336a97fcf1fe780fa6198e029f12ef118d9d98f6eec03ea217743851f0217217d6548298df9336fcf33e6c4c196bbdb9eef0";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-farsi = {
   revision = 54568;
@@ -26054,6 +26083,7 @@ hyphen-french = {
   ];
   sha512.run = "b9d2d05311a90f4caa6c4e8aa8a2e80e9c15fc3552f03f0ac6ec70d386610612715deb6e778247248355a3a209fb2413d6d2aee12f18bc35d5a334870b612507";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-friulan = {
   revision = 58652;
@@ -26075,6 +26105,7 @@ hyphen-friulan = {
   ];
   sha512.run = "d1775a9b6e6b7fa155e44c93271e2ccb41bd1ec143ea0cf624841ad48a123db924dd134e6e60b862a808ad2058ed5b86cb34d98e5728b9dccd3997ba2f06932e";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-galician = {
   revision = 58652;
@@ -26097,6 +26128,7 @@ hyphen-galician = {
   sha512.run = "2d707542f80dc94ad20c0daa776df23b773a5e6ccb261e11db675e1e89f5f303a4f5cd50d97f491cc7ea8b0f3c0d3f6391707812a95d4e72cca3afa7815e566f";
   sha512.source = "b9925168b1f9ae5139ffc3bd34810cc05a27475cfae31e98fd0d7618575fc994ca95d7479506024abec2c33bb20121811244d69c490df18a29d6c93fe02174c6";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-georgian = {
   revision = 58652;
@@ -26118,6 +26150,7 @@ hyphen-georgian = {
   ];
   sha512.run = "edaf041a2f92b0f7dbf28042c81838e8fd781cf9c3ad529c314227c94917ce4e8728ca676f8bd42e2a81bae76b11aabc1e22896e3ef9cd38ca4b718bc58fa0cb";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-german = {
   revision = 59807;
@@ -26156,6 +26189,7 @@ hyphen-german = {
   ];
   sha512.run = "c27389dea67ffd0d45419d484b0c72577b2d5b8234266483add078b970d5d994d41f7cf9a1509ad93efe9489501f986127ea717135c5f57588094393e0d7219e";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-greek = {
   revision = 58652;
@@ -26346,6 +26380,7 @@ hyphen-indic = {
   ];
   sha512.run = "765be1c13ef3445b056b61c24460cc2f18bad038c04541bf4773c7f61c6d26be25d3079b260a1b9623e2f01155ec52eb5bc87b0ea9234e50a5ca24dd8a7a5937";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-indonesian = {
   revision = 58609;
@@ -26367,6 +26402,7 @@ hyphen-indonesian = {
   ];
   sha512.run = "3f04a63010c02d77cb229c90aec9f1079557493958573be9ce992ac5ae3c229f01f9abc0cac785d9340ff48aa169a01f8b327ecb2e255bef57f1fe85d04d1d2a";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-interlingua = {
   revision = 58609;
@@ -26388,6 +26424,7 @@ hyphen-interlingua = {
   ];
   sha512.run = "dfed82ea70f25d452726b5cd03d8e060bddc23cbbc5deebab2ddad93ce6744c38d357327fbe570bf7a1444f62cee0cc422a6c7d066d6693a238d851b4fe46e32";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-irish = {
   revision = 58609;
@@ -26409,6 +26446,7 @@ hyphen-irish = {
   ];
   sha512.run = "478a77c4ab8231a3041c3427075f16c072f58a394eced8ff0cd5da6544f3f2fd65722f33fd8344e18060c96f09bd18b90af71f8508639fc9c59d29d704d9e348";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-italian = {
   revision = 58652;
@@ -26454,6 +26492,7 @@ hyphen-kurmanji = {
   ];
   sha512.run = "e5114da178fc841b1079130c01f8729ac94f0e3592dbd479f44a978ea009fd75b410d6130d9badd6227d115d8f6dad3ed4b553dbfbf4f80be5d1c2adf108e2fa";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-latin = {
   revision = 58652;
@@ -26515,6 +26554,7 @@ hyphen-latvian = {
   ];
   sha512.run = "85aeadb0cb3c5de9ef48057132ccd958d17f014b07b56b9ebe2186a709c4e7646fad260e156718e43ec3eac88681654f88c9b53a6d71fb3eaee934dcb4439ed9";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-lithuanian = {
   revision = 58652;
@@ -26536,6 +26576,7 @@ hyphen-lithuanian = {
   ];
   sha512.run = "7a691e3c55c768b9ea5ef13552dc42025ab613df0a0d5c0d54aad58b63da11a93e59bc53e6a8211d5e054cbea8500846da01e9619bbee723d648e2d369a49d55";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-macedonian = {
   revision = 58652;
@@ -26557,6 +26598,7 @@ hyphen-macedonian = {
   ];
   sha512.run = "f88208291212874df493151581205d1b270b2d4278176c42e11edac9b344b73c2ee859f93b6947e4a6003a00abc4d3753024add9caf84f114c8a0cec72aa8c8d";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-mongolian = {
   revision = 58652;
@@ -26585,6 +26627,7 @@ hyphen-mongolian = {
   ];
   sha512.run = "159562a8feb25918bc422e7dc78a46423c7fff2f3c61016a0162761411999a5555be3c6e36cf967d5034f65c12f4b0834ae0c0423c2f3ab17a65034b1803dc72";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-norwegian = {
   revision = 58609;
@@ -26615,6 +26658,7 @@ hyphen-norwegian = {
   ];
   sha512.run = "8b02e90bfcdf3c6d4bd1966b21e0512069f1749c638d537e9553f68e61e0bc325db8d3b462f45650db4376c7a769c2cde3e0c0601d7de272898a23cd2251c064";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-occitan = {
   revision = 58652;
@@ -26636,6 +26680,7 @@ hyphen-occitan = {
   ];
   sha512.run = "b0743d1f6083dac7a347e22aed19d0c5d76119582e4862557a55b817b17dddaa69a2150f14daf6b08689278dd61b27c1b6ed45df5601dd6327bf185a7a46a5c6";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-piedmontese = {
   revision = 58652;
@@ -26657,6 +26702,7 @@ hyphen-piedmontese = {
   ];
   sha512.run = "fa7fc73edd582ba20b8236507385f0a30f477bb9c79e35fea56aa4020be966b9c4a16a327848dd051fa4cf6e6117ef8a51eb92ed6cb72f6993cb290fa5cd5ca3";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-polish = {
   revision = 58609;
@@ -26703,6 +26749,7 @@ hyphen-portuguese = {
   ];
   sha512.run = "9d9ab3e616522ab9837bb7c7509127f998c442e96f96ee6b6fc0fdc9ac53fd03319d0c0ce28e23a35f1ae0ebb840cdeb19e8ab6444549c33059b28e7b307486e";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-romanian = {
   revision = 58652;
@@ -26724,6 +26771,7 @@ hyphen-romanian = {
   ];
   sha512.run = "124a93a633731dc1b3d6cbf2fc9b8489bf0737911a0c25ea44dbdfffa07c165ba5804dfd7e9cbe0be3b6eceb9fd6e95daefcae2356ee140f644416bbe1b13507";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-romansh = {
   revision = 58652;
@@ -26745,6 +26793,7 @@ hyphen-romansh = {
   ];
   sha512.run = "a69d3881493c70cfd58e3d79ed76ce6f18bbcb43e1683f31270eafeb743b366a3c52c9945ff94db333e88ca18145263ba74002f5e78bb42d7aefa48c66af7955";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-russian = {
   revision = 58609;
@@ -26767,6 +26816,7 @@ hyphen-russian = {
   ];
   sha512.run = "f17852dffbb8f5c337b8316b92c2b0a60a318df491231047d9c0930d55d8b2be3274ec94d0d87085d53e06e89c585d47250f046300bf3890ce751f6f2052d348";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-sanskrit = {
   revision = 58652;
@@ -26789,6 +26839,7 @@ hyphen-sanskrit = {
   sha512.run = "e84b6ca93e922c9c6edf03f4dbec1fae9eef2462379ef2fd0f3508a5048b54819c5ba12e0d76bafe1336666ca74ba95e27f63224fa048068bc515f3bc41f6eba";
   sha512.doc = "95c6ae15687118ffc9019c8634347a602e6590b4a1d18bc060e57fe548a81f097070322975be1f62fa2685c5affff7f31b4854b0ec941bbcb9377ecf16986cea";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-serbian = {
   revision = 58609;
@@ -26842,6 +26893,7 @@ hyphen-slovak = {
   ];
   sha512.run = "a0786980e0cda7029a72075023520acdc998b83226e85deb0b8186ee4293560321517d507f74fbe68f1d68a16cd8af67aae68baead9176f9cc687bcc7d0a72e1";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-slovenian = {
   revision = 58652;
@@ -26864,6 +26916,7 @@ hyphen-slovenian = {
   ];
   sha512.run = "a605c9149ae452df8b2c25aa0f6bcdde53150e4485147a065f1f56c9740c3544c5c7f9c6049aea913916a62aabaf40777cf6f0f76a858e485c0bd09826a6ef5b";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-spanish = {
   revision = 58652;
@@ -26911,6 +26964,7 @@ hyphen-swedish = {
   ];
   sha512.run = "5f993ae6b22eadb87b6a1839bfa7d78a0dccc1107c5afbec8c248ed001018da38bb179e29f2430cffa90283221b20c5475346a8d5566edf16152266257f2a37d";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-thai = {
   revision = 58652;
@@ -26932,6 +26986,7 @@ hyphen-thai = {
   ];
   sha512.run = "8336eee03250859ab4328ad3c1fe437d2af688ef56b43be49c45838965ffe033befa84cdf600e9f48cdf60cbbfbff44450c830bd4c34556f680c5096ed3aecc4";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-turkish = {
   revision = 58652;
@@ -26978,6 +27033,7 @@ hyphen-turkmen = {
   sha512.run = "c984bb7f09c5816c36a7a790f16df1750ee90f36e2130994ecd1db63f26afb650245985699a80da9b4d7004ad67106771d8c7b79262438369aee3f52fd8374cf";
   sha512.source = "a496f681db0b4b85d82ec1dd60c057f63b6d1c1b52d391e7bee98d3d6e1fb596701c91f2ca400d0df13b96ec7a43d275646b7d2874fe1e4efc9d9b2b47f6cc5d";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-ukrainian = {
   revision = 58652;
@@ -27000,6 +27056,7 @@ hyphen-ukrainian = {
   ];
   sha512.run = "05a9111b358c659159c6edfd38b9ce3d78febd794cc82968dc3e2acdc3612786304721fbd07f00f0a8278f4c2e46a1bfad821b5da45e60546d6acb5bf9068d08";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-uppersorbian = {
   revision = 58609;
@@ -27021,6 +27078,7 @@ hyphen-uppersorbian = {
   ];
   sha512.run = "b2cb1bcd953ffabbd3f5acd8c72e9c60415fd300004de56ee446fc77d381aac1db65d613a2f591d3d0e45f2a12ff5340457ae3061b4c77de502923932383bdcb";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphen-welsh = {
   revision = 58652;
@@ -27042,6 +27100,7 @@ hyphen-welsh = {
   ];
   sha512.run = "12a23e0b9d00eb4381e3c97ecbb449faf5a73b755a17fc0301f1cbad5d0babb370aeec16dcdd316cefb56e142873abaa685288b1a1d3c7dcb76a07a9ef127ac6";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 hyphenat = {
   revision = 15878;
@@ -28507,6 +28566,7 @@ jmn = {
   stripPrefix = 0;
   sha512.run = "2e250c3f115911c56f9b8d46d358fdef289c624a5b24c9b4213bbf7818bf42c7b778df55d4bf181bce115b388915cedc90ef7cfa99ee6ad8dd621e7853fc7c29";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 jmsdelim = {
   revision = 62630;
@@ -29106,6 +29166,7 @@ kluwer = {
   sha512.doc = "0908a60833ebab53fda54708cb332f0b3e2ed6c071daa1b231570c6dca57b09b6c9e7e52afb606300b04f9c42794d6d6b7c2387ab35fdebae0ef4d346ca068e4";
   sha512.source = "12f20e51c0c7668761c2894ac6559f16f853c4d255331db36d9d50e21ac92103828d661d2df8358de24c8403f7a0292866ed4edd5c64e54e555e979475bb5adf";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 knitting = {
   revision = 50782;
@@ -29702,6 +29763,7 @@ lambda = {
   stripPrefix = 0;
   sha512.run = "54da97daf172e3dae434e75425b80d1c617ddc9991f6ee804cd812e2c4bd70b49eb1a01318e243c10998870877d4f76e084b5ef0b0eaa89afa66f77a124a7c02";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 lambda-lists = {
   revision = 31402;
@@ -30361,6 +30423,7 @@ latexconfig = {
   stripPrefix = 0;
   sha512.run = "22e233cad5742691da573249b3f9cd4ea0c6ccf4e31a757837d710ca863e0cccd089106e523e40fb541255f3795d963273ccdf70211f19ff3caecb30d7fefcbe";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 latexcourse-rug = {
   revision = 39026;
@@ -34558,6 +34621,7 @@ mflua = {
   scriptExts = [
     "lua"
   ];
+  hasCatalogue = false;
 };
 mflua.binfiles = [
   "mflua"
@@ -35664,6 +35728,7 @@ mptopdf = {
   sha512.doc = "46b4dbe5a903601078da34238dc449ad932dbc44fdbb6df33b53554fbbe8d47307ba99e971ab197e468a8689d731f989c02097ca2b8ab07c575ec05e2866e81a";
   hasManpages = true;
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 mptopdf.binfiles = [
   "mptopdf"
@@ -37022,6 +37087,7 @@ norasi-c90 = {
   sha512.run = "5f65927546348815b07c93003a2b0922403d274bfa3d1665d4649c9dbc737df924958c2fd61c1d06cd5e7c1862aff392c8d1e9d827f4ae79e70d9b76467f651d";
   sha512.source = "8fb30cc3a1e762ec15c813fff0191b08b64a0d259dbdd21a9edcf70c6eb1b327cff5ef3f48b9dba0b7d99d1ec31b3accef65deca7285e27790261ca659bd525d";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 normalcolor = {
   revision = 40125;
@@ -37978,6 +38044,7 @@ otibet = {
   sha512.doc = "96f9d64c8f668f67afe20dad97d1cd3cfec19df3300204831fbfe0d245c1e15d8d0cea48bb94fb002cfa18db45d3ade730848908b0d77b867fff7557b0fb826f";
   sha512.source = "4b51b49e3d3a802a3a19aea604a63f1e9503f7d9d86c81200dc5e2f2051b06e184add9292321f4895905a07595de6771eeda2463ae0c1b096a98f2d2fd210721";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 oubraces = {
   revision = 21833;
@@ -39123,6 +39190,7 @@ pdfwin = {
   sha512.run = "1064e81793884565568f6bde33072dc007c9b9a07c010be602111ea4429ccb803c18a3af13c85bc1367279624266063756bc59c72e6190e70090eadc8857b8b1";
   sha512.doc = "5055cfb0e2cf0e1cc105a43fb82c05e133863cd22278792de5aa931afd84afe7cc3b35566a399dba97645da4495d16e47d723155991ecf1bb3e13a892f230787";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 pdfx = {
   revision = 71681;
@@ -42829,6 +42897,7 @@ qpxqtx = {
   sha512.run = "7387592a338e7ba10942e4ed96364e36ca325040bff02cd69bf0f98d471775d38bd63e54bad494f64874e2fd0462762595c5796d7453aa6909fccc2d9d6bd27c";
   sha512.doc = "6b6fc20f5ec1269d318813b1ad34020e2b5341ed8891c11d2eda6b84884b3782e992dd9dde16d14b2030f2b57e1146fb6da6e761a35b12a3d88e8d865285668d";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 qrbill = {
   revision = 67724;
@@ -49201,6 +49270,7 @@ texlive-msg-translations = {
   shortdesc = "translations of the TeX Live installer and TeX Live Manager";
   sha512.run = "98ed0f6d958972c9b85a346f603b79d595a4aebc452f356ff0dfaa9f6009ce30f19f312db30e9523a380c864b7913f393c2ff9cd794463f3f99ea79b14c82c33";
   hasTlpkg = true;
+  hasCatalogue = false;
 };
 texlive-pl = {
   revision = 66576;
@@ -49236,6 +49306,7 @@ texlive-scripts = {
     "lua"
     "tcl"
   ];
+  hasCatalogue = false;
 };
 texlive-scripts-extra = {
   revision = 71746;
@@ -49244,6 +49315,7 @@ texlive-scripts-extra = {
   sha512.doc = "5f2a1802f99e067d4633e750a6d2a9819428ecaa24b39acafb09aba820feaa963f64ebd841f141a4d33bb0398b531b25dcfb0f5e4d83174860b373815dfd339b";
   hasManpages = true;
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 texlive-scripts-extra.binfiles = [
   "allcm"
@@ -49304,6 +49376,7 @@ texlive-zh-cn = {
   hasManpages = true;
   hasRunfiles = true;
   hasTlpkg = true;
+  hasCatalogue = false;
 };
 "texlive.infra".binfiles = [
   "mktexlsr"
@@ -51058,6 +51131,7 @@ tlshell = {
   scriptExts = [
     "tcl"
   ];
+  hasCatalogue = false;
 };
 tlshell.binfiles = [
   "tlshell"
@@ -51628,6 +51702,7 @@ ttfutils = {
   sha512.doc = "cf00842b5684eafd3189d7debd4d8689b32fe905062e55b30b80675be0604ec290b68e130043840b78b6d4887822bc6cc33ca4af69a4091a346b63f9e8d4a82d";
   hasManpages = true;
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 ttfutils.binfiles = [
   "ttf2afm"
@@ -54645,6 +54720,7 @@ xetexconfig = {
   stripPrefix = 0;
   sha512.run = "62b130d16ac01845df5acb1a10e487408208b0c4369d58892a83a42609b3dc92589195540154d1e07a9cb528e8e4ca65009dfef236efd53b9cfbce0a942c5b01";
   hasRunfiles = true;
+  hasCatalogue = false;
 };
 xetexfontinfo = {
   revision = 15878;
