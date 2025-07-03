From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ruby-packages: Convert to sri hash
Date: Thu, 03 Jul 2025 16:01:02 +0000
Message-ID: <422131.patch.24cfe9b6d39b@nixpkgs.nixlore.dev>
In-Reply-To: <422131@nixpkgs.nixlore.dev>
References: <422131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422131/commits/24cfe9b6d39bba75127aa0ce7e15b694db7e0cef
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem/default.nix |   4 +-
 pkgs/top-level/ruby-packages.nix              | 836 +++++++++---------
 2 files changed, 420 insertions(+), 420 deletions(-)

diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
index 2f677f860f87..99e5d6cd9b63 100644
--- a/pkgs/development/ruby-modules/gem/default.nix
+++ b/pkgs/development/ruby-modules/gem/default.nix
@@ -76,14 +76,14 @@ lib.makeOverridable (
             urls = map (remote: "${remote}/gems/${gemName}-${suffix}.gem") (
               attrs.source.remotes or [ "https://rubygems.org" ]
             );
-            inherit (attrs.source) sha256;
+            inherit (attrs.source) hash;
           }
         else if type == "git" then
           fetchgit {
             inherit (attrs.source)
               url
               rev
-              sha256
+              hash
               fetchSubmodules
               ;
           }
diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index 72ba8368d1bd..8fe4fec3c57a 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -11,7 +11,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1d7z3fqanmzr6d99idvm2qj6lil2pxn5haxz7kb6f1x8fm88hfsv";
+      hash = "sha256-WzuIUHWoB2fWPL8rWGy/gkZqJBZ1t5hSM/lXq7Ab/7Q=";
       type = "gem";
     };
     version = "7.2.2.1";
@@ -29,7 +29,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "098f12d19q64d0svzgz73w23mv2y3zmccryybp3hfi8gab14fsl9";
+      hash = "sha256-iWpHwlIPRQfHXd5nxuofXuw6BB/nv781aMTgFJoIDiU=";
       type = "gem";
     };
     version = "7.2.2.1";
@@ -47,7 +47,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "07xjqxmwif57wxz28ch10c3c2261ydv1x56vsiidg2icqciyaamh";
+      hash = "sha256-sCrlI8Msitdi1NuUHnbzwQjBBgMBMiR+56e4yGvHsh8=";
       type = "gem";
     };
     version = "7.2.2.1";
@@ -69,7 +69,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0d7pq6fsf041fvskzmqm12xcgk5m9d5fa6kbs1lsbmfbgc51dchp";
+      hash = "sha256-F7IWCnvL1aVp0Gsa5UpLtczHuggV1z/1doEAp53B9zQ=";
       type = "gem";
     };
     version = "7.2.2.1";
@@ -87,7 +87,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1mphlcvnfba3gd1sydcrr2i7brfwlcbxjmwjpybvcx363bjcwsgk";
+      hash = "sha256-82nO5BpmdLaXv5JX2Rej3OV1osiZNa9De0MtZzej8NY=";
       type = "gem";
     };
     version = "7.2.2.1";
@@ -104,7 +104,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "19arngl1nshasvbh90gzc23z1vpid2xzg3043grbmcfqyc68iz39";
+      hash = "sha256-afyIDPPYsbryGwSM97to8e7wh2D/gQTX1gpqG+izWaU=";
       type = "gem";
     };
     version = "7.2.2.1";
@@ -118,7 +118,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0nryqb19i3frxhanykf6lmrw0rb09863z114gi7sm55kff2mmygj";
+      hash = "sha256-8vlahXOzlKpPfCSEPwxKYGXAc6XGTW8V7NmNmMLCPls=";
       type = "gem";
     };
     version = "7.2.2.1";
@@ -129,7 +129,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1bzxvccj8349slymls7navb5y14anglkkasphcd6gi72kqgqd643";
+      hash = "sha256-g5iGH57ixGcag1erOemzigRf1lb2aFo91YkMJBnb/a8=";
       type = "gem";
     };
     version = "7.2.2.1";
@@ -144,7 +144,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1fgscw775wj4l7f5pj274a984paz23zy0111giqkhl9dqdqiz8vr";
+      hash = "sha256-eaMfccMtUThxfCEE4P8QX12CkiJHyFvcoUTycg5n+rk=";
       type = "gem";
     };
     version = "7.2.2.1";
@@ -161,7 +161,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0psjqn03irbfk79x57ylaaaj83pqqcwy8b4mwrp6bmnljkzkbv5l";
+      hash = "sha256-tOw1/5TU1mVu5pUs5DnD+A4klVLUn9LTmW7lOIDFUl8=";
       type = "gem";
     };
     version = "7.2.2.1";
@@ -184,7 +184,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1xa7hr4gp2p86ly6n1j2skyx8pfg6yi621kmnh7zhxr9m7wcnaw4";
+      hash = "sha256-hCvL+Kkpd/gPtHUGYaI3z13U/dRCBms8NeiK+0iGR/U=";
       type = "gem";
     };
     version = "7.2.2.1";
@@ -195,7 +195,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0cl2qpvwiffym62z991ynks7imsm87qmgxf0yfsmlwzkgi9qcaa6";
+      hash = "sha256-RimGU3zzc1q188D1V/FBVdd49LQ+pPSFqd65yPfFgjI=";
       type = "gem";
     };
     version = "2.8.7";
@@ -209,7 +209,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ly8zsgvih540xmxr098hsngv61cf119wf28q5hbvi1f7kgwvh96";
+      hash = "sha256-JsHN3zwuxL1gwUg4nkJwLJj9rIYogdxrB6TAuJ/+yFM=";
       type = "gem";
     };
     version = "1.27.5";
@@ -219,7 +219,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14ims9zfal4gs2wpx2m5rd8zsrl2k794d359shkrsgg3fhr2a22l";
+      hash = "sha256-VAglMnTjPZ0n1KmMRtKZgmb9Uculin650I9Q5X7SNZI=";
       type = "gem";
     };
     version = "1.5.0";
@@ -229,7 +229,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "10yknjyn0728gjn6b5syynvrvrwm66bhssbxq8mkhshxghaiailm";
+      hash = "sha256-lUYVFXwdajgrwn1pDZcxleedt/Vel2WsfEgcYL2004M=";
       type = "gem";
     };
     version = "2.4.3";
@@ -240,7 +240,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0x8w98m2i2ywq3pb72rdmvmnbffnjg7fm1y99b4cb556mfvfvkr2";
+      hash = "sha256-Is/ttqumlMXISsmH6s6T1rll664ti7PuwNyLKCpKHHU=";
       type = "gem";
     };
     version = "4.2.9";
@@ -250,7 +250,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "17vq6sjyswr5jfzwdccw748kgph6bdw30bakwnn6p8sl4hpv4hvx";
+      hash = "sha256-fUOyLyRUo2us5VMtMHhbBt43ETmcsca/kyVz7aU2eJ8=";
       type = "gem";
     };
     version = "0.1.3";
@@ -260,7 +260,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0vkq6c8y2jvaw03ynds5vjzl1v9wg608cimkd3bidzxc0jvk56z9";
+      hash = "sha256-6ZsytwSs/xbXaLNGhoB5PO1Av9xFN+sH4GpL4REzeG4=";
       type = "gem";
     };
     version = "1.9.2";
@@ -270,7 +270,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0xbzzjrgah0f8ifgd449kak2vyf30micpz6x2g82aipfv7ypsb4i";
+      hash = "sha256-kSx9/dnuRiXQE938y2IFw/ktppqJkPZcRA5A9bL8f3U=";
       type = "gem";
     };
     version = "1.2.0";
@@ -280,7 +280,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1f06gdj77bmwzc1k5iragl1595hbn67yc7sqvs56ca8plrr2vmai";
+      hash = "sha256-UdUtcqYXKWaK3lgf5o+xC5ZUAn0qxzID+7yuc2R7Brg=";
       type = "gem";
     };
     version = "1.2.0";
@@ -290,7 +290,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "01qml0yilb9basf7is2614skjp8384h2pycfx86cr8023arfj98g";
+      hash = "sha256-DyXpshoCoMwM6o75KyBBA105NQlG6HicVistGj2gFQc=";
       type = "gem";
     };
     version = "0.2.0";
@@ -300,7 +300,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jl71qcgamm96dzyqk695j24qszhcc7liw74qc83fpjljp2gh4hg";
+      hash = "sha256-DxL4xJVUXjcQw+TwSA9j8GtMhCzJTOx/M6lW9RgOh0o=";
       type = "gem";
     };
     version = "0.4.0";
@@ -310,7 +310,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1k6qzammv9r6b2cw3siasaik18i6wjc5m0gw5nfdc6jj64h79z1g";
+      hash = "sha256-L/x0IDFSGtacLfyBWpjkJqIwo9Iq6sGZWCanXav62Mw=";
       type = "gem";
     };
     version = "3.1.9";
@@ -320,7 +320,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0n4ymlgik3xcg94h52dzmh583ss40rl3sn0kni63v56sq8g6l62k";
+      hash = "sha256-UxhqHsLalD1MtBNYPWgGROuBCqy/iQJJeqyPGR+tnlg=";
       type = "gem";
     };
     version = "2.5.1";
@@ -330,7 +330,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0pw3r2lyagsxkm71bf44v5b74f7l9r7di22brbyji9fwz791hya9";
+      hash = "sha256-SXkY0vncpSj9ykuI2E5O9DhyVtmEuBVOnV0/5anIg18=";
       type = "gem";
     };
     version = "3.3.0";
@@ -340,7 +340,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "07hsr9zzl2mvf5gk65va4smdizlk9rsiz8wwxik0p96cj79518fl";
+      hash = "sha256-1KFQ0pHMpAtm7JyjH3VOk/7YqiZqFzNfcbsK+n/KGh4=";
       type = "gem";
     };
     version = "12.0.0";
@@ -355,7 +355,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02rd8zfzkq4nfv84y6jqmplc3ysygwladsnw1hfl44pgk9ync1ws";
+      hash = "sha256-mgdmfZrvEkIdDNzqpih/XvvB6K1YGk/Qdpbg+d1HLQs=";
       type = "gem";
     };
     version = "1.18.4";
@@ -369,7 +369,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0xmp41l5d2344ll3vy5dvmbs0pmsyxrpcrgvg745n8982b0rkxv5";
+      hash = "sha256-ZfeZwRIoIVvIeftldnP3ul6gV92t+D0oJWSIVmggt3Y=";
       type = "gem";
     };
     version = "4.2.9";
@@ -383,7 +383,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1q2a5x97pgnld0b8yziblp9fqkjyib4gfwv9gcyynyhswqwsldpf";
+      hash = "sha256-7jaqOeYaeus9e2lz98iKXk7s0qUrfo8WaNS+e1IvSuA=";
       type = "gem";
     };
     version = "2.1.532";
@@ -393,7 +393,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1706p6p0a8adyvd943af2a3093xakvislgffw3v9dvp7j07dyk5a";
+      hash = "sha256-qkzfDpDn7pb24M49quOeqo8EhhJODZLa9k0hBa65Bpw=";
       type = "gem";
     };
     version = "1.0.0";
@@ -410,7 +410,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dp89j7q4zllfn9yn5z0ld2v0sd8s6c9jkcbr6w1n0cy04lf2miw";
+      hash = "sha256-PFbhKAGeARu4yYtNmZjRqGmwRaPgF+uTdZR+go9M6DY=";
       type = "gem";
     };
     version = "4.0.9";
@@ -429,7 +429,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1la4h74fxbx0dlb7mh3mkyh0vns25l3q87221vm7fg9pcx9qfy91";
+      hash = "sha256-IXmHU2c3PXfqDkIchActQtsNoJ91wHoWbaCv7siBRNE=";
       type = "gem";
     };
     version = "4.28.0";
@@ -444,7 +444,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0k1w5i4lb1z941m7ds858nly33f3iv12wvr1zav5x3fa99hj2my4";
+      hash = "sha256-xFchYUrKjV62+iFvLsKOw43hqUUF6XZqIOmHRUksPEw=";
       type = "gem";
     };
     version = "3.0.7";
@@ -454,7 +454,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1c1dws56r7p8y363dhyikg7205z59a3bn4amnv2y488rrq8qm7ml";
+      hash = "sha256-tJ6KEc4ZIeLFtlURu4ZK5RcgzpvRwzbM8OiebIrmLbA=";
       type = "gem";
     };
     version = "0.7.9";
@@ -465,7 +465,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1v5nalaarxnfdm6rxb7q6fmc6nx097jd630ax6h9ch7xw95li3cs";
+      hash = "sha256-mo1IS+L9QJag6QoM0+RJoFvDqjP4rJ5Nbc72rBRVtuw=";
       type = "gem";
     };
     version = "5.1.0";
@@ -475,7 +475,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0bpqhc0kqjp1bh9b7ffc395l9gfls0337rrhmab4v46ykl45qg3d";
+      hash = "sha256-bTxcCJ3ekE2WqjDnMwbQ1L1ESxrMubMSXOFKPAGD+C4=";
       type = "gem";
     };
     version = "1.1.0";
@@ -485,7 +485,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "08m0syh06bhx8dqn560ivjg96l5cs5s3l9jh2szsnlcdcyl9jsjg";
+      hash = "sha256-T2qZqGeNUau/FlAmOnTRrFCTntwRmGJxQx0uA6DXoCI=";
       type = "gem";
     };
     version = "1.3.2";
@@ -495,7 +495,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16n57vzkhsyjsmkb46n6pk4drcfvpy1mg3j4an9k21akr67qadmp";
+      hash = "sha256-tzaFj8lTBTGTVUSOV4O/27HcyLzGGrJm1dJrOP8+xZo=";
       type = "gem";
     };
     version = "3.7.0";
@@ -524,7 +524,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0phyvpx78jlrpvldbxjmzq92mfx6l66va2fz2s5xpwrdydhciw8g";
+      hash = "sha256-D/HIYPMt89uLFt8JtY2hprsqEv5V9tXovplKdPrdHl4=";
       type = "gem";
     };
     version = "1.16.2";
@@ -539,7 +539,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "04gaijs4djjkynan06wyaxxz48db0czzfrhh95jn3r201k2ypa7k";
+      hash = "sha256-86jrxQxA5GFlSRBm9z8DqyHye1eeG2CV9VPKRrSM6hE=";
       type = "gem";
     };
     version = "1.3.0";
@@ -549,7 +549,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qxwlsqwg6wa2aa3acf4jvgi3vpxlpdj8qq35jyhkyl16n4hrr1b";
+      hash = "sha256-K+QMiTWB+gm9LANjJNul/e4R35bEMTWUEoqbx7GmvOM=";
       type = "gem";
     };
     version = "1.1.1";
@@ -560,7 +560,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1mq9mcw3xnf2nqkmcjg874sx422dbmfa99vhw31c9jb0cd4j3m9p";
+      hash = "sha256-N9UhSWNgycTC4HCnpFxdTQjSNTnoSVYntsLZPjirCdc=";
       type = "gem";
     };
     version = "0.1.5";
@@ -570,7 +570,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16zy8xl94clblxivlcrw2jf3dnvmwlr6jni6kz74rnc8wj42sf1w";
+      hash = "sha256-PDgtiOSI2UzOnyZaaTLldds2nBQ8M7pjp4sykmhH/ps=";
       type = "gem";
     };
     version = "0.0.1";
@@ -580,7 +580,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0syya8l1kz36069y7cx4f37aihpmbm4yd5wvifs3j8qzz8bpxpfi";
+      hash = "sha256-0d1+F/ofIzm0i5uX5kld9cKoznCks+OTAWb8GShS3ms=";
       type = "gem";
     };
     version = "0.0.3";
@@ -601,7 +601,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ay1dwjg79rfa6mbfyy96in0k364dgn7s8ps6v7n07k9432bbcab";
+      hash = "sha256-S7G1xCBpHmDPNvoifexrxIwJbDTJe7eqUS6n8yRvwSs=";
       type = "gem";
     };
     version = "1.16.2";
@@ -615,7 +615,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1zaid3awk470igr5yilx1wvj1jnh88fbjl11hp93a4qic7j3i6ca";
+      hash = "sha256-ipk45GEREzXShSFQuRxC0MogNw+dRl/yi+CQydVoUf0=";
       type = "gem";
     };
     version = "0.0.6";
@@ -625,7 +625,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "18pnng0lv5z6kpp8hnki0agdxx979iq6hxkfkglsyqzmir22lz2i";
+      hash = "sha256-UXwqRI71Y6/pm252aHBMJ/XengJxWojuneaXTcGz9qI=";
       type = "gem";
     };
     version = "1.0.5";
@@ -636,7 +636,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "10ssv98af44698kp4w0wfdrc7x3ccf2w9dhcva6i7hwlffjvcsz3";
+      hash = "sha256-42u2pXOUwxON2gy2xIVjbPTDcnMccHInSoYQp1DaWoM=";
       type = "gem";
     };
     version = "1.3.0";
@@ -646,7 +646,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qnhl54z0dqyn0sk7rgn3vwmfax0yr3sk2r464h888d2qjxz6v7j";
+      hash = "sha256-8mzzu8SiIYQgMSSLqUf2oCtX+R725TM1sB438Emh0OI=";
       type = "gem";
     };
     version = "0.0.12";
@@ -656,7 +656,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0csgcp2kkmciavnic1yrb8z405dg4lqkzdlw2zscahvggpwr0j2p";
+      hash = "sha256-V0iQ+X1vQ8X0F5y2PzElrxVAPlrZBxbtVpHVOcVlTzM=";
       type = "gem";
     };
     version = "0.2.0";
