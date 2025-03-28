From: "Hritwik" <hritwiksinghal@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bookstack: 24.12.1 -> 25.02.1
Date: Fri, 28 Mar 2025 18:39:10 +0000
Message-ID: <394074.patch.e3045abc173d@nixpkgs.nixlore.dev>
In-Reply-To: <394074@nixpkgs.nixlore.dev>
References: <394074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394074/commits/e3045abc173d60f3a7ba9a053b053ca8bcee6be9
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-apps/bookstack/composition.nix        |   4 +-
 pkgs/servers/web-apps/bookstack/default.nix   |   4 +-
 .../web-apps/bookstack/php-packages.nix       | 344 +++++++++---------
 3 files changed, 167 insertions(+), 185 deletions(-)

diff --git a/pkgs/servers/web-apps/bookstack/composition.nix b/pkgs/servers/web-apps/bookstack/composition.nix
index dc9f2f6f6c20..938847416b5d 100644
--- a/pkgs/servers/web-apps/bookstack/composition.nix
+++ b/pkgs/servers/web-apps/bookstack/composition.nix
@@ -1,5 +1,7 @@
 {
-  pkgs ? import <nixpkgs> { inherit system; },
+  pkgs ? import <nixpkgs> {
+    inherit system;
+  },
   system ? builtins.currentSystem,
   noDev ? false,
   php ? pkgs.php,
diff --git a/pkgs/servers/web-apps/bookstack/default.nix b/pkgs/servers/web-apps/bookstack/default.nix
index f52cc3c3ef0e..f734458fd20a 100644
--- a/pkgs/servers/web-apps/bookstack/default.nix
+++ b/pkgs/servers/web-apps/bookstack/default.nix
@@ -27,13 +27,13 @@ let
 in
 package.override rec {
   pname = "bookstack";
-  version = "24.12.1";
+  version = "25.02.1";
 
   src = fetchFromGitHub {
     owner = "bookstackapp";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-uuek56256NCIhvvLYTHgbRBea66SUg+9xnfcOsK5Bo0=";
+    sha256 = "1ybw1pq13z39micdwzxcclmwq654agml7hchp1z67pgbk1m5jn6b";
   };
 
   meta = with lib; {
diff --git a/pkgs/servers/web-apps/bookstack/php-packages.nix b/pkgs/servers/web-apps/bookstack/php-packages.nix
index f0f6529d1c80..f85690c79a30 100644
--- a/pkgs/servers/web-apps/bookstack/php-packages.nix
+++ b/pkgs/servers/web-apps/bookstack/php-packages.nix
@@ -22,10 +22,10 @@ let
     "aws/aws-sdk-php" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "aws-aws-sdk-php-0f8b3f63ba7b296afedcb3e6a43ce140831b9400";
+        name = "aws-aws-sdk-php-2ad93ef447289da27892707efa683c1ae7ced85f";
         src = fetchurl {
-          url = "https://api.github.com/repos/aws/aws-sdk-php/zipball/0f8b3f63ba7b296afedcb3e6a43ce140831b9400";
-          sha256 = "1fccvd3mp1q180980y2ri0iy55mrzcv3yc1kiwiz4dm2lswzi2n8";
+          url = "https://api.github.com/repos/aws/aws-sdk-php/zipball/2ad93ef447289da27892707efa683c1ae7ced85f";
+          sha256 = "0mc72zzqd3yrksdm1qj9xic5nxncds6r7wjx0bkyd4dagpqi113g";
         };
       };
     };
@@ -42,20 +42,20 @@ let
     "brick/math" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "brick-math-f510c0a40911935b77b86859eb5223d58d660df1";
+        name = "brick-math-866551da34e9a618e64a819ee1e01c20d8a588ba";
         src = fetchurl {
-          url = "https://api.github.com/repos/brick/math/zipball/f510c0a40911935b77b86859eb5223d58d660df1";
-          sha256 = "1cgj6qfjjl76jyjxxkdmnzl0sc8y3pkvcw91lpjdlp4jnqlq31by";
+          url = "https://api.github.com/repos/brick/math/zipball/866551da34e9a618e64a819ee1e01c20d8a588ba";
+          sha256 = "1iam7m0yz09bk0qh59sqnibrfpr0sq9gw4zp41cpqfwq5i080hhd";
         };
       };
     };
     "carbonphp/carbon-doctrine-types" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "carbonphp-carbon-doctrine-types-99f76ffa36cce3b70a4a6abce41dba15ca2e84cb";
+        name = "carbonphp-carbon-doctrine-types-18ba5ddfec8976260ead6e866180bd5d2f71aa1d";
         src = fetchurl {
-          url = "https://api.github.com/repos/CarbonPHP/carbon-doctrine-types/zipball/99f76ffa36cce3b70a4a6abce41dba15ca2e84cb";
-          sha256 = "0vkhwbprqlcg4awdknaycbfydb4spk7vd1v0nxbq06zx22dmphaz";
+          url = "https://api.github.com/repos/CarbonPHP/carbon-doctrine-types/zipball/18ba5ddfec8976260ead6e866180bd5d2f71aa1d";
+          sha256 = "04vcxjgynvjaz3k1lws1a8cydxiw8blb4iz2xkawq8579rxdiq7v";
         };
       };
     };
@@ -79,46 +79,6 @@ let
         };
       };
     };