@@ -666,7 +666,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ldnwwsx44i2xsdmsmyz9xrar19lfy5s5xslvral1p3674dvwvmv";
+      hash = "sha256-u26+Gzlm3EBV3lT3oot3NIWsck/fV12b7iIS0jXnttE=";
       type = "gem";
     };
     version = "2.1";
@@ -676,7 +676,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "19shjj4kj9rqg1a3pax568q0w9rkq8jcba2mycvq0szbv7bw6pgl";
+      hash = "sha256-9F3D19nra4A381WoxSTCMycOMDKlqztUeDgnOYmUUKc=";
       type = "gem";
     };
     version = "1.0.0";
@@ -686,7 +686,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jhgg3amman51hvk0x7h1xqqdb71kfmbzfziaip6fxkl7sjr43ix";
+      hash = "sha256-PQ6SpT50dmduVPG7v6qb4ayGcQ/wdDA3DMWqWtV4D0o=";
       type = "gem";
     };
     version = "2019.09.17.15";
@@ -697,7 +697,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0216rwc4r0z0a1gvckphn7x9qk7zn00ivc49kv0hgafmrmaf2wy3";
+      hash = "sha256-w3PhVM3VqQfBnomwHQGw/0yc+rHwTrZfUOCDTBjPJgg=";
       type = "gem";
     };
     version = "2.2.5";
@@ -707,7 +707,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1cmyrj92d781pkq1b6qbvpmxvfx8k3l36cdqsi46w55icjm1jqbw";
+      hash = "sha256-fGEZqmSxFG5I1LgxM+iYqLvd690LmxXwvAGdJpLMvrI=";
       type = "gem";
     };
     version = "1.0.1";
@@ -721,7 +721,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1zycjq1i3kqzpixngm1jp66r075yrb54qcd0xxxa8rmxngimqhff";
+      hash = "sha256-zkFc47O9ZqR676AxTMrKvhyQjbky1Gd7vB/PEQOWzP8=";
       type = "gem";
     };
     version = "2.3.1";
@@ -731,7 +731,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1z9x1cqrz4zc6yd08clawi8gg7ip8vbhkh9lkrdkzw7i6lqyrp0j";
+      hash = "sha256-EtzsMTXx8D9bnjTBCddGN573UOSKMgSaN+yTnzELPf0=";
       type = "gem";
     };
     version = "0.0.8";
@@ -742,7 +742,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16na82sfyc8801qs1n22nwq486s4j7yj6rj7fcp8cbxmj371fpbj";
+      hash = "sha256-cl0XzpC1L4Yuc0dmI/2RRBtEMLdC2KBxAAgx77RAypo=";
       type = "gem";
     };
     version = "1.0.0";
@@ -752,7 +752,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "12amy0nknv09bvzix8bkmcjn996c50c4ms20v2dl7v8rcw73n4qv";
+      hash = "sha256-GxM7DmcZ7UOb2EDoShgozKRkJatzoR7/XglsOy3wVYk=";
       type = "gem";
     };
     version = "1.0.1";
@@ -763,7 +763,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03dqcz9pks7mbzq3zkfm2rzbjwkcwp8z3rip60d4pqs8b2bb61bg";
+      hash = "sha256-bwWzllhI40saMDfm8dHlbHK5fhbVzT/wX/XoedNnuA0=";
       type = "gem";
     };
     version = "0.0.6";
@@ -777,7 +777,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0cgdx7z9psxxrsa13fk7qc9i6jskrwcafhrdz94avzia2y6dlnsz";
+      hash = "sha256-X1vajBcq/q1I+i1DpxjPU0sTE8NnuhGUzr3rm/7p7TE=";
       type = "gem";
     };
     version = "1.6.0";
@@ -787,7 +787,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1znyp625rql37ivb5rk9fk9564cmax8icxfr041ysivpdrn98nql";
+      hash = "sha256-FFuUbG53R+0DAdl1FlFXlRFT0nRp5rJ2PIPiXIS53v4=";
       type = "gem";
     };
     version = "1.2.0";
@@ -797,7 +797,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0a7hbc5j0p507cyd9a0rd2mf2d525ia3gcnx7bdspxqnhl0a43bf";
+      hash = "sha256-bg2iAIUW96vbOt2yN1QsojThqmgZqNQ8O6BcIAtb8Cg=";
       type = "gem";
     };
     version = "0.1.2";
@@ -808,7 +808,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0nqvywrbfxiagip2vl9kj71h39g4idq1lshkxl5bqh1hq57g4k9q";
+      hash = "sha256-OE3yTsEwQLwK7RNqGnCL5KUBw5Ez0S1ufCp2tzL3G1s=";
       type = "gem";
     };
     version = "0.2.0";
@@ -818,7 +818,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03n8gqzxnbkvfz875cdci4gdfc6pbdv1vjw8sy6m75l26ykimbav";
+      hash = "sha256-W60apzeCllON14jLHXZb1zDXHomssXLQd3su2z9+yA4=";
       type = "gem";
     };
     version = "0.6.0";
@@ -828,7 +828,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03gr4r0aa9mrj8i27dd6l87jzq78sid3jbywmkazg3yrq6y38i21";
+      hash = "sha256-QUQ0vMHZj/fVrNwvOVrU6OAvD6KmtSMikrkmpUAm+Q0=";
       type = "gem";
     };
     version = "0.0.1";
@@ -838,7 +838,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jvxqxzply1lwp7ysn94zjhh57vc14mcshw1ygw14ib8lhc00lyw";
+      hash = "sha256-3FMAGKRoRRL484FDzSoJbJ8CofwkWe3P5TR4en/HfUs=";
       type = "gem";
     };
     version = "1.1.3";
@@ -852,7 +852,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0rc7scyk7mnpfxqv5yy4y5q1hx3i7q3ahplcp4bq2g5r24g2izl2";
+      hash = "sha256-gv4oHhG5PIEXuYxeqAY+cXQYcPHE+7Jxd9fWMz3Th2U=";
       type = "gem";
     };
     version = "2.4.1";
@@ -862,7 +862,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1907v9q1zcqmmyqzhzych5l7qifgls2rlbnbhy5vzyr7i7yicaz1";
+      hash = "sha256-4SsW/Ykn+7+Lh8sumoWmz0V8aIHMf/ixrxWzH3DaB6Q=";
       type = "gem";
     };
     version = "1.12.2";
@@ -872,7 +872,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0f7wvpam948cglrciyqd798gdc6z3cfijciavd0dfixgaypmvy72";
+      hash = "sha256-4vhdr1evR9dA2yoyGR0b37D2UDoN+8gyfQyRVNXd/Dg=";
       type = "gem";
     };
     version = "1.1.0";
@@ -882,7 +882,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jlbqa9q4mvrm73aw9mxh23ygzbjiqwisl32d8szfb5fxvbjng5i";
+      hash = "sha256-sTwr1+6uLPc1amJQHTmOcv3nh4C9Jq7GqXlXgpPCi0o=";
       type = "gem";
     };
     version = "3.1.2";
@@ -892,7 +892,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1gyjwd7in1nlf8zai2fxazxi8cy6xjzswdcjway520blb39ka7cx";
+      hash = "sha256-nR0101h0AVG84pI1rr/sxjMU+1fdiag+ctQGG0/j0r8=";
       type = "gem";
     };
     version = "0.23.11";
@@ -902,7 +902,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ipbrgvf0pp6zxdk5ascp6i29aybz2bx9wdrlchjmpx6mhvkwfw1";
+      hash = "sha256-gTs+N6ym3yoho7nx1Jf4y6skorlMqzJb/+Ze4PbL68Y=";
       type = "gem";
     };
     version = "1.3.5";
@@ -912,7 +912,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1z7bag6zb2vwi7wp2bkdkmk7swkj6zfnbsnc949qq0wfsgw94fr3";
+      hash = "sha256-IzuS+NOOA4wTSczqZd03cnJ9Zp1tLnH5iXyL9c1T6/w=";
       type = "gem";
     };
     version = "2.5.0";
@@ -922,7 +922,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1px0zlnlkwwp9prdkm2lamgy412y009646n2cgsa1xxsqk7nmc8i";
+      hash = "sha256-EbFqz8S696D0Y8IaYhIAXgTiX1VU1NnyTZfzSS39oN8=";
       type = "gem";
     };
     version = "0.3.4";
@@ -933,7 +933,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "154g3l1flndm5pvnhjnrn47ndnsxvfm8y1kv4zhnwiys28pv40nb";
+      hash = "sha256-ywKyLxLaR27hJ3sGj6rbXdtmD7HZSmj3LbVZ6gIdj5Q=";
       type = "gem";
     };
     version = "4.0.4";
@@ -943,7 +943,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0pfl5c0pyqaparxaqxi6s4gfl21bdldwiawrc0aknyvflli60lfw";
+      hash = "sha256-3FFgIqVuezsVYJmryBttKwjqHtEmdqx6VldhfwEr1F0=";
       type = "gem";
     };
     version = "1.0.6";
@@ -953,7 +953,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1kfqg0m6vqs6c67296f10cr07im5mffj90k2b5dsm51liidcsvp9";
+      hash = "sha256-6W7NWow0lKpbWWKCJJ2rpcYDMgPBmSSOYUbjbSp42M0=";
       type = "gem";
     };
     version = "3.3.4";
@@ -963,7 +963,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03gb7yqfg3p11v0zaibwkcd9klr2dbvjhxc2hvhkq41n915bgr87";
+      hash = "sha256-B+W3Skg2EDzhhoJ1KPdqItOZGpt8RfXBDuGO57A/6w0=";
       type = "gem";
     };
     version = "1.0.9";
@@ -973,7 +973,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1kqa83ycvyly3b447g774syqwyblm7pp0a0y5z3528gr5sdjzkip";
+      hash = "sha256-N84vmy75IVHGLx4ocO+pdHmOvSbnvEPIGp76zfxACs8=";
       type = "gem";
     };
     version = "1.5.0";
@@ -983,7 +983,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "07cszb0zl8mqmwhc8a2yfg36vi6lbgrp4pa5bvmryrpcz9v6viwg";
+      hash = "sha256-j8dtdvrsZp/rXkVdcvNb1MRtxnNeKMQgr7gi+sH6mh0=";
       type = "gem";
     };
     version = "1.4.1";
@@ -994,7 +994,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "19fw1ckqc5f1wc4r72qrymy2k6cmd8azbxpn61ksbsjqhzc2bgqd";
+      hash = "sha256-Db8l2IdY6qVnMPb29RVqlZkpfPUZi5MJ48EVhicL3KU=";
       type = "gem";
     };
     version = "0.10.17";
@@ -1004,7 +1004,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0kz6mc4b9m49iaans6cbx031j9y7ldghpi5fzsdh0n3ixwa8w9mz";
+      hash = "sha256-vyaOFO9xWACb/q7EC1+jxycZBuiLGW2VionUtAir5k8=";
       type = "gem";
     };
     version = "3.4.1";
@@ -1015,7 +1015,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ssmjs7x733n7x6zvcwkaq2rnl0sz1qslli19s730a7ny7pialqg";
+      hash = "sha256-D1MV7/H2KDCOTiFSqnH4GlCbBVaTs/1NP3aM04+WVWs=";
       type = "gem";
     };
     version = "3.4.2";
@@ -1025,7 +1025,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "09frwp3np5c64y8g5rnbl46n7riknmdjprhndsh6zzajkjr9m3xj";
+      hash = "sha256-so+aspxS/W+gbhbmK1u1M+ZjDaHL5vKQJ4aVa8fl2SU=";
       type = "gem";
     };
     version = "1.3.5";
@@ -1035,7 +1035,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1m3cv0ynmxq93axp6kiby9wihpsdj42y6s3j8bsf5a1p7qzsi98j";
+      hash = "sha256-EqWoPz43qOL0QnJo4wWRTV8YefIrTnO7Ggn3aj3YbNQ=";
       type = "gem";
     };
     version = "1.6.1";
@@ -1045,7 +1045,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0iayb71yqw5bgarq829fwchykw8lsqm8alnjc6c2m6k74fvnvkjy";
+      hash = "sha256-Xs5ttyNnmiqYYdJShSrWFPHpIeMuCYSzeqtw7MNZXkU=";
       type = "gem";
     };
     version = "0.1.2";
@@ -1055,7 +1055,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0x8fcwqn6b1l227w38l4hy6i28cpbfbp2yrmklgfy8nb7hq2k1gk";
+      hash = "sha256-84UpMDzLIu8enTV7cZdblyERjYeEosGPEDQsYzFnDnU=";
       type = "gem";
     };
     version = "1.0.2";
@@ -1070,7 +1070,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0b3p0mjz6l4dya5k8z0nsq186r1yvkbkrwaqgrg23lr96l24r381";
+      hash = "sha256-AY1MBDUp0yFefljxPNfcPmSDAtYWfDSL8o1Q82UFdyw=";
       type = "gem";
     };
     version = "8.2.5";
@@ -1084,7 +1084,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ys49x6lsy1cly3w9w4zrivv0lg8rqsdbp9q2ix05d3494dbsjkn";
+      hash = "sha256-dkq9GklktAJ6FDjd1TTO6FGwd8yf8MSHpyx4TU1PRHs=";
       type = "gem";
     };
     version = "1.72.3";
@@ -1095,7 +1095,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0gxz54qjgwg6a2mkqpai28m0i5swbyxpr4qmh9x1nwf20lysrgcf";
+      hash = "sha256-jr2sPQXCcRt6ghWTfLtfXJcIKhJRXTyrUObxJzEpvz8=";
       type = "gem";
     };
     version = "0.10.17";
@@ -1105,7 +1105,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "07pj4z3h8wk4fgdn6s62vw1lwvhj0ac0x10vfbdkr9xzk7krn5cn";
+      hash = "sha256-lhWb55m/pzzbchuEDpgCEm5OA9/CaGPbc2RyBMcn8h4=";
       type = "gem";
     };
     version = "1.4.1";
@@ -1115,7 +1115,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0cyr2xm576gqhqicsyqnhanni47408w2pgvrfi8pd13h2li3nsaz";
+      hash = "sha256-X2k7IhVwhHZRdHm/KzgC5JBorYIWe80ihviZU2oX2TM=";
       type = "gem";
     };
     version = "0.6.20240107";
@@ -1125,7 +1125,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1hwjsddv666wpp42bip3fqx7c5qq6s8lwf74dj71yn7d1h37c4cy";
+      hash = "sha256-nhF2BgztWB+ObOQ4TpE2GBd2OnbjxiXIvdwYs1vTksM=";
       type = "gem";
     };
     version = "3.1.8";
@@ -1135,7 +1135,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0h5kbj9hvg5hb3c7l425zpds0vb42phvln2knab8nmazg2zp5m79";
+      hash = "sha256-6dRyv3hfVYuWslNYuuEVZG2g2/1FEHrYWLC8DZNcs0A=";
       type = "gem";
     };
     version = "2.2.1";
@@ -1146,7 +1146,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0p96wj4sz3sfv9yxyl8z530554bkbf82vj24w6x7yf91qa1p8z6i";
+      hash = "sha256-0Xx0g8IhOX+64UTILZBbc5FSwCgfUd992k6Pr4nkJl0=";
       type = "gem";
     };
     version = "1.1.3";
@@ -1163,7 +1163,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1azx5rgm1zvx7391sfwcxzyccs46x495vb34ql2ch83f58mwgyqn";
+      hash = "sha256-FvvHKypuIMgExWSsXRLphmjG/O+MOx3SOH3/UF8u/as=";
       type = "gem";
     };
     version = "1.1.7";
@@ -1177,7 +1177,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1vbl74x9m4hccmmhcnp36s50mn7d81annfj3fcqjdhdcm2khi3bx";
+      hash = "sha256-fY0Ip6iswSYxc0M6a1VA7dgKijbjWgZrZQySmjo5dO0=";
       type = "gem";
     };
     version = "0.3.3";
@@ -1191,7 +1191,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1a66b0kjk6jx7pai9gc7i27zd0a128gy73nmas98gjz6wjyr4spm";
+      hash = "sha256-9WqSveTmy4eSVtWO4x8SQYH2j4iHvRTVPV2aKSdYxqg=";
       type = "gem";
     };
     version = "0.5.3";
@@ -1202,7 +1202,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nd46v4d6x5hr6afwx06rs7vqgjf1gb4rssnpa3a89wqgf4qilb4";
+      hash = "sha256-ZNGIiXuYJ6SGulbrTNYLTj68j84GdO6UybB008g2pNk=";
       type = "gem";
     };
     version = "0.7.3";
@@ -1212,7 +1212,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1naaxsqkv5b3vklab5sbb9sdpszrjzlfsbqpy7ncbnw510xi10m0";
+      hash = "sha256-oIIQOwiF28Xs8Rcv7eiX+evbdFpLl6Xo3GOVPbHuStk=";
       type = "gem";
     };
     version = "1.13.1";
@@ -1222,7 +1222,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0sa1xkfc9jvkwyw1jbz3jhkq0ms1zrvswi6mmfiwcisg5fp497z4";
+      hash = "sha256-5J9EritPR8ajq9VErnf+QVeAJ5TjLxm453PLxNzsQWk=";
       type = "gem";
     };
     version = "0.0.4";
@@ -1233,7 +1233,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "17ix0mijpsy3y0c6ywrk5ibarmvqzjsirjyprpsy3hwax8fdm85v";
+      hash = "sha256-u6DaHOqKw+H1zdfLHLX8eNesViwzc28Y8MPrK2MFPZ4=";
       type = "gem";
     };
     version = "0.16.0";