-    "doctrine/cache" = {
-      targetDir = "";
-      src = composerEnv.buildZipPackage {
-        name = "doctrine-cache-1ca8f21980e770095a31456042471a57bc4c68fb";
-        src = fetchurl {
-          url = "https://api.github.com/repos/doctrine/cache/zipball/1ca8f21980e770095a31456042471a57bc4c68fb";
-          sha256 = "1p8ia9g3mqz71bv4x8q1ng1fgcidmyksbsli1fjbialpgjk9k1ss";
-        };
-      };
-    };
-    "doctrine/dbal" = {
-      targetDir = "";
-      src = composerEnv.buildZipPackage {
-        name = "doctrine-dbal-61446f07fcb522414d6cfd8b1c3e5f9e18c579ba";
-        src = fetchurl {
-          url = "https://api.github.com/repos/doctrine/dbal/zipball/61446f07fcb522414d6cfd8b1c3e5f9e18c579ba";
-          sha256 = "0sxl6xf9svrz4pda9x3zpygfqr6m0x96yixjim6mqi8mx4xxayv9";
-        };
-      };
-    };
-    "doctrine/deprecations" = {
-      targetDir = "";
-      src = composerEnv.buildZipPackage {
-        name = "doctrine-deprecations-dfbaa3c2d2e9a9df1118213f3b8b0c597bb99fab";
-        src = fetchurl {
-          url = "https://api.github.com/repos/doctrine/deprecations/zipball/dfbaa3c2d2e9a9df1118213f3b8b0c597bb99fab";
-          sha256 = "1qydhnf94wgjlrgzydjcz31rr5f87pg3vlkkd0gynggw1ycgkkcg";
-        };
-      };
-    };
-    "doctrine/event-manager" = {
-      targetDir = "";
-      src = composerEnv.buildZipPackage {
-        name = "doctrine-event-manager-b680156fa328f1dfd874fd48c7026c41570b9c6e";
-        src = fetchurl {
-          url = "https://api.github.com/repos/doctrine/event-manager/zipball/b680156fa328f1dfd874fd48c7026c41570b9c6e";
-          sha256 = "135zcwnlfijxzv3x5qn1zs3jmybs1n2q64pbs5gbjwmsdgrxhzsi";
-        };
-      };
-    };
     "doctrine/inflector" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
@@ -142,20 +102,20 @@ let
     "dompdf/dompdf" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "dompdf-dompdf-fbc7c5ee5d94f7a910b78b43feb7931b7f971b59";
+        name = "dompdf-dompdf-a51bd7a063a65499446919286fb18b518177155a";
         src = fetchurl {
-          url = "https://api.github.com/repos/dompdf/dompdf/zipball/fbc7c5ee5d94f7a910b78b43feb7931b7f971b59";
-          sha256 = "0pm5nkk44z5walc494g907w6s0n8njq62bbr2sr5akcdic4wwshs";
+          url = "https://api.github.com/repos/dompdf/dompdf/zipball/a51bd7a063a65499446919286fb18b518177155a";
+          sha256 = "1b45fla6finix51vzmrml19ncwfl07bi3rq43krl73jcrx8h83nn";
         };
       };
     };
     "dompdf/php-font-lib" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "dompdf-php-font-lib-991d6a954f6bbd7e41022198f00586b230731441";
+        name = "dompdf-php-font-lib-6137b7d4232b7f16c882c75e4ca3991dbcf6fe2d";
         src = fetchurl {
-          url = "https://api.github.com/repos/dompdf/php-font-lib/zipball/991d6a954f6bbd7e41022198f00586b230731441";
-          sha256 = "03k37d1dswzgmsjzzmhyavvbs46jara7v976cxmbs89by48kngmj";
+          url = "https://api.github.com/repos/dompdf/php-font-lib/zipball/6137b7d4232b7f16c882c75e4ca3991dbcf6fe2d";
+          sha256 = "0ss6xw6kvlpkv7vz1v17a71hp1mrja41qlm1qiwm2k0p3zgvwabk";
         };
       };
     };
@@ -182,20 +142,20 @@ let
     "egulias/email-validator" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "egulias-email-validator-ebaaf5be6c0286928352e054f2d5125608e5405e";
+        name = "egulias-email-validator-b115554301161fa21467629f1e1391c1936de517";
         src = fetchurl {
-          url = "https://api.github.com/repos/egulias/EmailValidator/zipball/ebaaf5be6c0286928352e054f2d5125608e5405e";
-          sha256 = "02n4sh0gywqzsl46n9q8hqqgiyva2gj4lxdz9fw4pvhkm1s27wd6";
+          url = "https://api.github.com/repos/egulias/EmailValidator/zipball/b115554301161fa21467629f1e1391c1936de517";
+          sha256 = "0qnd4pc6hk47vr8vilafw4cpzxjgfjyipaml6vp6mdr8zmjnk1d1";
         };
       };
     };
     "firebase/php-jwt" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "firebase-php-jwt-30c19ed0f3264cb660ea496895cfb6ef7ee3653b";
+        name = "firebase-php-jwt-8f718f4dfc9c5d5f0c994cdfd103921b43592712";
         src = fetchurl {
-          url = "https://api.github.com/repos/firebase/php-jwt/zipball/30c19ed0f3264cb660ea496895cfb6ef7ee3653b";
-          sha256 = "1hyf7g7i1bwv5yd53dg3g6c5f4r8cniynys4y4dwqavl5v92lgkn";
+          url = "https://api.github.com/repos/firebase/php-jwt/zipball/8f718f4dfc9c5d5f0c994cdfd103921b43592712";
+          sha256 = "0ylh24xfn32sjmwxpgm52s2byzdz9azqhf7ig66w2n44sg0wwrfg";
         };
       };
     };
@@ -252,100 +212,100 @@ let
     "guzzlehttp/uri-template" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "guzzlehttp-uri-template-ecea8feef63bd4fef1f037ecb288386999ecc11c";
+        name = "guzzlehttp-uri-template-30e286560c137526eccd4ce21b2de477ab0676d2";
         src = fetchurl {
-          url = "https://api.github.com/repos/guzzle/uri-template/zipball/ecea8feef63bd4fef1f037ecb288386999ecc11c";
-          sha256 = "0r3cbb2pgsy4nawbylc0nbski2r9dkl335ay5m4i82yglspl9zz4";
+          url = "https://api.github.com/repos/guzzle/uri-template/zipball/30e286560c137526eccd4ce21b2de477ab0676d2";
+          sha256 = "0270l6ab9i7m991xm4l9ygclws4z1gcf2d3j83ydywlkxppixwj5";
         };
       };
     };
     "intervention/gif" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "intervention-gif-42c131a31b93c440ad49061b599fa218f06f93be";
+        name = "intervention-gif-6addac2c68b4bc0e37d0d3ccedda57eb84729c49";
         src = fetchurl {
-          url = "https://api.github.com/repos/Intervention/gif/zipball/42c131a31b93c440ad49061b599fa218f06f93be";
-          sha256 = "00144rc5wig0d594m2xvpwr2nd28z2xr4s7rcgcqg0iyf6d4xnwy";
+          url = "https://api.github.com/repos/Intervention/gif/zipball/6addac2c68b4bc0e37d0d3ccedda57eb84729c49";
+          sha256 = "126z8dpxqwq3ipkyzfa79yshyxip0m2vgj3pcmnk4snyyic5d7f1";
         };
       };
     };
     "intervention/image" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "intervention-image-b496d1f6b9f812f96166623358dfcafb8c3b1683";
+        name = "intervention-image-ebbb711871fb261c064cf4c422f5f3c124fe1842";
         src = fetchurl {
-          url = "https://api.github.com/repos/Intervention/image/zipball/b496d1f6b9f812f96166623358dfcafb8c3b1683";
-          sha256 = "0mkcwbkp6g36irngcdaf13zs2ddhkjjy19szd45xvnrgi815szak";
+          url = "https://api.github.com/repos/Intervention/image/zipball/ebbb711871fb261c064cf4c422f5f3c124fe1842";
+          sha256 = "13vd4g2vbi6nfff6w9ah70bf8sn2scsdqasa89xkyq1ihcfyr4jl";
         };
       };
     };
     "knplabs/knp-snappy" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "knplabs-knp-snappy-98468898b50c09f26d56d905b79b0f52a2215da6";
+        name = "knplabs-knp-snappy-3dd138e9e47de91cd2e056c5e6e1a0dd72547ee7";
         src = fetchurl {
-          url = "https://api.github.com/repos/KnpLabs/snappy/zipball/98468898b50c09f26d56d905b79b0f52a2215da6";
-          sha256 = "158fsqrnqw0my381f8cfvy5savcvlmpazfbn8j5ds26mldv59csa";
+          url = "https://api.github.com/repos/KnpLabs/snappy/zipball/3dd138e9e47de91cd2e056c5e6e1a0dd72547ee7";
+          sha256 = "0r2a5j5jr10q046vgvcx7nlpb3znwm6z94w1kr4nvrinwvpdyc6h";
         };
       };
     };
     "laravel/framework" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "laravel-framework-f132b23b13909cc22c615c01b0c5640541c3da0c";
+        name = "laravel-framework-f85216c82cbd38b66d67ebd20ea762cb3751a4b4";
         src = fetchurl {
-          url = "https://api.github.com/repos/laravel/framework/zipball/f132b23b13909cc22c615c01b0c5640541c3da0c";
-          sha256 = "1jcj7cy0hhnx1h69c5sbj193sd43azgjcg89vmzn271z20nbq2bp";
+          url = "https://api.github.com/repos/laravel/framework/zipball/f85216c82cbd38b66d67ebd20ea762cb3751a4b4";
+          sha256 = "1kh7hwpkmk3widpzd1ycrs85hrhvmsmk8ar18w7mc40x4a61301m";
         };
       };
     };
     "laravel/prompts" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "laravel-prompts-7b4029a84c37cb2725fc7f011586e2997040bc95";
+        name = "laravel-prompts-57b8f7efe40333cdb925700891c7d7465325d3b1";
         src = fetchurl {
-          url = "https://api.github.com/repos/laravel/prompts/zipball/7b4029a84c37cb2725fc7f011586e2997040bc95";
-          sha256 = "0fzww2cdpm5l6smas1kw47wh9j0w72z00bb8ahxyzlz0gl4k7jz8";
+          url = "https://api.github.com/repos/laravel/prompts/zipball/57b8f7efe40333cdb925700891c7d7465325d3b1";
+          sha256 = "0nab0qqwkqznyfh856kwgakiwgvp9kjdx3k6s0yq076fa3mjix7q";
         };
       };
     };
     "laravel/serializable-closure" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "laravel-serializable-closure-4f48ade902b94323ca3be7646db16209ec76be3d";
+        name = "laravel-serializable-closure-f379c13663245f7aa4512a7869f62eb14095f23f";
         src = fetchurl {
-          url = "https://api.github.com/repos/laravel/serializable-closure/zipball/4f48ade902b94323ca3be7646db16209ec76be3d";
-          sha256 = "0bky5s0lhi52d50jvns0844v9fcjlrf95df4mxrz17rkffix3h5w";
+          url = "https://api.github.com/repos/laravel/serializable-closure/zipball/f379c13663245f7aa4512a7869f62eb14095f23f";
+          sha256 = "0k1krsgjnd815z0i7wi4j66c1j2809ah075a9zh6s31c0g34wz2b";
         };
       };
     };
     "laravel/socialite" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "laravel-socialite-40a2dc98c53d9dc6d55eadb0d490d3d72b73f1bf";