@@ -1243,7 +1243,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0wh9aqb0skz80fhfn66lbpr4f86ya2z5rx6gm5xlfhd05bj1ch4r";
+      hash = "sha256-mUAW5CqgQUd7qc/0XL5Q3iBH8l3UGOugA+hPDRZWCXI=";
       type = "gem";
     };
     version = "1.2.7";
@@ -1254,7 +1254,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "17asr18vawi08g3wbif0wdi8bnyj01d125saydl9j1f03fv0n16a";
+      hash = "sha256-ygQLthvABZlo80oXEVoA0tuFYuPAxcXHQyBytVHIWp0=";
       type = "gem";
     };
     version = "1.2.5";
@@ -1264,7 +1264,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03a590q16nhqvfms0lh42mp6a1i41w41qpdnf39zjbq5y3l8pjvb";
+      hash = "sha256-a8uL6PAFL/nTcLZdHAgPJAZlbhUEUqCr2xhaEzBIRQ0=";
       type = "gem";
     };
     version = "2.10.0";
@@ -1279,7 +1279,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "054n5rq3h8zb84jzri078zb2lk35vrq06pq3xr3c8ka33bb7qsgj";
+      hash = "sha256-8ml81hpDTcRG7gNfA3DeZUwq1kcHxPwlQesjOHAulhQ=";
       type = "gem";
     };
     version = "2.13.0";
@@ -1290,7 +1290,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jp5ci6g40d6i50bsywp35l97nc2fpi9a592r2cibwicdb6y9wd1";
+      hash = "sha256-ofHkzWos8hWZyCIVleJ1gtmTaBmXe71AiaYB8kxk5Uo=";
       type = "gem";
     };
     version = "3.4.0";
@@ -1300,7 +1300,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0fgwn1grxf4zxmyqmb9i4z2hr111585n9jnk17y6y7hhs7dv1xi6";
+      hash = "sha256-Jvaw29EQHm/8CdPKZAsqIYQMxScxrYp97Z+4nl+w/Dk=";
       type = "gem";
     };
     version = "1.17.1";
@@ -1314,7 +1314,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1844j58cdg2q6g0rqfwg4rrambnhf059h4yg9rfmrbrcs60kskx9";
+      hash = "sha256-qU89gdEsr1xdTs8TmApw0K6qciaPO5zBM1i8xlCRhKA=";
       type = "gem";
     };
     version = "1.3.2";
@@ -1325,7 +1325,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0amkbvljpjfnv0jpdmz71p1i3mqbhyrnhamjn566w0c01xd64hb5";
+      hash = "sha256-ZUFiWg+AAW5MsbIqaLOHC9cRww3n13Yl2NbJK+lesyo=";
       type = "gem";
     };
     version = "1.0.7";
@@ -1335,7 +1335,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1as92bp6pgkab73kj3mh5d1idjr9wykczz7r9i1pkn82wq4xks3r";
+      hash = "sha256-eejZCeYC2XlDTPn8z6bnKcsWQyuwDjnHWWq+a+4SSas=";
       type = "gem";
     };
     version = "1.1.6";
@@ -1351,7 +1351,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1rjv4iqr64arxv07bh84zzbr1y081h21592b5zjdrk937al8mq1z";
+      hash = "sha256-P+CKqDojzdzkL0ukEgQMCPiQ1/8EwXXA7lkRk3EkW+Y=";
       type = "gem";
     };
     version = "2.6.0";
@@ -1365,7 +1365,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0lbzkc0w96a62ahjw0b7mfbqgg9x2jp7khg5hvpbgw0kfs5xza63";
+      hash = "sha256-w6jfi3YT8LfuhuXBea4UPb2Hl6tnAS6hEkaZxAGbf1E=";
       type = "gem";
     };
     version = "2.1.0";
@@ -1379,7 +1379,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1zj8llzc119zafbmfa4ai3z5s7c4vp9akfs0f9l2piyvcarmlkyx";
+      hash = "sha256-3U9as2LbxytockC7qdLdhB1d/oiKKFeXUz+FwD6lSP4=";
       type = "gem";
     };
     version = "1.2.0";
@@ -1389,7 +1389,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1l06bv4avphbdmr1y4g0rqlczr38k6r65b3zghrbj2ynyhm3xqjl";
+      hash = "sha256-VOI+KvTWC7kyfH+sYrKZaOTPKM7gER9ybQvercheBtA=";
       type = "gem";
     };
     version = "1.1.0";
@@ -1399,7 +1399,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1b5g1i3xdvmxxpq4qp0z4v78ivqnazz26w110fh4cvzsdayz8zgi";
+      hash = "sha256-8X30vWr6b0agAyFwI/5XFu+IziYfXEzw7b3u1kcMr6w=";
       type = "gem";
     };
     version = "1.3.3";
@@ -1409,7 +1409,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15zcqfxfvsnprwm8agia85x64vjzr2w0xn9vxfnxzgcv8s699v0v";
+      hash = "sha256-G+yUjEabvd+t6zvZDrjIX25iekEqPoUqz9fq7brD7Jc=";
       type = "gem";
     };
     version = "2.6.0";
@@ -1419,7 +1419,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1afabh3g3gwj0ad53fs62waks815xcckf7pkci76l6vrghffcg8v";
+      hash = "sha256-Gz3mHHx5G2pOZPMeNxnrJSA9FRdGu1GaApK/8QZcyqk=";
       type = "gem";
     };
     version = "2.3.1";
@@ -1429,7 +1429,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "19gw1ifsgfrv7xdi6n61658vffgm1867f4xdqfswb2b5h6alzpmm";
+      hash = "sha256-td5PlYFlicW1w60TdwwK9Tm3UTHBWBNbPzu7p10M/KU=";
       type = "gem";
     };
     version = "2.0.4";
@@ -1444,7 +1444,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "12ly1k3rscybpp1dm5yaaqczi9d17dll5f4n9s2ypqgxymjdljad";
+      hash = "sha256-TUnaZPX94euFTpa4Qmk7oaX4GVbKl9rCvcsznccMnoo=";
       type = "gem";
     };
     version = "4.2.9";
@@ -1455,7 +1455,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0bxmyyrbnx827zr2kpb1d637ap8kzhaxllj2h7vx4n0q9glw7mi2";
+      hash = "sha256-ItbD6UsYWNL3gUJS2hX8E111hmlh3SnyPwJ1u7L3tS8=";
       type = "gem";
     };
     version = "4.2.9";
@@ -1465,7 +1465,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0vgklpmhdz98xayln5hhqv4ffdyrglzwdixkn5gsk9rj94pkymc0";
+      hash = "sha256-gFU/L0kyp6lfsbPHxj992TfnyMYQFku96ij9Buul820=";
       type = "gem";
     };
     version = "3.0.1";
@@ -1482,7 +1482,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0aji3873pxn6gc5qkvnv5y9025mqk0p6h22yrpyz2b3yx9qpzv03";
+      hash = "sha256-A+x/cep+LPH9zV4IaC6YuBYBki/b7okLe8b2Ow4aUSo=";
       type = "gem";
     };
     version = "3.5.1";
@@ -1492,7 +1492,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0f8r9byajj3bi2c7c5sqrc7m0zrv3nblfcd4782lw5l73cbsgk04";
+      hash = "sha256-BMynFxuHFk4FOqQxR5cdO39QD8tYF3aYiGtIqfxKGTk=";
       type = "gem";
     };
     version = "1.1.3";
@@ -1506,7 +1506,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1z958fb5kg28glazqmbha2wx43nr7lq1qvivqnrslmxcaszmlnb3";
+      hash = "sha256-Y1lav1asV6qzxTtuHDA92Q7SuVBwVfwVfUi8WZZDJf0=";
       type = "gem";
     };
     version = "4.2.9";
@@ -1522,7 +1522,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0h026bb5j5m86l4gasx462im6in467picr56pixj1nc0fami47lm";
+      hash = "sha256-lR4Sq3KA2SB7vKZkFu8xxEZTozCka/UINagWWdYyAkA=";
       type = "gem";
     };
     version = "3.0.0";
@@ -1579,7 +1579,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "11r22g1j9x2gjaxjk78z2nm5wkirsjlz8iswwi67wqi7fcyljh1b";
+      hash = "sha256-K0BJPXMnYn5M5FxH9KnUOU5eqhUfnSm7kk/0JMMTIoc=";
       type = "gem";
     };
     version = "232";
@@ -1596,7 +1596,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0gc431xd6vwrh1p7pc3gp3xn7sy1w7dr7f95hmz4fqa1b97kv2fz";
+      hash = "sha256-34k9T1pBYUd+hSW5k9vhwetj+7hvsHtugJlv03oYhD0=";
       type = "gem";
     };
     version = "1.18.2";
@@ -1606,7 +1606,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0bm0zccj88aavy23vqy1pkz4gmbw6gdb40n0wqlz7a332j3iq6lm";
+      hash = "sha256-lRochxRjqPMp5sACstozfNVH/rzB4z2E30ohJBn7oC4=";
       type = "gem";
     };
     version = "2.0.0";
@@ -1620,7 +1620,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1sz4f938vy3iivnfp6r3g290x8a9xbj951n8v59xyb3v89wdndx4";
+      hash = "sha256-pDfbeEJ7LN9T2ciGkuTqSaEOkngjm+vsjnH4jUZy5Os=";
       type = "gem";
     };
     version = "4.2.9";
@@ -1631,7 +1631,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1sbw6b66r7cwdx3jhs46s4lr991969hvigkjpbdl7y3i31qpdgvh";
+      hash = "sha256-cL92cRhx+EPbunK+uGEyKaSUKdGGaChHb5ydbMwyfOk=";
       type = "gem";
     };
     version = "1.2.1";
@@ -1642,7 +1642,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0p77n5dppphnl1y7kxv8hrj8x7crapb3zcrzkb7pd9rksdcxih1s";
+      hash = "sha256-OsDYWdMzp3bPmj+zP9ZVmZ2OZIZo93l8oBbee1ux51w=";
       type = "gem";
     };
     version = "4.2.9";
@@ -1653,7 +1653,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0r1vmql7w7ka5xzj1aqf8pk2a4sv0znwj2zkg1fgvd5b89qcvv2k";
+      hash = "sha256-U+zNcEKrtP1cePMLye0HWxMl5kUOqyB/L2oefiiuO2Q=";
       type = "gem";
     };
     version = "2.0.24";
@@ -1667,7 +1667,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0npdbdk8a6mgbbw69j435azamdmcnx9wx5i708j9h9x1wdc6gafy";
+      hash = "sha256-3qlnWOOhJ5gkAieWzlO3rLaqviqDyGT4Wq8ahWZb7Vo=";
       type = "gem";
     };
     version = "4.2.9";
@@ -1682,7 +1682,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15yxph91zswbnfy7szpdcfbdfqqn595ff290hm4f6fcnhryvhvlf";
+      hash = "sha256-jm64fYaWOeNIhSAJ50oqFmPXlmPtfn28s4vrHxK83Zc=";
       type = "gem";
     };
     version = "6.3.0";
@@ -1692,7 +1692,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nh3arcrbz1rc1cr59qm53sdhqm137b258y8rcb4cvd3y98lwv4x";
+      hash = "sha256-nWxOUfKjbUYWy8ijItYZoWLY9CgVp5JZYDn8lVlWA9o=";
       type = "gem";
     };
     version = "5.0.0";
@@ -1703,7 +1703,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jmvyhjp2v3iq47la7w6psrxbprnbnmzz0hxxski3vzn356x7jv7";
+      hash = "sha256-Z8vTTRn27xGn7h2C/6tdNt/Vs76GH0UPwXFscSX0u0o=";
       type = "gem";
     };
     version = "3.1.2";
@@ -1713,7 +1713,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hbhmchyhm1xf632cczmyg3fsbn7zly988q3fjpi8l3nb4cn40xj";
+      hash = "sha256-sgNiGVl2UBSvdAMjlDz9xy7txvP1MyaGcT1U6CGrcEE=";
       type = "gem";
     };
     version = "2.1.3";
@@ -1723,7 +1723,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0bx09c9zfjhp3pbyvsf8il9sdn64mnydcxs13mqk574ngvccmhm9";
+      hash = "sha256-qcLK2H6WnDJxHUF31rytxNimE43I6e3XHRdK9xNLoC8=";
       type = "gem";
     };
     version = "3.1.0";
@@ -1733,7 +1733,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1jn8x9ch79gqmnzgyz78kppavjh5lqx0y0r6frykga2b86rz9s6z";
+      hash = "sha256-3+j0s0FLqDd9diYDDzqmBcqt7p3ofP++rfilA1nqyMo=";
       type = "gem";
     };
     version = "0.8.6";
@@ -1747,7 +1747,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "180kjksi0sdlqb0aq0bhal96ifwqm25hzb3w709ij55j51qls7ca";
+      hash = "sha256-ih1NcSiyFBkTOHysD4uomLtoElVwAazAwrRpEPWUE6A=";
       type = "gem";
     };
     version = "2.14.3";
@@ -1757,7 +1757,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0nrqvgja3pbmz4v27zc5ir58sk4mv177nq7hlssy2smawbvhhgdl";
+      hash = "sha256-tD0I9+KqauG1pvBge07YlUyNSo6F/SM2+XXdoeTbOFs=";
       type = "gem";
     };
     version = "1.4.3";
@@ -1774,7 +1774,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05b1khh7wxga9jviy9yi8z1nckxbm3svlzv40y0zvq3nag3d77mr";
+      hash = "sha256-uZ7TxlN24P2BB2R/uvWoq09mw0fRJx+3TOp1fiCcYRU=";
       type = "gem";
     };
     version = "5.2.0";
@@ -1784,7 +1784,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "09m1facypsdjynfwrcv19xcb1mqg8z6kk31g8r33pfxzh838c9n6";
+      hash = "sha256-xiaGBoK/uztGRi+MOc1HD9ewWE9hs8yd9bLp65lyoSY=";
       type = "gem";
     };
     version = "1.7.0";
@@ -1795,7 +1795,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "19hsskzk5zpv14mnf07pq71hfk1fsjwfjcw616pgjjzjbi2f0kxi";
+      hash = "sha256-sU/gRFzyS/muCYYz6bjULkwHw8H3AGcrCfv+Mv/UGqY=";
       type = "gem";
     };
     version = "1.0.8";
@@ -1805,7 +1805,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1wx591jdhy84901pklh1n9sgh74gnvq1qyqxwchni1yrc49ynknc";
+      hash = "sha256-zE7rE2HZh2gh4x17HPC2jxz4dLIB0nkDSAR52GRIpfM=";
       type = "gem";
     };
     version = "2.3.0";
@@ -1815,7 +1815,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1gj4fmls0mf52dlr928gaq0c0cb0m3aqa9kaa6l0ikl2zbqk42as";
+      hash = "sha256-Wgky8fqCzgioUWomhdWoYDHAAFYPiZRpE8VVoGl1RL4=";
       type = "gem";
     };
     version = "0.8.0";
@@ -1826,7 +1826,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1j4qwj1nv66v3n9s4xqf64x2galvjm630bwa5xngicllwic5jr2b";
+      hash = "sha256-S2RZWOSUsvhsL4ovMEyVm6onOjEOd6KTHduYbYPkmMg=";
       type = "gem";
     };
     version = "2.9.0";
@@ -1837,7 +1837,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03sx3ahz1v5kbqjwxj48msw3maplpp2iyzs22l4jrzrqh4zmgfnf";
+      hash = "sha256-zrpXP4E4/ywJFUJ/H8W99Ko6uK6IyM4lXrPs8KEaXQ8=";
       type = "gem";
     };
     version = "1.14.7";
@@ -1847,7 +1847,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1s10cwzm54vps35bqadgyksc7i0zkdaxjry8kkz6w65aag7dkmwa";
+      hash = "sha256-itfZzlOqGG7+nMhn2VWbH8TD9PSvKbzK0HeTUj9nIOg=";
       type = "gem";
     };
     version = "1.1.0";
@@ -1857,7 +1857,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dy04jx3n1ddz744b80mg7hp87miysnjp0h21lqr43hpmhdglxih";
+      hash = "sha256-MHb6GqwXDpIxDQKCK632sR504XkVoEXI+a0FO7okwDc=";
       type = "gem";
     };
     version = "0.1.5";
@@ -1872,7 +1872,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yqy5clqrqwprmk8vwzni0vdgyvbzm5x36bj33qhv5b11kgskbwp";
+      hash = "sha256-l6+p3wxhlQ3xGHKZ0Uv9a/vXNoj2841mzZfjjCkrHvs=";
       type = "gem";
     };
     version = "8.0.0";
@@ -1882,7 +1882,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "18pgvl7lfjpichdfh1g50rpz0zpaqrpr52ybn9liv1v9pjn9ysnd";
+      hash = "sha256-zWqfrLxphx1pssuLkm/G6n7wbwblBegaZPFKRw/d76I=";
       type = "gem";
     };
     version = "0.8.0";
@@ -1897,7 +1897,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1fpxa2m83rb7xlzs57daqwnzqjmz6j35xr7zb15s73975sak4br2";
+      hash = "sha256-Ii8ylS4njaNLWP/kXoY0v0r8LceqnaI/7WflgapQ/bo=";
       type = "gem";
     };
     version = "1.15.2";