+        name = "laravel-socialite-7809dc71250e074cd42970f0f803f2cddc04c5de";
         src = fetchurl {
-          url = "https://api.github.com/repos/laravel/socialite/zipball/40a2dc98c53d9dc6d55eadb0d490d3d72b73f1bf";
-          sha256 = "0bdc7z06yn7n17bhagp3b0a0q5639yy9766vzbd0sxjllnyviq4l";
+          url = "https://api.github.com/repos/laravel/socialite/zipball/7809dc71250e074cd42970f0f803f2cddc04c5de";
+          sha256 = "0bb8865a6vn2xli391dc559m7r6ld4d7gnnnrrwv438rxrj9ck6f";
         };
       };
     };
     "laravel/tinker" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "laravel-tinker-ba4d51eb56de7711b3a37d63aa0643e99a339ae5";
+        name = "laravel-tinker-22177cc71807d38f2810c6204d8f7183d88a57d3";
         src = fetchurl {
-          url = "https://api.github.com/repos/laravel/tinker/zipball/ba4d51eb56de7711b3a37d63aa0643e99a339ae5";
-          sha256 = "1zwfb4qcy254fbfzv0y6vijmr5309qi419mppmzd3x68bhwbqqhx";
+          url = "https://api.github.com/repos/laravel/tinker/zipball/22177cc71807d38f2810c6204d8f7183d88a57d3";
+          sha256 = "0k3ar3dy5l1wv9djhy6rz97p22ncciz7gmr0vb87zanisihra12l";
         };
       };
     };
     "league/commonmark" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "league-commonmark-b650144166dfa7703e62a22e493b853b58d874b0";
+        name = "league-commonmark-d990688c91cedfb69753ffc2512727ec646df2ad";
         src = fetchurl {
-          url = "https://api.github.com/repos/thephpleague/commonmark/zipball/b650144166dfa7703e62a22e493b853b58d874b0";
-          sha256 = "0ggjlpjdjvk9dxdav2264j7ycazsg6s5wlzmv8ihv375wi20dg5g";
+          url = "https://api.github.com/repos/thephpleague/commonmark/zipball/d990688c91cedfb69753ffc2512727ec646df2ad";
+          sha256 = "139lmk7kr0kapsx3hj3wypmfkrnlwf8k1c9x34k5aqi8hwk1xzyf";
         };
       };
     };
@@ -412,20 +372,40 @@ let
     "league/oauth1-client" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "league-oauth1-client-d6365b901b5c287dd41f143033315e2f777e1167";
+        name = "league-oauth1-client-f9c94b088837eb1aae1ad7c4f23eb65cc6993055";
         src = fetchurl {
-          url = "https://api.github.com/repos/thephpleague/oauth1-client/zipball/d6365b901b5c287dd41f143033315e2f777e1167";
-          sha256 = "0hkh8l7884g8ssja1biwfb59x0jj951lwk6kmiacjqvyvzs07qmx";
+          url = "https://api.github.com/repos/thephpleague/oauth1-client/zipball/f9c94b088837eb1aae1ad7c4f23eb65cc6993055";
+          sha256 = "02pn0sgfr9f3czx1vkn2r47zmpb4g5kq4kycnqdakkmdbh4wr4ym";
         };
       };
     };
     "league/oauth2-client" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "league-oauth2-client-160d6274b03562ebeb55ed18399281d8118b76c8";
+        name = "league-oauth2-client-9df2924ca644736c835fc60466a3a60390d334f9";
         src = fetchurl {
-          url = "https://api.github.com/repos/thephpleague/oauth2-client/zipball/160d6274b03562ebeb55ed18399281d8118b76c8";
-          sha256 = "1vyd8c64armlaf9zmpjx2gy0nvv4mhzy5qk9k26k75wa9ffh482s";
+          url = "https://api.github.com/repos/thephpleague/oauth2-client/zipball/9df2924ca644736c835fc60466a3a60390d334f9";
+          sha256 = "1v94vm5p7qss13k5c7p7g8m8l159q2w7mys99qkzlmnh0zf7a6rd";
+        };
+      };
+    };
+    "league/uri" = {
+      targetDir = "";
+      src = composerEnv.buildZipPackage {
+        name = "league-uri-81fb5145d2644324614cc532b28efd0215bda430";
+        src = fetchurl {
+          url = "https://api.github.com/repos/thephpleague/uri/zipball/81fb5145d2644324614cc532b28efd0215bda430";
+          sha256 = "0aszqkywpvclrqw2pdm3chjjidv8k73arcqjdhv078n0yzrlq5ar";
+        };
+      };
+    };
+    "league/uri-interfaces" = {
+      targetDir = "";
+      src = composerEnv.buildZipPackage {
+        name = "league-uri-interfaces-08cfc6c4f3d811584fb09c37e2849e6a7f9b0742";
+        src = fetchurl {
+          url = "https://api.github.com/repos/thephpleague/uri-interfaces/zipball/08cfc6c4f3d811584fb09c37e2849e6a7f9b0742";
+          sha256 = "18fhgrfl3vfnl64pqj4ak2gqg3hzn1vfpsfdaxzppjdyqrvpmr2g";
         };
       };
     };
@@ -442,10 +422,10 @@ let
     "monolog/monolog" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "monolog-monolog-32e515fdc02cdafbe4593e30a9350d486b125b67";
+        name = "monolog-monolog-aef6ee73a77a66e404dd6540934a9ef1b3c855b4";
         src = fetchurl {
-          url = "https://api.github.com/repos/Seldaek/monolog/zipball/32e515fdc02cdafbe4593e30a9350d486b125b67";
-          sha256 = "0bj9mzh8a08y672fbwmmgxp8ma1n2cjcs37bjv2wy9pcnr28562p";
+          url = "https://api.github.com/repos/Seldaek/monolog/zipball/aef6ee73a77a66e404dd6540934a9ef1b3c855b4";
+          sha256 = "1p926il809sfz64g07x7nfa7a9z5llpvyaxc2gah5shmfg8dza3d";
         };
       };
     };
@@ -462,10 +442,10 @@ let
     "nesbot/carbon" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "nesbot-carbon-afd46589c216118ecd48ff2b95d77596af1e57ed";
+        name = "nesbot-carbon-ff2f20cf83bd4d503720632ce8a426dc747bf7fd";
         src = fetchurl {
-          url = "https://api.github.com/repos/briannesbitt/Carbon/zipball/afd46589c216118ecd48ff2b95d77596af1e57ed";
-          sha256 = "17sz76kydaf5n74qgqz36yxbmg4lwcbcv6kpjxrqfqfrb65sz5b6";
+          url = "https://api.github.com/repos/CarbonPHP/carbon/zipball/ff2f20cf83bd4d503720632ce8a426dc747bf7fd";
+          sha256 = "16ihfi8r13lcl6xczc78zxrqkg4h72q9bf0nnfwcvjayivqbqxkq";
         };
       };
     };
@@ -492,20 +472,20 @@ let
     "nikic/php-parser" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "nikic-php-parser-8eea230464783aa9671db8eea6f8c6ac5285794b";
+        name = "nikic-php-parser-447a020a1f875a434d62f2a401f53b82a396e494";
         src = fetchurl {
-          url = "https://api.github.com/repos/nikic/PHP-Parser/zipball/8eea230464783aa9671db8eea6f8c6ac5285794b";
-          sha256 = "1afglrsixmhjb4s5zpvw1y1mayjii6fbb22cfb6c96i84d3sjlc6";
+          url = "https://api.github.com/repos/nikic/PHP-Parser/zipball/447a020a1f875a434d62f2a401f53b82a396e494";
+          sha256 = "036m3siss8wsmqdwnvkhpfl7ayj44sw5nz5jhsdj1zzl96w4f7xa";
         };
       };
     };
     "nunomaduro/termwind" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "nunomaduro-termwind-5369ef84d8142c1d87e4ec278711d4ece3cbf301";
+        name = "nunomaduro-termwind-52915afe6a1044e8b9cee1bcff836fb63acf9cda";
         src = fetchurl {
-          url = "https://api.github.com/repos/nunomaduro/termwind/zipball/5369ef84d8142c1d87e4ec278711d4ece3cbf301";
-          sha256 = "18n79xd3pp3mim5dkhjlgp6xbsyfrvps6cfwkb2hykf5gbk0n0lh";
+          url = "https://api.github.com/repos/nunomaduro/termwind/zipball/52915afe6a1044e8b9cee1bcff836fb63acf9cda";
+          sha256 = "0bb0c47kckpv2wla8wpp9wqf2zf3ifi0amcrs3kmcfxpcp5ckbkr";
         };
       };
     };
@@ -552,10 +532,10 @@ let
     "phpseclib/phpseclib" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "phpseclib-phpseclib-db92f1b1987b12b13f248fe76c3a52cadb67bb98";
+        name = "phpseclib-phpseclib-709ec107af3cb2f385b9617be72af8cf62441d02";
         src = fetchurl {
-          url = "https://api.github.com/repos/phpseclib/phpseclib/zipball/db92f1b1987b12b13f248fe76c3a52cadb67bb98";
-          sha256 = "0121b5ysn2wj9x5pibil2d0fqvy0b1wpywr7r7y5n2n5bnmq1p6i";
+          url = "https://api.github.com/repos/phpseclib/phpseclib/zipball/709ec107af3cb2f385b9617be72af8cf62441d02";
+          sha256 = "0r1cm74vvq25q6nlm3j3p26053r5phki5x8b9dczjgr8dxhf9ja1";
         };
       };
     };
@@ -579,16 +559,6 @@ let
         };
       };
     };
-    "psr/cache" = {
-      targetDir = "";
-      src = composerEnv.buildZipPackage {
-        name = "psr-cache-aa5030cfa5405eccfdcb1083ce040c2cb8d253bf";
-        src = fetchurl {
-          url = "https://api.github.com/repos/php-fig/cache/zipball/aa5030cfa5405eccfdcb1083ce040c2cb8d253bf";
-          sha256 = "07rnyjwb445sfj30v5ny3gfsgc1m7j7cyvwjgs2cm9slns1k1ml8";
-        };
-      };
-    };
     "psr/clock" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
@@ -672,10 +642,10 @@ let
     "psy/psysh" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "psy-psysh-2fd717afa05341b4f8152547f142cd2f130f6818";
+        name = "psy-psysh-85057ceedee50c49d4f6ecaff73ee96adb3b3625";
         src = fetchurl {
-          url = "https://api.github.com/repos/bobthecow/psysh/zipball/2fd717afa05341b4f8152547f142cd2f130f6818";
-          sha256 = "009mhfsh6vsrygdmr5b64w8mppw6j2n8ajbx856dpcwjji8fx8q7";
+          url = "https://api.github.com/repos/bobthecow/psysh/zipball/85057ceedee50c49d4f6ecaff73ee96adb3b3625";
+          sha256 = "0lsikym2r6jw113f8m8sr5y4687flly8303n3wan52np3aq997xa";
         };
       };
     };