@@ -1907,7 +1907,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "09645h5an19zc1i7wlmixszj8xxqb2zc8qlf8dmx39bxpas1l24b";
+      hash = "sha256-iwgatLp9pdFrQ45ixL5YuHckv+6xUn5iYD8FqwosxCQ=";
       type = "gem";
     };
     version = "1.6.0";
@@ -1921,7 +1921,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1mi7s8kida8rg754bzgiik2mpdwx55x7wxd9ny0sm0803j5a603j";
+      hash = "sha256-cgCjihwAgaqBt6l1fnopnbdbxYzx/UXKeRmpFifSJ9Y=";
       type = "gem";
     };
     version = "2.13.0";
@@ -1947,7 +1947,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "144dvgqffkkp34763hj0wh1qabd0fq22sx7bk7afgpy73mv3n8f4";
+      hash = "sha256-xCE7dh3H3+fUmet0LQR2oC2FA+RAwmEOGXdO5/DbjZA=";
       type = "gem";
     };
     version = "3.10.0";
@@ -1958,7 +1958,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1xkm6f0zvb7mb89nyqncids1rqm6a90smjg23zlaryqj4bi8rg9d";
+      hash = "sha256-Lb2M4iIS+6zoH+LJqkFSpuIcdIvMYm8TWvWs/YEzdfY=";
       type = "gem";
     };
     version = "2.3.0";
@@ -1969,7 +1969,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jzxmfcljfvjz21wls2w5mr2m5qp0mq9c80j009s4m6yq9vn4wza";
+      hash = "sha256-6nNid8LeVKITABIglnAFF5cqci1caMqD+HI7SZmr/Us=";
       type = "gem";
     };
     version = "0.8.0";
@@ -1983,7 +1983,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "040i6cyv20qmxlpm74kh5hfci8208ja4903yxdv4x0qs0z172kl9";
+      hash = "sha256-iU5xwgcag052636ARJREQKDIHCxwklMv7RUDsT0zERA=";
       type = "gem";
     };
     version = "1.2.2";
@@ -1994,7 +1994,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0i281yiwqiim6jzh7b8hgg8zifs5mn1qz1z6f4109kh9zrcfcc8p";
+      hash = "sha256-FzHmWP4JzgQCceaHj4OtRbv40XsQrQO/NDVGzKMPSEQ=";
       type = "gem";
     };
     version = "1.4.0";
@@ -2010,7 +2010,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "19544wfdcdh52qw76m6ayv6zbdabqv9wdfp1wqjmdr4k6gr24rym";
+      hash = "sha256-1Wci8jOT5FYl5uG6xtPGS7X1zfbKVHM4FgU21hwnpKQ=";
       type = "gem";
     };
     version = "0.5.1";
@@ -2021,7 +2021,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1br08grgv7h36jhlvzfaa3ikp1zz4b6s57ak4fhzrsjx997bw9n6";
+      hash = "sha256-xia+Tkpd6vyhI1Odos0i/4c741DK/U2hNAOe/fJDIK8=";
       type = "gem";
     };
     version = "0.1.5";
@@ -2035,7 +2035,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0gxz6db4gdz2x305xlfxi3lanndbx2nagqfl8qjnjzshxzq7zdyr";
+      hash = "sha256-2bd/8O9Qf2klRtThp6zoq1mr6Ijd0V7A6OK3R1Yzvz8=";
       type = "gem";
     };
     version = "0.2.9";
@@ -2046,7 +2046,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1hzwmjrxi57x68i7jx5rxi8qlcbqcbg3di55wywrp53pr0bap6k8";
+      hash = "sha256-aJqrFsh3lJu556XENt5ieDGKUey5dHkiMv2U2LOs/MM=";
       type = "gem";
     };
     version = "0.17.0";
@@ -2057,7 +2057,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03wz9j6yq3552nzf4g71qrdm9pfdgbm68abml9sjjgiaan1n8ns9";
+      hash = "sha256-SVtkg1UqPil1onUpZOp6zd1UW8bhPOK+FaUM7I1Mnw8=";
       type = "gem";
     };
     version = "1.5.0";
@@ -2071,7 +2071,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0k2vnq6ns0x3iwnp8pw9lbxds924wmqswzy0gd57f95gpn49kwjc";
+      hash = "sha256-TPKZiL2vJHdKe8B/rnHlRCTd+qKJX3Qtj6MDbQ22W0w=";
       type = "gem";
     };
     version = "2.16.1";
@@ -2082,7 +2082,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "01d2l6qrmjc42664ns83cv36jbvalcxqbkmj5i22fakka7jvkm67";
+      hash = "sha256-x9S55VFzKidELLLOhTujai9pxmYDaUuMEYTJmrGhogU=";
       type = "gem";
     };
     version = "0.2.1";
@@ -2096,7 +2096,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1n8y67plydfmay3jn865igvgb3h6s2crk8kq7ydk3wmn9h103s1r";
+      hash = "sha256-OegBAky28jGbP3iimZnQBo719ovFICuHV9U1T+8xHtk=";
       type = "gem";
     };
     version = "1.6.0";
@@ -2107,7 +2107,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "06vnxcmgkxm5nvrpv89qq0afjlxmadv63nh4ryglcwhlf4fhdp7c";
+      hash = "sha256-7NwGHXEUckafzwTaYXZTtVPpFMA4oX3ztqX2+Srrdhs=";
       type = "gem";
     };
     version = "0.3.2";
@@ -2117,7 +2117,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0r7bcs8fq98zldih4787zk5i9w24nz5wa26m84ssja95n3sas2l8";
+      hash = "sha256-iAqt9LAlKak1QdUIxcu3RPAUy/wHHQJjox8l7JBm62Q=";
       type = "gem";
     };
     version = "1.1.0";
@@ -2128,7 +2128,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0chybr1zgnrmc7zf6psszcqnlrcy2jar8h77kci51lxj8vgc8k6p";
+      hash = "sha256-10zE3kay01Aim+dAlJUUnmVqMftaX+P+YTXb90NeHjI=";
       type = "gem";
     };
     version = "0.3.0";
@@ -2139,7 +2139,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nz6kd6qsa160lmjmls4zgx7fwcpp8ac07mpzy80z6zgd7jwldb6";
+      hash = "sha256-ZjXK5Wnvmw+Q/7cewBS6l3F3+vtE0yorBSYojU2b5ts=";
       type = "gem";
     };
     version = "0.16.0";
@@ -2150,7 +2150,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0vfx90ajxyj24lz406k3pqknlbzy8nqs7wpz0in4ps9rggsh24yi";
+      hash = "sha256-0RMB9Xs56UtsBP/yo7FF/i9qJ75jGkA+JUL6LhVI3W0=";
       type = "gem";
     };
     version = "0.6.1";
@@ -2166,7 +2166,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0h2bwl42dig0282366kpxazxb8xafnppnd4yvq2dzcsg90kfgzfk";
+      hash = "sha256-0/3nJkhPs98E3p40e691qqPVv+p3GjMEEuDFJgjlS0A=";
       type = "gem";
     };
     version = "0.4.3";
@@ -2177,7 +2177,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "008ikh5fk0n6ri54mylcl8jn0mq8p2nfyfqif2q3pp0lwilkcxsk";
+      hash = "sha256-U3c2aeQU3DuwcBE776y4CFdgJaKM+kpKzMaC6QqcEQE=";
       type = "gem";
     };
     version = "1.5.2";
@@ -2188,7 +2188,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0638mqhqynghnlnaz0xi1kvnv53wkggaq94flfzlxwandn8x2biz";
+      hash = "sha256-Py7RkW1W8U6/o44krN6bfJRt9wyxg68stfBZjyGuaBg=";
       type = "gem";
     };
     version = "2.8.0";
@@ -2199,7 +2199,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0622rwsn5i0m5xcyzdn86l68wgydqwji03lqixdfm1f1xdfqrq0d";
+      hash = "sha256-DeCMXevBhepaj5gOECXHzT+ODDXItu9ZLxXEYjXPQhg=";
       type = "gem";
     };
     version = "1.4.0";
@@ -2215,7 +2215,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "142bp48vq9aqwpqig54anbv7ncwqv1h78mbqhckmnx0glnqlkyzh";
+      hash = "sha256-8PtJsaUPdFsng3hVdGDYmDN79rKKlBfx5VglvBG5S5A=";
       type = "gem";
     };
     version = "0.10.2";
@@ -2225,7 +2225,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "18w893f2snpbvgl80jnmq3xxsl5yi5a5qm11iy3gx0d8viasi6f2";
+      hash = "sha256-wpmoVdyogf6GjyFUXFSJvlDd+8DVSoDo2+taLdxIiKM=";
       type = "gem";
     };
     version = "1.0.0";
@@ -2239,7 +2239,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0h04zxlcdsb73qxh08xmsc36gmj95plwxr9g5zwzqd3bmbfd6xbj";
+      hash = "sha256-cnXT3KprNPz5Ly/lzuktSdZnBtO1IwA7Hmfpxmj/BEA=";
       type = "gem";
     };
     version = "0.2.0";
@@ -2253,7 +2253,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ajzhqhnj8gc5ns7i69kh69mzidvxkjs7yblrhzb13iaqzwi8prw";
+      hash = "sha256-PF8U+ccqjrA+zHT5o+Xsu8Vfk4EzmXi0LewhaSGGXyo=";
       type = "gem";
     };
     version = "0.2.0";
@@ -2267,7 +2267,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0z1clccf4q0g2zzhl1hfy3x2rcdjs6bzs9ab76lkmpphj5q2a2vj";
+      hash = "sha256-cgslcJHw3jqpOUsl/ZfRsrEs+vAOBgr/Fw9g4hijLHw=";
       type = "gem";
     };
     version = "0.2.0";
@@ -2281,7 +2281,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "12ppp0bxffy838p4my79nppq112fazifr3cxwvhv3l6yjbwzjsw1";
+      hash = "sha256-gWv5+ZLe0LHh5p2N7OJXToSA77Xp+EouGsg71xe494o=";
       type = "gem";
     };
     version = "0.2.0";
@@ -2295,7 +2295,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1lf7bbpr2s2rir2nf07rnh2g9mjy6zidpacs3j45la70b8qah7lj";
+      hash = "sha256-kh6oMFrgKFqIHJqp2+I3Xtb0BLT5AGdFjlloke9ax9E=";
       type = "gem";
     };
     version = "0.2.0";
@@ -2309,7 +2309,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ifmvq44vwmkp6sb79ys8lx5w24gn3dhdr32bg562da2c8dv5wnb";
+      hash = "sha256-y/KyG2JCNWHKW2LkBtuwjwheOkXap7O0ubPyTQje1UU=";
       type = "gem";
     };
     version = "0.2.0";
@@ -2323,7 +2323,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1plindxr5vrk98frzxbnkashgnqs86xkg26rjmhgz0qf6mkz77q0";
+      hash = "sha256-AJ/zZzUOg/9gldmIN7tBGtsHtZp29Z8dSjPvknuzkd4=";
       type = "gem";
     };
     version = "0.2.0";
@@ -2337,7 +2337,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "10idwpbqjqfc5i895ijf74ac79lccxpz30bvwp4x4fjp6l6229d2";
+      hash = "sha256-oiUhDDVXOtLJ5XuB8W9njKbDFDlOxpJQLMxhidflLYI=";
       type = "gem";
     };
     version = "0.2.0";
@@ -2351,7 +2351,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1kzvdnk1vw8y6x8gy340mhnxipxh9p1h1h20br68clyxbsy7brsb";
+      hash = "sha256-S+d1vF7dU4ZMXkDAAMNNsN/YLayADP9QNx7xHaZt+88=";
       type = "gem";
     };
     version = "0.2.0";
@@ -2366,7 +2366,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1cq7lfwa3xs8hkx3cmv2ics7cr4r2azv66m0gfav0zi1k0kjh9yf";
+      hash = "sha256-zicoJ5ghfrCVe6Aas78SmWR2NItiVzb6hEj3obijB7M=";
       type = "gem";
     };
     version = "0.6.0";
@@ -2380,7 +2380,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0f9l7kaafab2cphkx8gh4b12d8zzbg2ig7x2qzxvxfqjwyfr0h2y";
+      hash = "sha256-XkCQnecSu777x6KfF8Vb/6MmwiLwoT7hZWIpp9Q8NDk=";
       type = "gem";
     };
     version = "0.2.0";
@@ -2394,7 +2394,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0li64hnjp4qw7fwsdx0767z7mwxn3kri6sqlg9fkicnmmr41p1mp";
+      hash = "sha256-t4YbSK7VsjhdehRrE/MctvN6/jEH9Ka5OxyTKy0kJlI=";
       type = "gem";
     };
     version = "0.2.0";
@@ -2408,7 +2408,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qjgsw2n3zny345h540n6rm9600mad7rs33qf6k4rhngxjkr0d5w";
+      hash = "sha256-vDSQp+zPwkymcXgMnU9TFQCTajYWkAILGd7+YQXXT+I=";
       type = "gem";
     };
     version = "0.2.0";
@@ -2419,7 +2419,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "10c4sa3gwyidmkcs8h6223lmqpw3h09mn7w8hxfppsk1wda6fdkp";
+      hash = "sha256-dzZnVONh6ntdh4gfWxOAg19c6RDCQKTZrC16/obShIE=";
       type = "gem";
     };
     version = "0.5.3";
@@ -2430,7 +2430,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qd7hy1kl87fl7l0frw5qbn22x7ayfzlv9a5ca1m59g0ym1ysi5w";
+      hash = "sha256-vETtQ/XgpVKDYkWlTb/z6nQh7MKFZwfooe4gOoOHp+E=";
       type = "gem";
     };
     version = "2.2.1";
@@ -2450,7 +2450,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0kkxvr1gfbmfbhy13syq4pqwmfqwhnbfcwjiqrwahf99gfcj5izh";
+      hash = "sha256-8McimXspOah4xlFy5paFHLvK8SXY6xE8XK4u90LefU4=";
       type = "gem";
     };
     version = "4.0.0";
@@ -2465,7 +2465,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0z4yabsvqdb8x1rr60yyzbaf950cyzv984n3jwwvgcmv5j73wk2x";
+      hash = "sha256-XUw+jiy7src5l8MSlPb3DJTk1PreA5Nz6Gg1vPVSnnw=";
       type = "gem";
     };
     version = "0.13.0";
@@ -2475,7 +2475,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1cdw9vw2qly7q7r41s7phnac264rbsdqgj4l0h4nqgbjb157g393";
+      hash = "sha256-I413SlhyPWwJBJTIh5temRjBlIX36EDywcdTLPhOvLE=";
       type = "gem";
     };
     version = "1.6.2";
@@ -2485,7 +2485,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "01lbdaizhkxmrw4y8j3wpvsryvnvzmg0pfs56c52laq2jgdfmq1l";
+      hash = "sha256-NODq2pMCKyoKM0W7C179226f9b58SOQJz7VP+KNqiwY=";
       type = "gem";
     };
     version = "2.10.2";
@@ -2499,7 +2499,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1gzrf6q4d9kbixj6bpi2bp8dizmqxcmlq30ni86h3ifzpkcrm0mk";
+      hash = "sha256-s4Ka2bzfxQENihYMTCvruP7Y0F0i3mVkj2umRrBx+b8=";
       type = "gem";
     };
     version = "5.1.1";
@@ -2509,7 +2509,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1kks889ymaq5xqvj18qamar3il8m3dnnaf6cij0a0kwxp8lpk1va";
+      hash = "sha256-aod5KbqdT6CAjMw4ZW0bFdE4sqoKoyA37gWr6hNCes4=";
       type = "gem";
     };
     version = "2.8.1";
@@ -2520,7 +2520,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0xxklfvmwz8z6l08704x65gnq6r8r1pb9qk125qjbndnb1zz6fsp";
+      hash = "sha256-Vzvzf1i22SVxEWHitG7IKBtsXzGdgIMANR99Xrejs3c=";
       type = "gem";
     };
     version = "1.0.7";
@@ -2531,7 +2531,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1i8wmzgb5nfhvkx1f6bhdwfm7v772172imh439v3xxhkv3hllhp6";
+      hash = "sha256-5kJK4dgT9j52GgTWKE4Q5+xTHW9wGRf63NDZst6vHMU=";
       type = "gem";
     };
     version = "2.10.1";
@@ -2542,7 +2542,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0waz2bj1dsl63416k1n0vvrwva425rm94gsza7ci49mm1wjdabh2";
+      hash = "sha256-Ai7VJA+1JhLZUV8/kmougqjN897AhmkCGYbqFuQSX3E=";
       type = "gem";
     };
     version = "0.9.0";
@@ -2553,7 +2553,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ic14hdcqxn821dvzki99zhmcy130yhv5fqfffkcf87asv5mnbmn";
+      hash = "sha256-ti5by9bqIMemcw67sqEHI3hW4U8pzr9bEMh2zBokgcU=";
       type = "gem";
     };
     version = "2.4.0";
@@ -2564,7 +2564,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0a8pb3v951f4x7h968rqfsa19c8arz21zw1vaj42jza22rap8fgv";
+      hash = "sha256-+zl0VRZCfSmIVDvwH8TPCrEUlHY4I5Pg6cSFkvZYFyk=";
       type = "gem";
     };
     version = "1.1.0";
@@ -2587,7 +2587,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1w44r4c1y69fzfbyw2bl8z5bs7jxsy288saijvl97vq8a33iq4cx";
+      hash = "sha256-nREcx1AI75PollFphITXXR69ykd0Ce6X+y4ZHxjJhPA=";
       type = "gem";
     };
     version = "1.7.29";