@@ -692,10 +662,10 @@ let
     "ramsey/collection" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "ramsey-collection-a4b48764bfbb8f3a6a4d1aeb1a35bb5e9ecac4a5";
+        name = "ramsey-collection-3c5990b8a5e0b79cd1cf11c2dc1229e58e93f109";
         src = fetchurl {
-          url = "https://api.github.com/repos/ramsey/collection/zipball/a4b48764bfbb8f3a6a4d1aeb1a35bb5e9ecac4a5";
-          sha256 = "0y5s9rbs023sw94yzvxr8fn9rr7xw03f08zmc9n9jl49zlr5s52p";
+          url = "https://api.github.com/repos/ramsey/collection/zipball/3c5990b8a5e0b79cd1cf11c2dc1229e58e93f109";
+          sha256 = "0bi856m2qqfzwkvdch0l7pma4fdr7xcx5cdgc5lyww8010wzpb4p";
         };
       };
     };
@@ -752,10 +722,10 @@ let
     "socialiteproviders/manager" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "socialiteproviders-manager-ab0691b82cec77efd90154c78f1854903455c82f";
+        name = "socialiteproviders-manager-8180ec14bef230ec2351cff993d5d2d7ca470ef4";
         src = fetchurl {
-          url = "https://api.github.com/repos/SocialiteProviders/Manager/zipball/ab0691b82cec77efd90154c78f1854903455c82f";
-          sha256 = "016w17wjw35dbkpy3y032dp1ns43khybsxqfqgvdm5ipwrh2z6hx";
+          url = "https://api.github.com/repos/SocialiteProviders/Manager/zipball/8180ec14bef230ec2351cff993d5d2d7ca470ef4";
+          sha256 = "1f78m0rw30xsxgqnmjxcms1q726y94fzpy6c201qqf3mmiklsf97";
         };
       };
     };
@@ -792,40 +762,50 @@ let
     "ssddanbrown/htmldiff" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "ssddanbrown-htmldiff-92da405f8138066834b71ac7bedebbda6327761b";
+        name = "ssddanbrown-htmldiff";
         src = fetchurl {
-          url = "https://api.github.com/repos/ssddanbrown/HtmlDiff/zipball/92da405f8138066834b71ac7bedebbda6327761b";
-          sha256 = "1l1s8fdpd7k39l7mslk7pqgg6bwk2c3644ifj58y6515sik6m142";
+          url = "https://codeberg.org/api/v1/repos/danb/HtmlDiff/archive/main.zip";
+          sha256 = "00d7qpaba9hp7j457flxzk4v61kkdhpj1yr848x8ds1vfbpqwwpn";
         };
       };
     };
     "ssddanbrown/symfony-mailer" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "ssddanbrown-symfony-mailer-0497d6eb2734fe22b9550f88ae6526611c9df7ae";
+        name = "ssddanbrown-symfony-mailer-e9de8dccd76a63fc23475016e6574da6f5f12a2d";
+        src = fetchurl {
+          url = "https://api.github.com/repos/ssddanbrown/symfony-mailer/zipball/e9de8dccd76a63fc23475016e6574da6f5f12a2d";
+          sha256 = "0y0pw5lsqz1i8z191gkcl3k22a59gyapf9315d92ymqxsdd6dnrb";
+        };
+      };
+    };
+    "symfony/clock" = {
+      targetDir = "";
+      src = composerEnv.buildZipPackage {
+        name = "symfony-clock-b81435fbd6648ea425d1ee96a2d8e68f4ceacd24";
         src = fetchurl {
-          url = "https://api.github.com/repos/ssddanbrown/symfony-mailer/zipball/0497d6eb2734fe22b9550f88ae6526611c9df7ae";
-          sha256 = "0zs2hhcyv7f5lmz4xn9gp5dixcixgm3gfj4l8chzmqg6x640l59r";
+          url = "https://api.github.com/repos/symfony/clock/zipball/b81435fbd6648ea425d1ee96a2d8e68f4ceacd24";
+          sha256 = "137ywgyj5n24aprq7z2wkhmzcrqm96awszypikr5m3kgbvjiafg4";
         };
       };
     };
     "symfony/console" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "symfony-console-f1fc6f47283e27336e7cebb9e8946c8de7bff9bd";
+        name = "symfony-console-fefcc18c0f5d0efe3ab3152f15857298868dc2c3";
         src = fetchurl {
-          url = "https://api.github.com/repos/symfony/console/zipball/f1fc6f47283e27336e7cebb9e8946c8de7bff9bd";
-          sha256 = "0c2j2w9fnah56rgpfjnn21n23gp46253qp6j8q5xdz1z70dy9ihg";
+          url = "https://api.github.com/repos/symfony/console/zipball/fefcc18c0f5d0efe3ab3152f15857298868dc2c3";
+          sha256 = "017hwcrl6gyf5gpqhz3xzdq0farcfwcb4hswpbh9s6bkgdq2rqka";
         };
       };
     };
     "symfony/css-selector" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "symfony-css-selector-cb23e97813c5837a041b73a6d63a9ddff0778f5e";
+        name = "symfony-css-selector-601a5ce9aaad7bf10797e3663faefce9e26c24e2";
         src = fetchurl {
-          url = "https://api.github.com/repos/symfony/css-selector/zipball/cb23e97813c5837a041b73a6d63a9ddff0778f5e";
-          sha256 = "1xfvaydli47df151mvrdg34xx0jpvywiyyml5wrznb1hvds5z2gi";
+          url = "https://api.github.com/repos/symfony/css-selector/zipball/601a5ce9aaad7bf10797e3663faefce9e26c24e2";
+          sha256 = "1wynlxnm2d65kbv68j0gq2158ybjq1bcka93szhflg16y8dixknw";
         };
       };
     };
@@ -842,20 +822,20 @@ let
     "symfony/error-handler" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "symfony-error-handler-9e024324511eeb00983ee76b9aedc3e6ecd993d9";
+        name = "symfony-error-handler-aabf79938aa795350c07ce6464dd1985607d95d5";
         src = fetchurl {
-          url = "https://api.github.com/repos/symfony/error-handler/zipball/9e024324511eeb00983ee76b9aedc3e6ecd993d9";
-          sha256 = "18psyck3drgxqshs6r6kixcna3irp9sqf59b1ybd34f2fszp3nn6";
+          url = "https://api.github.com/repos/symfony/error-handler/zipball/aabf79938aa795350c07ce6464dd1985607d95d5";
+          sha256 = "19mfy9w66hbjfg4wnxdzv22d58wm1ggxyqv12viijx17xr4j4cbq";
         };
       };
     };
     "symfony/event-dispatcher" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "symfony-event-dispatcher-0ffc48080ab3e9132ea74ef4e09d8dcf26bf897e";
+        name = "symfony-event-dispatcher-910c5db85a5356d0fea57680defec4e99eb9c8c1";
         src = fetchurl {
-          url = "https://api.github.com/repos/symfony/event-dispatcher/zipball/0ffc48080ab3e9132ea74ef4e09d8dcf26bf897e";
-          sha256 = "1gbdzsdhmncxpsdhy2l28lb1yjny1k6d7gz04c58bqpy9lwyc6pv";
+          url = "https://api.github.com/repos/symfony/event-dispatcher/zipball/910c5db85a5356d0fea57680defec4e99eb9c8c1";
+          sha256 = "1dwigkvzawr9i0wkfgfk4am00nb9fcblrks3s1vpqp67v4yi32xr";
         };
       };
     };
@@ -872,40 +852,40 @@ let
     "symfony/finder" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "symfony-finder-daea9eca0b08d0ed1dc9ab702a46128fd1be4958";
+        name = "symfony-finder-87a71856f2f56e4100373e92529eed3171695cfb";
         src = fetchurl {
-          url = "https://api.github.com/repos/symfony/finder/zipball/daea9eca0b08d0ed1dc9ab702a46128fd1be4958";
-          sha256 = "0sr3vk37p427i8sk4rbyhb8rjqbl51k77q55kasszk75bnmx3dpa";
+          url = "https://api.github.com/repos/symfony/finder/zipball/87a71856f2f56e4100373e92529eed3171695cfb";
+          sha256 = "1skvr0z0l3qmwq9a3950fvpcrhnl7cvhpnpbz4brxlyq3czdkr2w";
         };
       };
     };
     "symfony/http-foundation" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "symfony-http-foundation-431771b7a6f662f1575b3cfc8fd7617aa9864d57";
+        name = "symfony-http-foundation-ee1b504b8926198be89d05e5b6fc4c3810c090f0";
         src = fetchurl {
-          url = "https://api.github.com/repos/symfony/http-foundation/zipball/431771b7a6f662f1575b3cfc8fd7617aa9864d57";
-          sha256 = "03v6aahc3s5wyz295g4iikixfy6jqys4j1k37ik6w1kax4igzy7q";
+          url = "https://api.github.com/repos/symfony/http-foundation/zipball/ee1b504b8926198be89d05e5b6fc4c3810c090f0";
+          sha256 = "0jw9jmf6zdpn0l92l2nczrq7x3dqnrh0l0qj99icd7gbfnmfajn4";
         };
       };
     };
     "symfony/http-kernel" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "symfony-http-kernel-8838b5b21d807923b893ccbfc2cbeda0f1bc00f0";
+        name = "symfony-http-kernel-9f1103734c5789798fefb90e91de4586039003ed";
         src = fetchurl {
-          url = "https://api.github.com/repos/symfony/http-kernel/zipball/8838b5b21d807923b893ccbfc2cbeda0f1bc00f0";
-          sha256 = "1clb6wl1qnf8ilfcd6zkmdc5dq8r0lf0fhw6z57yxm09yp4gva9g";
+          url = "https://api.github.com/repos/symfony/http-kernel/zipball/9f1103734c5789798fefb90e91de4586039003ed";
+          sha256 = "13aszf8j7zbzdssj2z0nq0nk2jja2lr7mzz9bin92q2vm6fkfr34";
         };
       };
     };
     "symfony/mime" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "symfony-mime-1de1cf14d99b12c7ebbb850491ec6ae3ed468855";
+        name = "symfony-mime-87ca22046b78c3feaff04b337f33b38510fd686b";
         src = fetchurl {
-          url = "https://api.github.com/repos/symfony/mime/zipball/1de1cf14d99b12c7ebbb850491ec6ae3ed468855";
-          sha256 = "1khg1pznfybzwn2ci7dlyy72c34l7gh2xd2imi5dg78xr92f421w";
+          url = "https://api.github.com/repos/symfony/mime/zipball/87ca22046b78c3feaff04b337f33b38510fd686b";
+          sha256 = "1yps4chr6fa9l01mssllijgla7ha1f9aiw8nhwfbk43fa8471cy0";
         };
       };
     };
@@ -992,20 +972,20 @@ let
     "symfony/process" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "symfony-process-3cb242f059c14ae08591c5c4087d1fe443564392";