@@ -2597,7 +2597,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0scnz2fvdczdgadvjn0j9d49118aqm3hj66qh8sd2kv6g1j65164";
+      hash = "sha256-xIRiZHhmT9E0gtgYCUfFCoWQSEsSWLmbeu2ztp34lmk=";
       type = "gem";
     };
     version = "3.17.0.4";
@@ -2612,7 +2612,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "17h522xhwi5m4n6n9m22kw8z0vy8100sz5f3wbfqj5cnrjslgf3j";
+      hash = "sha256-crhHtcyWFYnd4sOVrwEIyG/wEZ9C1GSNJbVEDrsQBZ4=";
       type = "gem";
     };
     version = "3.1.1";
@@ -2622,7 +2622,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1pib5bfwg684f1sczrhf3lzk9hb24dhsw5cmlnxm4rq66sx0slss";
+      hash = "sha256-WlMNujYGZ1K7pZUVrmEjYsE0Px0O5s90cASZx90qK94=";
       type = "gem";
     };
     version = "5.0.3";
@@ -2632,7 +2632,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1bm32imabc12rjjw8ysca55c99flcsichynfflphxy8gda07dj9x";
+      hash = "sha256-Pcl2gGoP+Q4vdc56yKJm1KXESlFMe8SlzCKwpWoUo64=";
       type = "gem";
     };
     version = "5.1.1";
@@ -2642,7 +2642,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "11yc0d84hsnlvx8cpk4cbj6a4dz9pk0r1k29p0n1fz9acddq831c";
+      hash = "sha256-LAyEW2MqfRcsuEnMkMG86TeijFyMzMtQ39RqSFADzIc=";
       type = "gem";
     };
     version = "1.1.0";
@@ -2652,7 +2652,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1czxv2i1gv3k7hxnrgfjb0z8khz74l4pmfwd70c7kr25l2qypksg";
+      hash = "sha256-T8/rsaBF5HkYOI27egkl58OJPljSvWw7PHPsF6LY/bM=";
       type = "gem";
     };
     version = "4.0.4";
@@ -2666,7 +2666,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0rwwsmvq79qwzl6324yc53py02kbrcww35si720490z5w0j497nv";
+      hash = "sha256-255EJODlg0SAOFGXwTnLawrg7yjMEzEM/Ryng3fVnGc=";
       type = "gem";
     };
     version = "3.9.0";
@@ -2680,7 +2680,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1g57iw0l3y7x50132x6a1jyssxa6pw7srh69g0d6j7ri37yaf9cs";
+      hash = "sha256-miWn/BkxH2kaeMnArA+/RnWtvQzKdDECKP34QQGPp7w=";
       type = "gem";
     };
     version = "0.5.1";
@@ -2690,7 +2690,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "107pm4ccmla23z963kyjldgngfigvchnv85wr6m69viyxxrrjbsj";
+      hash = "sha256-Ui+Zc+8+7mSqybygbSHbL7pnX6PSz2HSH0LRyhip94A=";
       type = "gem";
     };
     version = "2.1.4";
@@ -2700,7 +2700,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "00q2zznygpbls8asz5knjvvj2brr3ghmqxgr83xnrdj4rk3xwvhr";
+      hash = "sha256-GW7ex8xEtmz7QPl1XOEbOS8h95Z2lq8V0nTd5+3/AgM=";
       type = "gem";
     };
     version = "1.7.0";
@@ -2714,7 +2714,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "07pfa5kgl7k2hxlzzn89qna6bmiyrxlchgbzi0885frsi08agrk1";
+      hash = "sha256-YeanEIg6u4IQiH89yGjPPtZllMUJ2f9ph2Ie+mZR7h4=";
       type = "gem";
     };
     version = "2.24.0";
@@ -2724,7 +2724,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0manxbilpx0hdi19lhdsr4ncvbzgmwh279b64j8w60dg0p0i4b4j";
+      hash = "sha256-kiwSwQWvAcORJGalIyCv76/NLMm6QZpCbBD0S+PqVlU=";
       type = "gem";
     };
     version = "0.0.3";
@@ -2735,7 +2735,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "18vkdq2748wxg0kr923fbhx92wikh2dwv2hp8xind57qs7gn26pr";
+      hash = "sha256-+Rph39H4lGZjRxeKzZuAM3KROlxuiJQneJ0jcgRuc6M=";
       type = "gem";
     };
     version = "0.2.9";
@@ -2751,7 +2751,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1bf9pysw1jfgynv692hhaycfxa8ckay1gjw5hz3madrbrynryfzc";
+      hash = "sha256-7Dufrc8rN1XHh4XLF7yaDKnumFcQimS29c/JwLW/ya0=";
       type = "gem";
     };
     version = "2.8.1";
@@ -2761,7 +2761,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "190n2mk8m1l708kr88fh6mip9sdsh339d2s6sgrik3sbnvz4jmhd";
+      hash = "sha256-DVZJ/rZLjxnz00aLlsaAuul0YzXQIZQnAoeGimYVFqQ=";
       type = "gem";
     };
     version = "1.0.4";
@@ -2772,7 +2772,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1vizqpa9pks5nlqj0jjx2d1q6f9vfmjjbb774v1kp591pq5nhmcm";
+      hash = "sha256-lVVoC74hlTvDJuesJWV1OzmDQxNdSiAxtUXPm9TFP+4=";
       type = "gem";
     };
     version = "0.9.4";
@@ -2782,7 +2782,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1h2cgkpzkh3dd0flnnwfq6f3nl2b1zff9lvqz8xs853ssv5kq23i";
+      hash = "sha256-cQg8y9Z6FKQ7+njT5NwPS1A7nMGOW0sdaG3A+e98TMA=";
       type = "gem";
     };
     version = "0.4.2";
@@ -2792,7 +2792,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "10la0xw82dh5mqab8bl0dk21zld63cqxb1g16fk8cb39ylc4n21a";
+      hash = "sha256-KghLGPVpLIamM+GF1TEbptEfxGyALrQUrgU2gXgHioI=";
       type = "gem";
     };
     version = "0.3.6";
@@ -2802,7 +2802,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1igmc3sq9ay90f8xjvfnswd1dybj1s3fi0dwd53inwsvqk4h24qq";
+      hash = "sha256-GBMBycRbcxtHabyB6IYOcvkWGtfWbdmRA8mrhPVg9cU=";
       type = "gem";
     };
     version = "1.1.0";
@@ -2816,7 +2816,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1bv08jvx1g9ifjdyrp5hgalxkv7qxwfmfx0ba43ncrbfda7182b1";
+      hash = "sha256-YQkUjmpuZWYHUQt0Vx3v+OzZqXqw3OybdDG90LdEYK8=";
       type = "gem";
     };
     version = "3.6.2";
@@ -2826,7 +2826,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0m3gn6l6c2gm9angaghwzrhbks8pap5d5vljyh3vqi72av81xppv";
+      hash = "sha256-+94e0FbiRLwH9JLu0spVF+m5YP4cPvWsSvUJZqixb1Q=";
       type = "gem";
     };
     version = "3.2025.0408";
@@ -2840,7 +2840,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jiz4jqsrmgnkyvpmsq2vicmvdqa6q2ibzx93lnj8f0xvfzzymr7";
+      hash = "sha256-J1f/v9sdOCQtHan/FQU2CrddWdwC63q3n/bVrLEkP0o=";
       type = "gem";
     };
     version = "5.2.0";
@@ -2850,7 +2850,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1vycif7pjzkr29mfk4dlqv3disc5dn0va04lkwajlpr1wkibg0c6";
+      hash = "sha256-hoG34uQhXyoVn5QAtYFthenYxsa0kelqEnl+eY+LzO8=";
       type = "gem";
     };
     version = "1.1.5";
@@ -2860,7 +2860,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0x8asxl83msn815lwmb2d7q5p29p7drhjv5va0byhk60v9n16iwf";
+      hash = "sha256-jkcTbNrATOgXULtsCXM7N4lb8GliVU5LQFbXgWjXCnU=";
       type = "gem";
     };
     version = "2.8.8";
@@ -2875,7 +2875,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1gk7jmriiswda1ykjzpsw9cpiya4m9n0yrh0h6xnrc8zcfy543jj";
+      hash = "sha256-Ug5SvGMfsWy7gQBmD2yqRPl4WeL6fjl9UI3rGHOVZ74=";
       type = "gem";
     };
     version = "2.5.1";
@@ -2885,7 +2885,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0mn7q9yzrwinvfvkyjiz548a4rmcwbmz2fn9nyzh4j1snin6q6rr";
+      hash = "sha256-ORtsbLQ6SAK/t8k68evirGaiECk/Sj+32zby/H3Cx1Y=";
       type = "gem";
     };
     version = "5.25.5";
@@ -2895,7 +2895,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0p846facmh1j5xmbrpgzadflspvk7bzs3sykrh5s7qi4cdqz5gzg";
+      hash = "sha256-77/ycWMk4qMLzNProf86c19NXVP/3bxqLzLAypQzBF0=";
       type = "gem";
     };
     version = "0.8.0";
@@ -2905,7 +2905,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0cnpnbn2yivj9gxkh8mjklbgnpx6nf7b8j2hky01dl0040hy0k76";
+      hash = "sha256-5kzgISAA0BaAn1BItI6zpl/7Fp2yIjj7S3JHL+yy1zI=";
       type = "gem";
     };
     version = "1.8.0";
@@ -2915,7 +2915,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0pb1g1y3dsiahavspyzkdy39j4q377009f6ix0bh1ag4nqw43l0z";
+      hash = "sha256-H9BBOLbkqQAX6NG4BMA5AxOZhm/z+6u3girqNnx4YV0=";
       type = "gem";
     };
     version = "1.15.0";
@@ -2926,7 +2926,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "123ycmq6pkivv29bqbv79jv2cs04xakzd0fz1lalgvfs5nxfky6i";
+      hash = "sha256-0fjpui3a7UcVDd+B9qfqBGgmtkxnL7yS2DvOa3Blfog=";
       type = "gem";
     };
     version = "3.0.3";
@@ -2936,7 +2936,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0l875dw0lk7b2ywa54l0wjcggs94vb7gs8khfw9li75n2sn09jyg";
+      hash = "sha256-z8sErBa2nEgTd3Ai/c7aJOn3mOSAkqK4F+tMCngrB1E=";
       type = "gem";
     };
     version = "0.3.0";
@@ -2946,7 +2946,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0cysv1wdfdbizwkd0d9s16s832khdwv31pgp01mw2g3bbpa4gx3h";
+      hash = "sha256-cPRH1F1rPMFrAPfdMDZvcIqBtAk6NdAm/3E113jY2jM=";
       type = "gem";
     };
     version = "0.5.6";
@@ -2956,7 +2956,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "08q73nchv8cpk28h1sdnf5z6a862fcf4mxy1d58z25xb3dankw7s";
+      hash = "sha256-+vBpVRurF/FRacH3ShxzwiBlfnG26QCRmJehDZkdByM=";
       type = "gem";
     };
     version = "0.4.0";
@@ -2966,7 +2966,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0xm5xssxk5s03wjarpipfm39qmgxsalb46v1prsis14x1xk935ll";
+      hash = "sha256-lJaRZg+dBB11vmEbsqjS/VWcRnU33qwkH0CX2bXupXY=";
       type = "gem";
     };
     version = "1.1.0";
@@ -2976,7 +2976,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0bvr9q7qwbmg9jfg85r1i5l7d0yxlgp0l2jg62j921vm49mipd7v";
+      hash = "sha256-+7QbayJ1B5GkME8KCu6j3YN2aIkhF/ScTK8ujg9OeS8=";
       type = "gem";
     };
     version = "1.1.9";
@@ -2986,7 +2986,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0qlfhp9b445g0qp9kkdiylfjlpfzrv6nqvry4ar6y0yacn0zr5y8";
+      hash = "sha256-yJf8gWXKA2+yIj5vbM3O310qHfWxzZkuBq8QstKFjmI=";
       type = "gem";
     };
     version = "1.4.11";
@@ -2997,7 +2997,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ysrwaabhf0sn24jrp0nnp51cdv0jf688mh5i6fsz63q2c6b48cn";
+      hash = "sha256-liGyDBN4mK+diQVWhIyTYDcWyrUW3CyJsBo4uJTiWfs=";
       type = "gem";
     };
     version = "0.6.0";
@@ -3008,7 +3008,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "13psmr8009wwknainvns5jidhvjsknffb6k7mzz0yrby6h5qhhkf";
+      hash = "sha256-bkKICzR+ZQ/+r2ea5ZydWm7YoizabhuVnZwnAFCu+o4=";
       type = "gem";
     };
     version = "4.0.5";
@@ -3022,7 +3022,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1rgva7p9gvns2ndnqpw503mbd36i2skkggv0c0h192k8xr481phy";
+      hash = "sha256-Ht6ASO5oihQgYGC/N6cW0Yy26gCFX2ybFdrul+5R++U=";
       type = "gem";
     };
     version = "0.5.6";
@@ -3033,7 +3033,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1wyz41jd4zpjn0v1xsf9j778qx1vfrl24yc20cpmph8k42c4x2w4";
+      hash = "sha256-hItOmCATwVsvA4J5Imh2O3SMzpHJ6R42sPJ+0mQg3/M=";
       type = "gem";
     };
     version = "0.1.2";
@@ -3044,7 +3044,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1a32l4x73hz200cm587bc29q8q9az278syw3x6fkc9d1lv5y0wxa";
+      hash = "sha256-qnPgy6ahJTad6YN7jY74KmGEk2DroFIZAOLDcTqhYqg=";
       type = "gem";
     };
     version = "0.2.2";
@@ -3055,7 +3055,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0p8s7l4pr6hkn0l6rxflsc11alwi1kfg5ysgvsq61lz5l690p6x9";
+      hash = "sha256-qZsLkqHl02Cw3k/78twMkVMVAtPU9WwosBOafAk9Gl0=";
       type = "gem";
     };
     version = "4.1.0";
@@ -3066,7 +3066,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dh7nzjp0fiaqq1jz90nv4nxhc2w359d7c199gmzq965cfps15pd";
+      hash = "sha256-7Zagr2PFJPzrSymw01IZXDDYLdkWpC8Dxio6cOW3BzY=";
       type = "gem";
     };
     version = "0.5.1";
@@ -3076,7 +3076,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1w1ypxa3n6mskkwb00b489314km19l61p5h3bar6zr8cng27c80p";
+      hash = "sha256-FyB2xLMM5W+yWgOWGwxNoU4SRkJkAbD4nLoaO1S/PvA=";
       type = "gem";
     };
     version = "7.3.0";
@@ -3086,7 +3086,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0gzfmcywp1da8nzfqsql2zqi648mfnx6qwkig3cv36n9m0yy676y";
+      hash = "sha256-3hzjPajJmrHZeHFybLp1FRET8RcUa+y+RaqFyz2r7j8=";
       type = "gem";
     };
     version = "0.11.0";
@@ -3096,7 +3096,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1a9www524fl1ykspznz54i0phfqya4x45hqaz67in9dvw1lfwpfr";
+      hash = "sha256-2V3uaOC7JRuP+QrDQjpRHjt4QSTl23/19IE6IgrnPKk=";
       type = "gem";
     };
     version = "2.7.4";
@@ -3106,7 +3106,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "09piyp2pd74klb9wcn0zw4mb5l0k9wzwppxggxi1yi95l2ym3hgv";
+      hash = "sha256-+8FRvaAlRR9if6/fyz9PE9CyKuEfWMbTopOcdsX18SY=";
       type = "gem";
     };
     version = "0.2.0";
@@ -3120,7 +3120,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0cgv8vzp7kl20ip8qdzmrbr1vaaw4mjjy4mksg8k13z4xxfzyqvb";
+      hash = "sha256-a2P/Xe/kjzDR07MSL2UlXKkd8sr1N4xuBILOc/9G+zE=";
       type = "gem";
     };
     version = "1.18.7";
@@ -3130,7 +3130,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1b2h1642jy1xrgyakyzz6bkq43gwp8yvxrs8sww12rms65qi18yq";
+      hash = "sha256-2KMQcTG6ZhE410jnvj26/A2C5zL/+6n8yz14KYgJUKw=";
       type = "gem";
     };
     version = "0.1.2";
@@ -3144,7 +3144,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15lvy06h276jryxg19258b2yqaykf0567sp0n16yipywhbp94860";
+      hash = "sha256-wCCS7oLc3+hNsODqYwpw0yvsxUJFpPC6z9IcAQ3wm5Y=";
       type = "gem";
     };
     version = "4.25.1";
@@ -3155,7 +3155,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0xmz13rb92xy55askn5f3kkmz14qwyyhkdsikk2gd1ydicnaqkh8";
+      hash = "sha256-CE6sLIvNh/bEnFG3Cb3nmIRf5xyu2KlVKb6LtPIIv3Y=";
       type = "gem";
     };
     version = "0.2.3";
@@ -3166,7 +3166,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0v079xkzzr1bjff5z2wlzs0k11nk4b04kgy1p63lwhbl12jl7qz1";
+      hash = "sha256-4eNDpQh0QU6HucG/ScAi04Ywgf6Ui1+ckyvk/2dPB2w=";
       type = "gem";
     };
     version = "1.7.4";
@@ -3176,7 +3176,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ygfbbs3c61d32ymja2k6sznj5pr540cip9z91lhzcvsr4zmffpz";
+      hash = "sha256-/zpXP8l6sw9pSD/dyAAp+RZpvzZTKFm9GC0YNvRa7nk=";
       type = "gem";
     };
     version = "3.3.0";
@@ -3186,7 +3186,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0kp3f8g7g7cbw5vfkmpdv71pphhpcxk3lpc892mj9apkd7ys1y4c";
+      hash = "sha256-jPig/WnzqiSrSIhdOmZnF8J7w9nt1ul24Yuddx5y404=";
       type = "gem";
     };
     version = "3.2.1";
@@ -3197,7 +3197,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0lyf2a8f1w1jk0qrl8h0gsydfalbh19g5k2c6xlq8j1sfzb0ij4d";
+      hash = "sha256-jcgI1nc6SIRpN0zM8lKAiyrXvH4AIpoxmDLw4JASzlM=";
       type = "gem";
     };
     version = "1.0.1";
@@ -3207,7 +3207,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0gwd20smyhxbm687vdikfh1gpi96h8qb1x28s2pdcysf6dm6v0ap";
+      hash = "sha256-V4FtajNOe9au0Ej0sDCCJsX7AnQztn2QqatDXzUQjT8=";
       type = "gem";
     };
     version = "1.1.4";
@@ -3217,7 +3217,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05xqijcf80sza5pnlp1c8whdaay8x5dc13214ngh790zrizgp8q9";
+      hash = "sha256-CaP7fswfpAOfJUGMwFrpyCvVIEcsXGpvUV8D5JiMuBc=";
       type = "gem";
     };
     version = "0.6.1";
@@ -3228,7 +3228,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1vmacvx9q8iwnfbmybi7wlrvz0z47l8j5vgh3cm4pnsb35k95dsa";
+      hash = "sha256-SreSZhlL20sqG/DtIhE95IO/M+UnLl+XszwinPpmqu4=";
       type = "gem";
     };
     version = "4.6.0";
@@ -3243,7 +3243,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1b2da9vgln5hxkdbg1kqmsinabxj2zxfp9imwl7ma4z2dx4k5zhr";
+      hash = "sha256-Gf4ySW/iE1UP5TWm6/oXsi9lo654hrfa7LBY+nZSTaw=";
       type = "gem";
     };
     version = "2.0.1";
@@ -3257,7 +3257,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0azjsmbcs5k6lc030xcgvfjrjvifdrpzq79x1bxjmgss2mw4lfld";
+      hash = "sha256-jTpKeBVavyr7Cj0d/G9uLm6ZpduPdTAAo2YWzVbV8is=";
       type = "gem";
     };
     version = "4.2.9";
@@ -3267,7 +3267,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0c719bfgcszqvk9z47w2p8j2wkz5y35k48ywwas5yxbbh3hm3haa";
+      hash = "sha256-SsFR4YBrdV+04twjMsvw5U8uJLqCH/LT3Phr9txK4TA=";
       type = "gem";
     };
     version = "1.27.0";
@@ -3281,7 +3281,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0i9w8msil4snx5w11ix9b0wf52vjc3r49khy3ddgl1xk890kcxi4";
+      hash = "sha256-JHY2QUKzB/paGx7ORPJgcoviOFipxxB46VYTGnVFPEU=";
       type = "gem";
     };
     version = "3.3.8.0";
@@ -3292,7 +3292,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1sv0r1valv24vkxl0ishzpi4kbsslr7djric0fldpx3z7dyrlj23";
+      hash = "sha256-Q0iafTt/9NuoAyxm2U6mWq9J4v1QR0D73ERsqnbIYOs=";
       type = "gem";
     };
     version = "1.4.1";
@@ -3303,7 +3303,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0xash2gj08dfjvq4hy6l1z22s5v30fhizwgs10d6nviggpxsj7a8";
+      hash = "sha256-SB2p+30vbmsaCPrxH6EDYxctxA/UeEjwlq4hIJ+AWnU=";
       type = "gem";
     };
     version = "0.8.0";
@@ -3314,7 +3314,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "12fm93ljw9fbxmv2krki5k5wkvr7560qy8p4spvb9jiiaqv78fz4";
+      hash = "sha256-5Dt0NlYxyrT21eQij4EpJ+/Jyyxx5il27cslLulI1Yk=";
       type = "gem";
     };
     version = "0.16.2";
@@ -3324,7 +3324,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "029vmc5kbhd9qmq3v2nz7yjhm5xy34gaf69g3ra751q29903gbn4";
+      hash = "sha256-xK43QEoCh3JUHi8Zpx4ZvpcKpT/fij1wxanBNQurOwk=";
       type = "gem";
     };
     version = "0.13.4";
@@ -3334,7 +3334,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ag6p7n5s1s3mcsqw8rzafz5dlanwwqfkh7sb44qlp0dq8bvh73v";
+      hash = "sha256-exy4F8INXIoJWfrA6TDnVtFWvlM/I441q0MHXey55ik=";
       type = "gem";
     };
     version = "0.13.3";
@@ -3344,7 +3344,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1p2gqqrm895fzr9vi8d118zhql67bm8ydjvgqbq1crdnfggzn7kn";
+      hash = "sha256-dh7733O2ZRbwwm/L5lFdx1AMPwqhobhT/q4kVDPGT9w=";
       type = "gem";
     };
     version = "1.5.9";
@@ -3354,7 +3354,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0q5nn4z1lgdx6wjpnpf8gicqr50m6ill7mzx7i4s2qvarkxqlm6n";
+      hash = "sha256-1lSK+8xqY6FJPP3XQ2k0FZSMWXzIXXslN709Gj6xtmA=";
       type = "gem";
     };
     version = "1.6.0";
@@ -3364,7 +3364,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1bqnxwyip623d8pr29rg6m8r0hdg08fpr2yb74f46rn1wgsnxmjr";
+      hash = "sha256-WdZu9ePBZkMcOcuLfB0Cr0GQUTUvJ5EvakOYGz3vFq8=";
       type = "gem";
     };
     version = "0.3.5";
@@ -3375,7 +3375,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1zxnfxjni0r9l2x42fyq0sqpnaf5nakjbap8irgik4kg1h9c6zll";
+      hash = "sha256-lH7DEgxvkhlfjuiqJaeyxSl7sQbYO0G6oCmDaGV3tv8=";
       type = "gem";
     };
     version = "0.6.2";
@@ -3390,7 +3390,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1iavhgs7iahjz28sks5kkml9gr43fx5rpq5l0ql81pkmfv3i0cbi";
+      hash = "sha256-cTEQx3Z13oAoBrTgm0t3g+SXaJ2z6KmR+BKqePSDW8U=";
       type = "gem";
     };
     version = "4.0.4";
@@ -3400,7 +3400,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ybgks9862zmlx71zd4j20ky86fsrp6j6m0az4hzzb1zyaskha57";
+      hash = "sha256-pyg4tfI/rP8h+QpUI83N2hnkJxCStB9Op/ULg5Keb/k=";
       type = "gem";
     };
     version = "1.2.1";
@@ -3410,7 +3410,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14zicq3plqi217w6xahv7b8f7aj5kpxv1j1w98344ix9h5ay3j9b";
+      hash = "sha256-K8nhVYGpR0IGSjzIsPudRarj0Dobqm74CSJiegdm8ZM=";
       type = "gem";
     };
     version = "0.2.0";
@@ -3424,7 +3424,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qsk9q2n4yb80f5mwslxzfzm2ckar25grghk95cj7sbc1p2k3w5s";
+      hash = "sha256-uvAxxQ1s6SNZSRO+/IrIajJRv/udal6LA2h5YgVOU+M=";
       type = "gem";
     };
     version = "0.1.3";
@@ -3434,7 +3434,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0gkhpdjib9zi9i27vd9djrxiwjia03cijmd6q8yj2q1ix403w3nw";
+      hash = "sha256-3A4+AOkxYCE9wqZVGdkAKkoee5YttX1ETPGnFWW7cD4=";
       type = "gem";
     };
     version = "1.4.0";
@@ -3444,7 +3444,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0vslspnp4aki1cw4lwk9d5bmjfqwbf5i2wwgimch8cp14wns409v";
+      hash = "sha256-OwGiLSfhMgRZjY9zEYtbHDtZV2lpcko4C3Eqcu3VVG8=";
       type = "gem";
     };
     version = "1.3.0";
@@ -3458,7 +3458,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ssv704qg75mwlyagdfr9xxbzn1ziyqgzm0x474jkynk8234pm8j";
+      hash = "sha256-EtVLhkDT+inJIR3U/7CPP9i/ek/Ztac85bWchwk4W2s=";
       type = "gem";
     };
     version = "0.15.2";
@@ -3472,7 +3472,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0wpa3jd46h44rjz3hjwl5c0zfx3jav4a64nm8h0g1iwv61yvn2hb";
+      hash = "sha256-Cwq7fTCbx/AARNUSo8hWcnT3ASuUSzi+zIRAQ5oc6nI=";
       type = "gem";
     };
     version = "3.11.0";
@@ -3486,7 +3486,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0xgsr1agv754709fb7x11zn07skmbwlds88sa5s57d7x1apswmkd";
+      hash = "sha256-bVaurwr9tFN0URoh3ShfdeoD7A+hn+USOKSc/VTI+nU=";
       type = "gem";
     };
     version = "1.5.0";
@@ -3500,7 +3500,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1vjrx3yd596zzi42dcaq5xw7hil1921r769dlbz08iniaawlp9c4";
+      hash = "sha256-hKVLuVLRRgT+oi2Zk4NIgUZ4eC9YsSZI/N+k0vzoWe4=";
       type = "gem";
     };
     version = "5.2.3";
@@ -3510,7 +3510,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1f3knlwfwm05sfbaihrxm4g772b79032q14c16q4b38z8bi63qcb";
+      hash = "sha256-i+Fh4kIfjUWwCYwELAZIZ4lzHqk9w6iW0wVU7ji1c7g=";
       type = "gem";
     };
     version = "4.0.7";
@@ -3521,7 +3521,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "11xd3207k5rl6bz0qxhcb3zcr941rhx7ig2f19gxxmdk7s3hcp7j";
+      hash = "sha256-8lwGhz6z1d5fCk68eDrMgaTM/lgMdgz+MjSXeYAYrYc=";
       type = "gem";
     };
     version = "6.6.0";
@@ -3542,7 +3542,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0pxc3lcgnywglv0skzj1r8i4p8mwcj27hlwzwqf8sj2mn3iqyjnd";
+      hash = "sha256-zUqP47BVSI0c5p9TeIRkvKJLIspB/qnBpo97+xgdrF8=";
       type = "gem";
     };
     version = "1.2.1";
@@ -3552,7 +3552,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0byn0c9nkahsl93y9ln5bysq4j31q8xkf2ws42swighxd4lnjzsa";
+      hash = "sha256-Sn9pKWkdvsi1IJoLNzvCYUiCtV/F0uRHohqqaRMD1i8=";
       type = "gem";
     };
     version = "1.8.1";
@@ -3562,7 +3562,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0da64fq3w671qhp7ji1zs84m5lyhalq4khqhbfw5dz0y6mn61dgg";
+      hash = "sha256-77VgbDUe/Fa4WxDDSTBV0NNSCdI/RHkuxOEYPrAjRjU=";
       type = "gem";
     };
     version = "3.1.16";
@@ -3577,7 +3577,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0sniswjyi0yn949l776h7f67rvx5w9f04wh69z5g19vlsnjm98ji";
+      hash = "sha256-UaJUpdV0p/DKTwZyAlzipe98jDvQnEMTSdaD6CXX0Wo=";
       type = "gem";
     };
     version = "4.1.1";
@@ -3591,7 +3591,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1452c1bhh6fdnv17s1z65ajwh08axqnlmkhnr1qyyn2vacb3jz23";
+      hash = "sha256-Q3w5FlNbWO9xyBbOSi3uCgHIpSrmB33Cts0ZCFdgopA=";
       type = "gem";
     };
     version = "2.1.0";
@@ -3602,7 +3602,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0qy4ylhcfdn65a5mz2hly7g9vl0g13p5a0rmm6sc0sih5ilkcnh0";
+      hash = "sha256-AFo2aSwwasC0qTUDVe4ID9Cd3vEUil+LKsY2xyD1xGM=";
       type = "gem";
     };
     version = "2.2.0";
@@ -3613,7 +3613,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "13brkq5xkj6lcdxj3f0k7v28hgrqhqxjlhd4y2vlicy5slgijdzp";
+      hash = "sha256-9zcZH9XFs0i38KRBKjuGOD+IxD4TuCF7Y9TI2QueeY0=";
       type = "gem";
     };
     version = "2.2.1";
@@ -3637,7 +3637,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0h5vr7wd15s4zlhrnrm97b1h5bjdlcd5lvh6x2sl6khgnh21dnxf";
+      hash = "sha256-rtsWBLQPTkO16AZuWhqjTa4CwzqpZpsh/USX0PjJu0A=";
       type = "gem";
     };
     version = "7.2.2.1";
@@ -3652,7 +3652,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0fx9dx1ag0s1lr6lfr34lbx5i1bvn3bhyf3w3mx6h7yz90p725g5";
+      hash = "sha256-5RVxLkjfH2h6HXw4D9ewe4VY+qJkZEdNpkGDp0JvqTs=";
       type = "gem";
     };
     version = "2.2.0";
@@ -3666,7 +3666,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0q55i6mpad20m2x1lg5pkqfpbmmapk0sjsrvr1sqgnj2hb5f5z1m";
+      hash = "sha256-NfziyoJC2od1yDtrqcG8qtZ1HZ63PBq6qEA0dauJpWA=";
       type = "gem";
     };
     version = "1.6.2";
@@ -3685,7 +3685,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "07zy8b88qxx493pc5sfkzvxqj3zcf363r1128n3hsvfx2vqipwg3";
+      hash = "sha256-4/Eb8RbdbQ2HRSKEPMxw7A+J+/7T6cLuSKR3jNBC/h8=";
       type = "gem";
     };
     version = "7.2.2.1";
@@ -3695,7 +3695,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0smwg4mii0fm38pyb5fddbmrdpifwv22zv3d3px2xx497am93503";
+      hash = "sha256-A5SRqjqJ9C76HW3sL8TmLt6W62rNleUvGtWBGCt5vGo=";
       type = "gem";
     };
     version = "3.1.1";
@@ -3705,7 +3705,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "17850wcwkgi30p7yqh60960ypn7yibacjjha0av78zaxwvd3ijs6";
+      hash = "sha256-Rss42uZdfXS2AgpKydSK/tjrgUnAQOzPBSO+yRkHBZ0=";
       type = "gem";
     };
     version = "13.2.1";
@@ -3715,7 +3715,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1zmf31rnpm8553lqwibvv3kkx0v7majm1f341xbxc0bk5sbhp423";
+      hash = "sha256-Q5ALly5zAdZXD2S4UKWqZ4M+59h7RY7pKAXVa3MYrv4=";
       type = "gem";
     };
     version = "0.11.2";
@@ -3726,7 +3726,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0vmy8xgahixcz6hzwy4zdcyn2y6d6ri8dqv5xccgzc1r292019x0";
+      hash = "sha256-oKcARBI5sP8Y62XjhmI2zXhhPWufeP6h+axHqF5Hvm4=";
       type = "gem";
     };
     version = "0.11.1";
@@ -3736,7 +3736,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14w79a121czmvk1s953qfzww30mqjb2zc0k9qhi0ivxxk3hxg6wy";
+      hash = "sha256-npvX4Zi97wgixGkC9sWSuILB+Xd4lKTD3PWzIIJKh5M=";
       type = "gem";
     };
     version = "0.5.5";
@@ -3747,7 +3747,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0q4si2n6m719clr5acb77p6fcryyy9a9xnm90f67n2ir7glk7165";
+      hash = "sha256-xYQz6Ts5CnuMA6nanlTy3mfmzD1nMVUyZSmcaqyImmA=";
       type = "gem";
     };
     version = "7.1.2";
@@ -3758,7 +3758,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1wpslq5nzfaff13kpdzvskx0ag8cspcndgf3gidc2g8zl40msfw7";
+      hash = "sha256-hztdAaEfPcFafMO9ZtnVDD0F+tT7tztHcE65bwum+vI=";
       type = "gem";
     };
     version = "3.9.2";
@@ -3768,7 +3768,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1455yhd1arccrns3ghhvn4dl6gnrf4zn1xxsaa33ffyqrn399216";
+      hash = "sha256-JoiUhs3YOzeGUrr3YD9x2T5DG7Ebwje0zYxlFRr0pZA=";
       type = "gem";
     };
     version = "1.9.0";
@@ -3779,7 +3779,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1xvjskc5xp5x4lgrkxqrn7n4rjzgbbjl9yx3ny74xjckjk4xm832";
+      hash = "sha256-YqDayZSTyU6Ot6P7ROVa78tM7LEZ95kfJb3cXtjUcvc=";
       type = "gem";
     };
     version = "6.13.1";
@@ -3790,7 +3790,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1n2v1lm3a4alh23r1x12blv9qqckas7cncpn4hk3ar3sdym25604";
+      hash = "sha256-BJgiqm96ZDUmJPYyy45Wk2GcNl0i9JCHgFQRNSoNW9g=";
       type = "gem";
     };
     version = "2.15.0";
@@ -3804,7 +3804,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16lj0h6gzmc07xp5rhq5b7c1carajjzmyr27m96c99icg2hfnmi3";
+      hash = "sha256-I1broHgspsRMqkdkX7+UKisW2FkFw1xuP4DV/wwEkpo=";
       type = "gem";
     };
     version = "0.4.0";