+        name = "symfony-process-d8f411ff3c7ddc4ae9166fb388d1190a2df5b5cf";
         src = fetchurl {
-          url = "https://api.github.com/repos/symfony/process/zipball/3cb242f059c14ae08591c5c4087d1fe443564392";
-          sha256 = "1dkif5bql8ngvr00x76c2v9x2d6kgddmniyv36m119c83r7ydk3f";
+          url = "https://api.github.com/repos/symfony/process/zipball/d8f411ff3c7ddc4ae9166fb388d1190a2df5b5cf";
+          sha256 = "0mvrxdkwxfyn2s8nid0n9fmbxkryp28s7nki7i846ladfyg7hvjp";
         };
       };
     };
     "symfony/routing" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "symfony-routing-91e02e606b4b705c2f4fb42f7e7708b7923a3220";
+        name = "symfony-routing-ee9a67edc6baa33e5fae662f94f91fd262930996";
         src = fetchurl {
-          url = "https://api.github.com/repos/symfony/routing/zipball/91e02e606b4b705c2f4fb42f7e7708b7923a3220";
-          sha256 = "0bgnl82j3g1qr7idr1xfh0wgc2civvy3hm1dqbk3ryd81mlkxrz7";
+          url = "https://api.github.com/repos/symfony/routing/zipball/ee9a67edc6baa33e5fae662f94f91fd262930996";
+          sha256 = "023xx4wg5dyyglgnqc5ahijkk1iiglj6qn4d3p5mw1gpyng5d00w";
         };
       };
     };
@@ -1022,20 +1002,20 @@ let
     "symfony/string" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "symfony-string-73a5e66ea2e1677c98d4449177c5a9cf9d8b4c6f";
+        name = "symfony-string-446e0d146f991dde3e73f45f2c97a9faad773c82";
         src = fetchurl {
-          url = "https://api.github.com/repos/symfony/string/zipball/73a5e66ea2e1677c98d4449177c5a9cf9d8b4c6f";
-          sha256 = "1hnsdk4j9pj1h3nbyndbjl4yx1vczcpxsipf9b5llq70hx9bf12a";
+          url = "https://api.github.com/repos/symfony/string/zipball/446e0d146f991dde3e73f45f2c97a9faad773c82";
+          sha256 = "0ad2xspi7yp2631nhzfqvb8lnq71vmhwxm6lhms8zj3p9z7vgvsg";
         };
       };
     };
     "symfony/translation" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "symfony-translation-bee9bfabfa8b4045a66bf82520e492cddbaffa66";
+        name = "symfony-translation-283856e6981286cc0d800b53bd5703e8e363f05a";
         src = fetchurl {
-          url = "https://api.github.com/repos/symfony/translation/zipball/bee9bfabfa8b4045a66bf82520e492cddbaffa66";
-          sha256 = "0a2pxp58sy2f3198f3l60kxj74laswvwhldsbfpkbp1kjz47r31k";
+          url = "https://api.github.com/repos/symfony/translation/zipball/283856e6981286cc0d800b53bd5703e8e363f05a";
+          sha256 = "0iy4dr1pcvmad1kkk42y6p5smiphkqgxhsr5zf3cmdw9np9mrya5";
         };
       };
     };
@@ -1052,30 +1032,30 @@ let
     "symfony/uid" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "symfony-uid-18eb207f0436a993fffbdd811b5b8fa35fa5e007";
+        name = "symfony-uid-2d294d0c48df244c71c105a169d0190bfb080426";
         src = fetchurl {
-          url = "https://api.github.com/repos/symfony/uid/zipball/18eb207f0436a993fffbdd811b5b8fa35fa5e007";
-          sha256 = "0ah9mjjlizxsb7jk1aky9ws2d7v6y9xlb9vwcqmdmidiwmnkzq51";
+          url = "https://api.github.com/repos/symfony/uid/zipball/2d294d0c48df244c71c105a169d0190bfb080426";
+          sha256 = "16qzg9mzpp7cs56a01i0gskyhjp4f609hjscv6vsnr8xfkjpq4mq";
         };
       };
     };
     "symfony/var-dumper" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "symfony-var-dumper-38254d5a5ac2e61f2b52f9caf54e7aa3c9d36b80";
+        name = "symfony-var-dumper-82b478c69745d8878eb60f9a049a4d584996f73a";
         src = fetchurl {
-          url = "https://api.github.com/repos/symfony/var-dumper/zipball/38254d5a5ac2e61f2b52f9caf54e7aa3c9d36b80";
-          sha256 = "0y55js8kqbafns1hkd03vgv7mzlyi540bb5kggi95b7v2mpy6c7j";
+          url = "https://api.github.com/repos/symfony/var-dumper/zipball/82b478c69745d8878eb60f9a049a4d584996f73a";
+          sha256 = "0zn72hiq2q3smyx4b192kzfvd3nb0ibsksf5hxc9wvnb9a2kjyjn";
         };
       };
     };
     "tijsverkoyen/css-to-inline-styles" = {
       targetDir = "";
       src = composerEnv.buildZipPackage {
-        name = "tijsverkoyen-css-to-inline-styles-83ee6f38df0a63106a9e4536e3060458b74ccedb";
+        name = "tijsverkoyen-css-to-inline-styles-0d72ac1c00084279c1816675284073c5a337c20d";
         src = fetchurl {
-          url = "https://api.github.com/repos/tijsverkoyen/CssToInlineStyles/zipball/83ee6f38df0a63106a9e4536e3060458b74ccedb";
-          sha256 = "1ahj49c7qz6m3y65jd18cz2c8cg6zqhkmnsrqrw1bf3s8ly9a9bp";
+          url = "https://api.github.com/repos/tijsverkoyen/CssToInlineStyles/zipball/0d72ac1c00084279c1816675284073c5a337c20d";
+          sha256 = "0m1yxpxxk5zdvj6rrqrzmivh6f6c9cpsm00a75ac1divg8bihmzx";
         };
       };
     };