@@ -3814,7 +3814,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0iglapqs4av4za9yfaac0lna7s16fq2xn36wpk380m55d8792i6l";
+      hash = "sha256-1ESRDmqlVIDGvNwM2wV2JuijLAVMKeeT+mQrovFV9EU=";
       type = "gem";
     };
     version = "3.6.1";
@@ -3825,7 +3825,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0syhyw1bp9nbb0fvcmm58y1c6iav6xw6b4bzjz1rz2j1d7c012br";
+      hash = "sha256-eYkA2GlBip/Dl3+RZXg3W0XDgkelVrYdWMumuwL30Gs=";
       type = "gem";
     };
     version = "5.4.0";
@@ -3836,7 +3836,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1fsx10xg4n18w9sr1xa128y4yf0jv5zicrj5ff5n0f1crcwywrgf";
+      hash = "sha256-7mXuOcssOGCLc0VmFn/ZEjhPPBJB9ZB14ihY8joIXbs=";
       type = "gem";
     };
     version = "0.24.0";
@@ -3850,7 +3850,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "10438w0y1jbgr205zndvmz6md0mrqazh2j9fr88lvb8hms10pddb";
+      hash = "sha256-q7ULgq4QrU0Ryi5JAb/CuYJWza+72V+AyG/J4AFHg4A=";
       type = "gem";
     };
     version = "3.0.0";
@@ -3861,7 +3861,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "197d1088jw3wl3lfcdj4w4c4da13wsqyd12mj3czvlfw77ig7i7d";
+      hash = "sha256-7cTz4jnc0f3ZkFWE5rHmI6hGGOFENubooHxwiRAI7aQ=";
       type = "gem";
     };
     version = "1.11.0";
@@ -3871,7 +3871,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0qccah61pjvzyyg6mrp27w27dlv6vxlbznzipxjcswl7x3fhsvyb";
+      hash = "sha256-y28N3eiHcs1kv/Hbv2jfZtN2BD/i5mqe93/LGwxUjGE=";
       type = "gem";
     };
     version = "2.10.0";
@@ -3882,7 +3882,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yvm0svcdk6377ng6l00g39ldkjijbqg4whdg2zcsa8hrgbwkz0s";
+      hash = "sha256-GvzJ18sQKc2+eA1y8vCSUc5G03gAUPPsOcPMxrYGdfs=";
       type = "gem";
     };
     version = "0.6.1";
@@ -3898,7 +3898,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qs74yzl58agzx9dgjhcpgmzfn61fqkk33k1js2y5yhlvc5l19im";
+      hash = "sha256-NaZAC9sU+uKFlmGOMSd2wVj367sMytdS/0+hQr8nR+M=";
       type = "gem";
     };
     version = "2.1.0";
@@ -3909,7 +3909,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "195c7yra7amggqj7rir0yr09r4v29c2hgkbkb21mj0jsfs3868mb";
+      hash = "sha256-qyKDhnZaAlmDWHPNBwVLYpOcQPYgx3wkfq+qo7I/rKQ=";
       type = "gem";
     };
     version = "3.0.0";
@@ -3919,7 +3919,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1jmbf6lf7pcyacpb939xjjpn1f84c3nw83dy3p1lwjx0l2ljfif7";
+      hash = "sha256-x0UnqaCgS07DHb4NxO1gBLlgr5Q9jbQuU57d46hxq8o=";
       type = "gem";
     };
     version = "3.4.1";
@@ -3933,7 +3933,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "09l77gfjqb7k0m3kc2gcldzsss7aybf6pgqbxmra2mhrck0720fz";
+      hash = "sha256-3wFxwGQZVqFy7Qu/a9zy6mitf6PsCTZHBfMsLN07hyY=";
       type = "gem";
     };
     version = "6.1.1";
@@ -3943,7 +3943,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1dnfkrk8xx2m8r3r9m2p5xcq57viznyc09k7r3i4jbm758i57lx3";
+      hash = "sha256-o9NTIiqnLkniyGcmwLz9cZ+CWS9X1JRHRlX0jmaezrY=";
       type = "gem";
     };
     version = "3.30.0";
@@ -3953,7 +3953,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1zvli3s4z1hf2l7gyfickm5i3afjrnycc3ihbiax6ji6arpbyf33";
+      hash = "sha256-Yzi/blYmStNVXDAOxrzN0qkRS50sOv8OFQ6GT/SIdP8=";
       type = "gem";
     };
     version = "4.0.2";
@@ -3968,7 +3968,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14xrp8vq6i9zx37vh0yp4h9m0anx9paw200l1r5ad9fmq559346l";
+      hash = "sha256-1JCRSsHVpaZKDhQAwdVN3SpQEyTXA7jP6D9Fgze6uZM=";
       type = "gem";
     };
     version = "3.13.0";
@@ -3979,7 +3979,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1r6zbis0hhbik1ck8kh58qb37d1qwij1x1d2fy4jxkzryh3na4r5";
+      hash = "sha256-JRNlB/T5zy6Jd6KFHmTkOLQzFkYFTjRZmHFBCHRc3+Q=";
       type = "gem";
     };
     version = "3.13.3";
@@ -3993,7 +3993,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0n3cyrhsa75x5wwvskrrqk56jbjgdi2q1zx0irllf0chkgsmlsqf";
+      hash = "sha256-Dmta9ZuQAUdpjqD/gEVsTy5pysQ5T705L70cpWH2bFg=";
       type = "gem";
     };
     version = "3.13.3";
@@ -4007,7 +4007,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1vxxkb2sf2b36d8ca2nq84kjf85fz4x7wqcvb8r6a5hfxxfk69r3";
+      hash = "sha256-IyczXe8OFmUyWpthfjr5riAnJ0HYCsVQM2MJp8Wave8=";
       type = "gem";
     };
     version = "3.13.2";
@@ -4017,7 +4017,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1v6v6xvxcpkrrsrv7v1xgf7sl0d71vcfz1cnrjflpf6r7x3a58yf";
+      hash = "sha256-zqOiRj/ZuEudzJaF79gOpwGqj3s97LOzznle1nc32+w=";
       type = "gem";
     };
     version = "3.13.2";
@@ -4039,7 +4039,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1j572nhgw64baa0dk6ggh8a5jz3x1mz006s2fj07whbqw93ydzcf";
+      hash = "sha256-jv3mR+J4QX6AdEIbAH4NfXxZFILvmdmAUosY/qAVp8g=";
       type = "gem";
     };
     version = "1.75.2";
@@ -4053,7 +4053,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14lf3d9bdr8cv8x3xcn3ijql5x23svk5zy7mdinlzw1f7ch09k73";
+      hash = "sha256-48wEIDsu8E9tbPX4X+bWQ/RCsYzDsj462gzltlIbjpI=";
       type = "gem";
     };
     version = "1.44.1";
@@ -4068,7 +4068,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1h9flnqk2f3llwf8g0mk0fvzzznfj7hsil3qg88m803pi9b06zbg";
+      hash = "sha256-b30DVop3AFQRenjQqOGRzv7/twOzgoccp3Q4MbGlLsE=";
       type = "gem";
     };
     version = "1.25.0";
@@ -4079,7 +4079,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "010m283gk4qgzxkgrldlnrglh8d5fn6zvrzm56wf5abd7x7b8aqw";
+      hash = "sha256-HCu0Tj9tqeK4KfXn/Y11pSFIX7a00fxm/w+T+QYSFQQ=";
       type = "gem";
     };
     version = "1.2.5";
@@ -4093,7 +4093,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1g57fr1r39bfh1r887hp87mawfg3miidagvpqyqq3l0152ya43wr";
+      hash = "sha256-mQ+ivCgB0IGxx3c/1WKs4zmu6kEXHoRygG6lkUN2p7w=";
       type = "gem";
     };
     version = "0.4.0";
@@ -4103,7 +4103,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0r0igmwr22pi3dkkg1p79hjf8mr178qnz83q8fnaj87x7zk3qfyg";
+      hash = "sha256-zzs85j/9IKmsQ3igbzE6IVfkJEznhjdnG/EKkXl9EWQ=";
       type = "gem";
     };
     version = "0.8.4";
@@ -4119,7 +4119,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0xkjb0kvzr4yycfps0vhkkcrjm7iby6bibn6qcsh8fszchnv23ib";
+      hash = "sha256-Kw6xLWRfOwQ1w8auuIxf8VSZ2ZxwA30d857kvydYcnY=";
       type = "gem";
     };
     version = "0.23.14";
@@ -4129,7 +4129,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "08pnghqp15fwylq6w2qh7x1ikkiq87irpy0z03n0gma4gdzzx2qa";
+      hash = "sha256-Cov+f3tE1QfsAB/4m+NBOM4ZQz8QC24w9dyVcDF89iI=";
       type = "gem";
     };
     version = "1.2.3";
@@ -4139,7 +4139,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1jgmhj4srl7cck1ipbjys6q4klcs473gq90bm59baw4j1wpfaxch";
+      hash = "sha256-kHXlLg+ScLVSqQsk/MYhmtFJsNFerhvDZOzQrImE9ck=";
       type = "gem";
     };
     version = "2.5.1";
@@ -4149,7 +4149,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0cwvyb7j47m7wihpfaq7rc47zwwx9k4v7iqd9s1xch5nm53rrz40";
+      hash = "sha256-gPycR6m2QNaDTg3Hs8lMnfN/CMsHK3dh5KceIs/ymzM=";
       type = "gem";
     };
     version = "1.13.0";
@@ -4159,7 +4159,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0rl4ic5pzvrpgd42z0c1s2n3j39c9znksblxxvmhkzrc0ckyg2cm";
+      hash = "sha256-lYnnJwMs/wnr7p0uPe1PLA05rNCBgS9IezfvfwuLhGY=";
       type = "gem";
     };
     version = "0.1.1";
@@ -4173,7 +4173,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14nwdsd73c4ygjb7sfldnndlbzn5yyl02llnlzafmmjwh0d2pla1";
+      hash = "sha256-QdErGoBc1urUp5ZSAaj3xf5Fm7WNOn2WfJ6wcZpu3JI=";
       type = "gem";
     };
     version = "2.2.3";
@@ -4183,7 +4183,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1vz322p8n39hz3b4a9gkmz9y7a5jaz41zrm2ywf31dvkqm03glgz";
+      hash = "sha256-/9E3QMVztzAc96LmH8hXsqjj06/zJUXW+DANi64Q4+8=";
       type = "gem";
     };
     version = "0.0.5";
@@ -4197,7 +4197,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0cs7z80wnr3spia7mdfqq2gn87sljl9hw08cxqsz0yiin8i1xd16";
+      hash = "sha256-JrQeIrIxevA17gwBDhOVVB9kn8DYtXpUvHpkywH6RzM=";
       type = "gem";
     };
     version = "2.5.2";
@@ -4211,7 +4211,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1v3g9nc7k154ii99zm0vxxb4jmkjyqy1v08g51jpsa7cbaz1m4wx";
+      hash = "sha256-nZMavlrsKH1lKA+BHTz2clZJVu8b1J9SjKSEeZhNb+w=";
       type = "gem";
     };
     version = "3.21.1";
@@ -4222,7 +4222,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1vj5yan6srbvkf5vfp9d9b9z8wyygd0zxcy54c35yhkjl6kwd22q";
+      hash = "sha256-WIjGp6FyQl8GI8Wz/kF73nP000otXbeLm3tlbazyRe4=";
       type = "gem";
     };
     version = "0.6.0";
@@ -4232,7 +4232,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05an0wz87vkmqwcwyh5rjiaavydfn5f4q1lixcsqkphzvj7chxw5";
+      hash = "sha256-hXfIjtwf3ok165EGTFyxrvmtVJS5QM8Zx3Xugz4HVhU=";
       type = "gem";
     };
     version = "2.4.1";
@@ -4242,7 +4242,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1b7gcf6pxg4x607bica68dbz22b4kch33yi0ils6x3c8ql9akakz";
+      hash = "sha256-f6qpEsWIjW40jSD6MSCbZAnxV0NGsbgOMJ28fo1j76w=";
       type = "gem";
     };
     version = "1.9.0";
@@ -4252,7 +4252,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0j7qv63p0vqcd838i2iy2f76c3dgwzkiz1d1xkg7n0pbnxj2vb56";
+      hash = "sha256-pqwtZLfrAnve7KGFH+fnrw1mjhM+iogGagxvcIfZ+Eg=";
       type = "gem";
     };
     version = "1.0.5";
@@ -4263,7 +4263,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0p95lhs0jza5l7hqci1isflxakz83xkj97lkvxl919is0lwhv2w0";
+      hash = "sha256-gIsNOQU6ppBo35OeJGcf6E/VqdMxRIbhoUV9CTSkJV0=";
       type = "gem";
     };
     version = "3.7.4";
@@ -4277,7 +4277,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0xw3q46cmahkgyldid5hwyiwacp590zj2vmswlll68ryvmvcp7df";
+      hash = "sha256-rp3Ldt0+I0Mp5bpuIT9I5TLFo+ewtNiofxOqygzBg3c=";
       type = "gem";
     };
     version = "4.0.0";
@@ -4288,7 +4288,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0gpqv48xhl8mb8qqhcifcp0pixn206a7imc07g48armklfqa4q2c";
+      hash = "sha256-TGCisKOzZoXIO4DVeJQBwvZ4wWUuMogxWhVR2BHZ+D4=";
       type = "gem";
     };
     version = "2.4.0";
@@ -4302,7 +4302,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1jks1qjbmqm8f9kvwa81vqj39avaj9wdnzc531xm29a55bb74fps";
+      hash = "sha256-+jpy1ipFJVF7GIV923iSaqs0JN4BKb5ncqjiuiQOeso=";
       type = "gem";
     };
     version = "0.9.2";
@@ -4316,7 +4316,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1cfhb822q3npfqmvd9xx20rwsphfnarrh5bfp88xs6v8rk29zvsd";
+      hash = "sha256-Te+fxMxoG90Rum4VmLOyDl7NMxC9p7YrdtcOLARa0LE=";
       type = "gem";
     };
     version = "3.0.8";
@@ -4327,7 +4327,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0v5zyby5glih0prddxm8wp6gn2glrnvf7y4r64k4iqfpdazdpsa3";
+      hash = "sha256-Q+nbvmrX4UgmMZn447bN9An7zOWo9tbyBTDSV/zyv2w=";
       type = "gem";
     };
     version = "1.6.1";
@@ -4337,7 +4337,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1cd0iriqfsf1z91qg271sm88xjnfd92b832z49p1nd542ka96lfc";
+      hash = "sha256-zFGT1BSkNBtuIl8MtERqzsqOUNXhiIdD+sFph2OOoLE=";
       type = "gem";
     };
     version = "0.4.1";
@@ -4347,7 +4347,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hp7pfs3ilqr5jlpk9vwrnxl9sdqb9kcy9zlgb21iayrpvzpxxka";
+      hash = "sha256-avZ+/77ZqxjEevQnz2ZauOlEu818p3mpLBnTOLS750I=";
       type = "gem";
     };
     version = "0.22.1";
@@ -4358,7 +4358,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0kf6i7xhlb5h0ik4sgi0m87as3w1r2gsjbm39n1ywlj6mxc05d1g";
+      hash = "sha256-L7QCWK9GUu6DTaMuqZ/IgQ+tDqogPk1mBLAsCvuJxk0=";
       type = "gem";
     };
     version = "5.91.0";
@@ -4372,7 +4372,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1c5r1scy8dwfd8r1i37gqqrg84irs180ml8734lqrldzgyxjkxmg";
+      hash = "sha256-r/Ypu3+/0YwpGQfRClDQORL0MsbvjBgyao435JkOubA=";
       type = "gem";
     };
     version = "1.17.2";
@@ -4382,7 +4382,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1bjx55fxiwl6d7s2ia5v19qbcshwnjv7ixhrcm0xpvjyar9dkw2y";
+      hash = "sha256-XvDZUlZe7ttBZRn2eLa0HGq2cAq7qCj0aYby2F0pXa4=";
       type = "gem";
     };
     version = "4.17.3";
@@ -4397,7 +4397,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "198kcbrjxhhzca19yrdcd6jjj9sb51aaic3b0sc3pwjghg3j49py";
+      hash = "sha256-/iYix4NP8juYBmuwqFQoSycppWmsZZ+CYh/CLvNiE6U=";
       type = "gem";
     };
     version = "0.22.0";
@@ -4407,7 +4407,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02zi3rwihp7rlnp9x18c9idnkx7x68w6jmxdhyc0xrhjwrz0pasx";
+      hash = "sha256-XasLfuYS5g6Yh61XaTgy/fRpW0wMhZ6upflcGHke8Qs=";
       type = "gem";
     };
     version = "0.13.1";
@@ -4417,7 +4417,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0a5l0733hj7sk51j81ykfmlk2vd5vaijlq9d5fn165yyx3xii52j";
+      hash = "sha256-UpQY++jeFxOsKy1hKqPapW0xaXXTByRDmfpIOMYBtCg=";
       type = "gem";
     };
     version = "0.1.4";
@@ -4427,7 +4427,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0a9c1mdy12y81ck7mcn9f9i2s2wwzjh1nr92ps354q517zq9dkh8";
+      hash = "sha256-CM6W8D+hYFKGviJlG6D8nAstYnLJsnomC8iL4FsNLCk=";
       type = "gem";
     };
     version = "0.2.3";
@@ -4445,7 +4445,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "002dkzdc1xqhvz5sdnj4vb0apczhs07mnpgq4kkd5dd1ka2pp6af";
+      hash = "sha256-Tpl7hZqhtdLmJPhdWw/Q8LOrwNpE2qbL3xD3wNqfTQA=";
       type = "gem";
     };
     version = "4.1.1";
@@ -4455,7 +4455,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0y2pc7lr979pab5n5lvk3jhsi99fhskl5f2s6004v8sabz51psl3";
+      hash = "sha256-g+obyl9Ko00AMFq4QqeGLqWooRxz02LLUjedlOlhV3g=";
       type = "gem";
     };
     version = "0.3.0";
@@ -4472,7 +4472,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03hhwrjdq3gnh6irzxg15iwsfbg14pwdmxadc5amqg7gx08l5s6x";
+      hash = "sha256-3ehCEejvPFxVYU312vgl4S2neSzh9Z+jgfYN3GTmEA4=";
       type = "gem";
     };
     version = "2.8.5";
@@ -4482,7 +4482,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1iyrjskgxyn8i1679qwkzns85p909aq77cgx2m4fs5ygzysj4hw4";
+      hash = "sha256-hEMitf/PF+1IFf2xc7BKIN2CtP2T43RMiMj6/qaW2cc=";
       type = "gem";
     };
     version = "4.10.1";
@@ -4492,7 +4492,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ndib94d181y5gd7qg515ralb02zri91vd3q94k21fgc4r897cd4";
+      hash = "sha256-pLGTUCbsuSAmSXi0HVLMX4BFVS6hPHzaKz6g0Ehasdk=";
       type = "gem";
     };
     version = "0.4.0";
@@ -4502,7 +4502,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1xr7rwfk7mwxzqcgir0glmyy4j27g6yixfaswsbd2qn6r8c980qf";
+      hash = "sha256-DgOUGMrGYtGW5lq5Hr15R0jifaUP5PgY/p3XMx3PJ/c=";
       type = "gem";
     };
     version = "1.3.2";
@@ -4531,7 +4531,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1hgxw71pmav0sy93dcdq8z32m05asp9ycvkijg2v6a343qw3zl9z";
+      hash = "sha256-P9E/OB5kKLPFk3Fu5tPVqoAqxke4sTaS12CresPh/cE=";
       type = "gem";
     };
     version = "0.54.0";
@@ -4541,7 +4541,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1knf5hnb8m6y41pkayim3vsz36bqlms0q3kvs9inkx9pyjh7mmy6";
+      hash = "sha256-xtd6oPQ39Wlj0nsODHSleJnx9R41ejVvIN5UtCwszs4=";
       type = "gem";
     };
     version = "0.5.12016";
@@ -4552,7 +4552,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0573vgz5ck0hqr8h132ln0hczx53m21h4w42n1p75rj837qjbim1";
+      hash = "sha256-ocYl8RlI5nJusIJwAoOoo/TPILBUjABRxhBMVv7b4xQ=";
       type = "gem";
     };
     version = "2.6.0";
@@ -4569,7 +4569,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0w5l1dsr7mpxf5fi8faq475952mxhp0kzd9w9090hd9140dd232r";
+      hash = "sha256-WQzRGiAhNQgSSDy1P8GFvYqSyiFYORRdcf3Wk3ULtHA=";
       type = "gem";
     };
     version = "1.49.0";
@@ -4583,7 +4583,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0av55ai0nv23z5mhrwj1clmxpgyngk7vk6rh58d4y1ws2y2dqjj2";
+      hash = "sha256-QkrchBeaB08aKjCbuc981r/bK2VB8gxr+UNsC6IqZSs=";
       type = "gem";
     };
     version = "1.0.2";
@@ -4597,7 +4597,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "125pjbfasldlmhk2zwhh4gry4fclcbplnhyxj6da3ck1w38bf5zd";
+      hash = "sha256-7Re30OBhsqGakd1DS+9ilDni8yMQ8i8mrLRRrdySt4g=";
       type = "gem";
     };
     version = "1.8.0";
@@ -4607,7 +4607,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1xblh8332bivml93232hg8qr2rhflq9czvij1bgzrbap2rfljb19";
+      hash = "sha256-KSxJXRZXrfzfCjLuzxKmDmaRMXpQDDESrTsuMQaCdPU=";
       type = "gem";
     };
     version = "3.1.6";
@@ -4618,7 +4618,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0g9l9acknjr2yz8ynfxbcrwx2ws3wh96pfzdb31g66k08v1022m5";
+      hash = "sha256-pQoBwkZgGvPCWO27axLkQ3PReWarO+vR9yJLO5lKND0=";
       type = "gem";
     };
     version = "6.2.0";
@@ -4633,7 +4633,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0nb335cn093qnc3hyb8s4vbgn8apwz019m4dj15hz2y2gmkpdxnw";
+      hash = "sha256-3PZ2Z33Ciw9LkI3UFMDnVyH71iYaLQ8Hs3gkYFkZY1k=";
       type = "gem";
     };
     version = "4.0.3";
@@ -4648,7 +4648,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1g9n2i99y6b5l3x3vp2nk0fss2x0b2gd1h5hynbs2y4ab35jhrsr";
+      hash = "sha256-WWcoy1iKeKGX9bDA0J5YoAutHZhW3D36oGUZn1IUNr0=";
       type = "gem";
     };
     version = "1.0.0";
@@ -4658,7 +4658,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1bmirkz9lfhbykj3x48z1gv0jl1bfz60yscpl0hmjxrdmcihzfai";
+      hash = "sha256-UbkPI6std1khoJdpD8x3K1AJ9gsfkT7k9As6mv7Msa4=";
       type = "gem";
     };
     version = "2.0.0";
@@ -4668,7 +4668,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0fwia5hvc1xz9w7vprzjnsym3v9j5l9ggdvy70jixbvpcpz4acfz";
+      hash = "sha256-3zFF/mV3rx4lOH639xItMu1Rvbby57sPT78HtmFRkTs=";
       type = "gem";
     };
     version = "0.10.3";
@@ -4678,7 +4678,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hbmzfr17ji5ws5x5z3kypmb5irwwss7q7kkad0gs005ibqrxv0a";
+      hash = "sha256-Cuye8YoFAP1AU3MefLTmPMey6vVz/NKL5iXKE7L7dUE=";
       type = "gem";
     };
     version = "1.6.0";
@@ -4688,7 +4688,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1x6kkmsr49y3rnrin91rv8mpc3dhrf3ql08kbccw8yffq61brfrg";
+      hash = "sha256-L7u8gsHOecQZWxMBiofLsA12K9o5JBuzzcMnknWd0/Q=";
       type = "gem";
     };
     version = "1.3.1";
@@ -4698,7 +4698,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nmymd86a0vb39pzj2cwv57avdrl6pl3lf5bsz58q594kqxjkw7f";
+      hash = "sha256-7vApO54kFYzK16s4Oug1NLetTtmcCflvGmsDZVCrvto=";
       type = "gem";
     };
     version = "1.3.2";
@@ -4708,7 +4708,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0sv2y3jmh7snxk0sm8xf0r606aig1zrr64vl64qab4xfkv12zjb2";
+      hash = "sha256-Yskvwp6uk6UwMXQTk/MPLyoDTAauo6rB7FYfWOXwYms=";
       type = "gem";
     };
     version = "0.21.0";
@@ -4718,7 +4718,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0szpapi229v3scrvw1pgy0vpjm7z3qlf58m1198kxn70cs278g96";
+      hash = "sha256-Jj10hGbg2D5RCqGi4ige/1R5N/DvBr4z02MnIeJV92s=";
       type = "gem";
     };
     version = "2.6.0";
@@ -4728,7 +4728,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03p31w5ghqfsbz5mcjzvwgkw3h9lbvbknqvrdliy8pxmn9wz02cm";
+      hash = "sha256-lQnwebK1X+QjbXljO9deNMHB5+P7S1bLX9ph+AoP4w4=";
       type = "gem";
     };
     version = "0.4.3";
@@ -4739,7 +4739,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0y07285g72jdq7s6y4qrcd17ibcxhdx8xqp1f0s1ph207399wi7h";
+      hash = "sha256-8ESe0jhAwBs0cOHijnqDna14QmMZE2/0wU2K8woSB3g=";
       type = "gem";
     };
     version = "3.2.1";
@@ -4750,7 +4750,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1m5fqy7vq6y7bgxmw7jmk7y6pla83m16p7lb41lbqgg53j8x2cds";
+      hash = "sha256-ujHRkRzlPbxoIIuea0IdSNFr/JlVHl77W8cbvI/HrtQ=";
       type = "gem";
     };
     version = "1.6.14";
@@ -4760,7 +4760,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0aik4kmhwwrmkysha7qibi2nyzb4c8kp42bd5vxnf8sf7b53g73g";
+      hash = "sha256-b5w3yjpOI2f7Lm0JcidiZH1vRVwRHwW1nzVzDuskMyo=";
       type = "gem";
     };
     version = "0.6.0";
@@ -4771,7 +4771,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14hi8xiahfrrnydw6g3i30lxvvz90wp4xsrlhx8mabckrcglfv0c";
+      hash = "sha256-DGxHH8uTLVVRhzTrTi4H6e/dKRhxPMObtzk7qGJHEZI=";
       type = "gem";
     };
     version = "0.10.1";
@@ -4781,7 +4781,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "019ir4bcr8fag7dmq7ph6ilpvwjbv4qalip0bz7dlddbd6fk4vjs";
+      hash = "sha256-Wm4ynWmrNdrOX+BGqjDZS/J9aTTwHlzbecqhzBbJMQU=";
       type = "gem";
     };
     version = "0.3.0";
@@ -4792,7 +4792,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0z7gamf6s83wy0yqms3bi4srirn3fc0lc7n65lqanidxcj1xn5qw";
+      hash = "sha256-HBfbg2S9RaswLcYeRgFzw+aYNYlr6Io98HwgbVxV73w=";
       type = "gem";
     };
     version = "1.4.1";
@@ -4803,7 +4803,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16w2g84dzaf3z13gxyzlzbf748kylk5bdgg3n1ipvkvvqy685bwd";
+      hash = "sha256-ja+CjMd7z31jsOO9tsqkfiJy3Pr0+/5G+MOp3wh6gps=";
       type = "gem";
     };
     version = "2.0.6";
@@ -4814,7 +4814,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1apmqsad2y1avffh79f4lfysfppz94fvpyi7lkkj3z8bn60jpm3m";
+      hash = "sha256-ddQrgbEL/SHnpCf6ux1J/16nvaPEpQOd2yp40ZTG9ao=";
       type = "gem";
     };
     version = "4.2.1";
@@ -4824,7 +4824,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1sf6bxvf6x8gihv6j63iakixmdddgls58cpxpg32chckb2l18qcj";
+      hash = "sha256-kmEUqFiTQSbGu/0yVDR9rbXa41RxGGk2jA9143Zfxuk=";
       type = "gem";
     };
     version = "0.0.9.1";
@@ -4834,7 +4834,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1k9r44ynr5xwvgqyc3lxx7915vl14z0cmk0392qbz8krjkhvhcdy";
+      hash = "sha256-vjG44ZR5or+wSAPMysAnge4S0umdDubx27yXbD0hOc0=";
       type = "gem";
     };
     version = "1.10.0";
@@ -4845,7 +4845,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1has87asspm6m9wgqas8ghhhwyf2i1yqrqgrkv47xw7jq3qjmbwc";
+      hash = "sha256-jK8q8cDy8H7InvnhjH2IwnkOIXxIK/x4qqZerdVBWsE=";
       type = "gem";
     };
     version = "3.1.4";
@@ -4855,7 +4855,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ajk6rngypm3chvl6r0vwv36q1931fjqaqhjjya81rakygvlwb1c";
+      hash = "sha256-LCxO9/NT5YCUlxJihaULIwVsxuYbZEM3ZKNe/2w2Uyo=";
       type = "gem";
     };
     version = "4.0.4";
@@ -4866,7 +4866,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0n92l6p4lvkbmb0596dzl57ysmkl33c1z7f9msl42568p1fr1dpn";
+      hash = "sha256-9raQXbjIFEGorsmdH9gYdFbtT6G/mVTAqmtuSq6hIlk=";
       type = "gem";
     };
     version = "1.13.5";
@@ -4876,7 +4876,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0r3d7qms3syx1ijn027vj4fycy5dzh8bwl99i8ykrgyadx01569d";
+      hash = "sha256-LZkSQG/Kvzw9iilRvhD8rXjmHZH7CGBlDN3roSs+bWQ=";
       type = "gem";
     };
     version = "1.11.0";
@@ -4886,7 +4886,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1mif6v3wlfpb69scikpv7i4zq9rhj19px23iym6j8m3wnnh7d2wi";
+      hash = "sha256-kYt2oLV8VCRN9XGIflOQMCf8STz7zsh0Mus6ysc2LtY=";
       type = "gem";
     };
     version = "1.10.0";
@@ -4896,7 +4896,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "04bhfvc25b07jaiaf62yrach7khhr5jlr5bx6nygg8pf11329wp9";
+      hash = "sha256-6fIkRgjuove8NX2VTGXJEM4DmcpeGKeikgesIth2cBE=";
       type = "gem";
     };
     version = "1.0.3";
@@ -4906,7 +4906,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0i1q2xdjam4d7gwwc35lfnz0wyyzvnca0zslcfxm9fabml9n83kh";
+      hash = "sha256-cA5kE61LuVS7Y1R/oJjd33sOvnW0DMb5O41UJVsXOEQ=";
       type = "gem";
     };
     version = "0.16.11";
@@ -4916,7 +4916,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0qlcxzn8pnql34pcdrkd20kdla3k6n2sspaxp3lwwx8a87jnzbc3";
+      hash = "sha256-g61v5UEKdc7puF1drYU1cyjaJhBt5sYuGRTbi+zvjGI=";
       type = "gem";
     };
     version = "0.2.0";
@@ -4931,7 +4931,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ag06gal14r3rlcv0c951w1a9wb0d04mk5pz2v0f71q9fzwxwwmi";
+      hash = "sha256-sXLe+XcJh+PAFv+WWQloYPGkAg8lMbAZzSOTQNUz4Kk=";
       type = "gem";
     };
     version = "7.0.0";
@@ -4941,7 +4941,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "12d9n8hll67j737ym2zw4v23cn4vxyfkb6vyv1rzpwv6y6a3qbdl";
+      hash = "sha256-tC08lPFm8/tz2H6bNZ3vm1g2xCb8i+rPOPIYSiGyqYk=";
       type = "gem";
     };
     version = "1.9.1";
@@ -4955,7 +4955,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1d26l4qn55ivzahbc7fwc4k4z3j7wzym05i9n77i4mslrpr9jv85";
+      hash = "sha256-BW2Z8s1UVxLPsSkWUP3nR45PJmHcHbag+juWYjGhRrQ=";
       type = "gem";
     };
     version = "0.7.7";
@@ -4965,7 +4965,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hc2g9qps8lmhibl5baa91b4qx8wqw872rgwagml78ydj8qacsqw";
+      hash = "sha256-HGumMJLNo0PrU/xlcRDHHHVMVkhKrUJXhJUifXF6gkE=";
       type = "gem";
     };
     version = "0.1.5";
@@ -4975,7 +4975,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0wzp988qlq2c88m7ic5nvsarxmgihs5qv3s1x4mvglmjdyvpzq0s";
+      hash = "sha256-GuB/t2+y0rcr6UGPjYuG8dWeld62sHgqQkxgihFK93M=";
       type = "gem";
     };
     version = "6.0.1";
@@ -4993,7 +4993,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1lslz1kfb8jnd1ilgg02qx0p0y6yiq8wwk84mgg2ghh58lxsgiwc";
+      hash = "sha256-jMenO0UFwifeqwRNzhGO3nhwQccCvEdjaFai5Wb4VNM=";
       type = "gem";
     };
     version = "1.27.0";
@@ -5003,7 +5003,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1jmxq0dv2q4qs628cykrhsm9piysjsacbq5blsf35a0fj015bw7l";
+      hash = "sha256-9PBVApAOqDKcpqvgxZSW2sebqoZ5eoaE0ZhgsRvAvco=";
       type = "gem";
     };
     version = "0.2.2";
@@ -5013,7 +5013,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14k9lb9a60r9z2zcqg08by9iljrrgjxdkbd91gw17rkqkqwi1sd6";
+      hash = "sha256-pukQOZ545hP4C6mt2bp8OUsak18IPMy++CkDo9KiaZI=";
       type = "gem";
     };
     version = "0.9.37";
@@ -5024,7 +5024,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03lklm47k6k294ww97x6zpvlqlyjm5q8jidrixhil622r4cld6m1";
+      hash = "sha256-oZpGGclCGBphj7lFiXCp0lNM9/2mn8Q5SWKaeUilkw4=";
       type = "gem";
     };
     version = "0.1.0";
@@ -5034,7 +5034,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "10cpfdswql21vildiin0q7drg5zfzf2sahnk9hv3nyzzjqwj2bdx";
+      hash = "sha256-vS0hOZb/ezs2TNNCpYX77peX28HAxtho3EFQzHVzl4E=";
       type = "gem";
     };
     version = "2.6.18";
@@ -5044,7 +5044,7 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1hc87pbmgc53lksa1aql61kxn9d2kjzmlhnjxa5rcn01qhm3pkvg";
+      hash = "sha256-b887KsQBWJaL6tJCWr+coiXbZzAUq6D0pKOwV9c9iME=";
       type = "gem";
     };
     version = "1.5.5";
