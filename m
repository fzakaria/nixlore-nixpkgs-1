From: "charB66" <commit.slacked102@passinbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] fix(nixfmt): trying again to pass fmt check
Date: Sun, 30 Jun 2024 13:34:10 +0000
Message-ID: <323585.patch.7285948ba7f5@nixpkgs.nixlore.dev>
In-Reply-To: <323585@nixpkgs.nixlore.dev>
References: <323585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323585/commits/7285948ba7f51bf65c6a2c543ac49fb2065f7090
X-GitHub-Login: charB66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 1581 ++++++++++++++++++++-----------
 maintainers/team-list.nix       |  329 ++++---
 2 files changed, 1180 insertions(+), 730 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8eb6e98f5377..5caf5ccaa7d5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1,68 +1,67 @@
-/*
-List of NixOS maintainers.
-```nix
-handle = {
-  # Required
-  name = "Your name";
+/* List of NixOS maintainers.
+   ```nix
+   handle = {
+     # Required
+     name = "Your name";
 
-  # Optional, but at least one of email, matrix or githubId must be given
-  email = "address@example.org";
-  matrix = "@user:example.org";
-  github = "GithubUsername";
-  githubId = your-github-id;
+     # Optional, but at least one of email, matrix or githubId must be given
+     email = "address@example.org";
+     matrix = "@user:example.org";
+     github = "GithubUsername";
+     githubId = your-github-id;
 
-  keys = [{
-    fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";
-  }];
-};
-```
+     keys = [{
+       fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";
+     }];
+   };
+   ```
 
-where
+   where
 
-- `handle` is the handle you are going to use in nixpkgs expressions,
-- `name` is a name that people would know and recognize you by,
-- `email` is your maintainer email address,
-- `matrix` is your Matrix user ID,
-- `github` is your GitHub handle (as it appears in the URL of your profile page, `https://github.com/<userhandle>`),
-- `githubId` is your GitHub user ID, which can be found at `https://api.github.com/users/<userhandle>`,
-- `keys` is a list of your PGP/GPG key fingerprints.
+   - `handle` is the handle you are going to use in nixpkgs expressions,
+   - `name` is a name that people would know and recognize you by,
+   - `email` is your maintainer email address,
+   - `matrix` is your Matrix user ID,
+   - `github` is your GitHub handle (as it appears in the URL of your profile page, `https://github.com/<userhandle>`),
+   - `githubId` is your GitHub user ID, which can be found at `https://api.github.com/users/<userhandle>`,
+   - `keys` is a list of your PGP/GPG key fingerprints.
 
-Specifying a GitHub account ensures that you automatically:
-- get invited to the @NixOS/nixpkgs-maintainers team ;
-- once you are part of the @NixOS org, OfBorg will request you review
-  pull requests that modify a package for which you are a maintainer.
+   Specifying a GitHub account ensures that you automatically:
+   - get invited to the @NixOS/nixpkgs-maintainers team ;
+   - once you are part of the @NixOS org, OfBorg will request you review
+     pull requests that modify a package for which you are a maintainer.
 
-`handle == github` is strongly preferred whenever `github` is an acceptable attribute name and is short and convenient.
+   `handle == github` is strongly preferred whenever `github` is an acceptable attribute name and is short and convenient.
 
-If `github` begins with a numeral, `handle` should be prefixed with an underscore.
-```nix
-_1example = {
-  github = "1example";
-};
-```
+   If `github` begins with a numeral, `handle` should be prefixed with an underscore.
+   ```nix
+   _1example = {
+     github = "1example";
+   };
+   ```
 
-Add PGP/GPG keys only if you actually use them to sign commits and/or mail.
+   Add PGP/GPG keys only if you actually use them to sign commits and/or mail.
 
-To get the required PGP/GPG values for a key run
-```shell
-gpg --fingerprint <email> | head -n 2
-```
+   To get the required PGP/GPG values for a key run
+   ```shell
+   gpg --fingerprint <email> | head -n 2
+   ```
 
-!!! Note that PGP/GPG values stored here are for informational purposes only, don't use this file as a source of truth.
+   !!! Note that PGP/GPG values stored here are for informational purposes only, don't use this file as a source of truth.
 
-More fields may be added in the future, however, in order to comply with GDPR this file should stay as minimal as possible.
+   More fields may be added in the future, however, in order to comply with GDPR this file should stay as minimal as possible.
 
-When editing this file:
- * keep the list alphabetically sorted, check with:
-     nix-instantiate --eval maintainers/scripts/check-maintainers-sorted.nix
- * test the validity of the format with:
-     nix-build lib/tests/maintainers.nix
+   When editing this file:
+    * keep the list alphabetically sorted, check with:
+        nix-instantiate --eval maintainers/scripts/check-maintainers-sorted.nix
+    * test the validity of the format with:
+        nix-build lib/tests/maintainers.nix
 
-See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
+   See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
 
-When adding a new maintainer, be aware of the current commit conventions
-documented at [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
-file located in the root of the Nixpkgs repo.
+   When adding a new maintainer, be aware of the current commit conventions
+   documented at [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
+   file located in the root of the Nixpkgs repo.
 */
 {
   _0b11stan = {
@@ -95,7 +94,8 @@ file located in the root of the Nixpkgs repo.
     name = "Joachim Ernst";
     github = "0x4A6F";
     githubId = 9675338;
-    keys = [{fingerprint = "F466 A548 AD3F C1F1 8C88  4576 8702 7528 B006 D66D";}];
+    keys =
+      [{ fingerprint = "F466 A548 AD3F C1F1 8C88  4576 8702 7528 B006 D66D"; }];
   };
   _0x5a4 = {
     email = "bej86nug@hhu.de";
@@ -114,7 +114,8 @@ file located in the root of the Nixpkgs repo.
     name = "Bela Stoyan";
     github = "0xbe7a";
     githubId = 6232980;
-    keys = [{fingerprint = "2536 9E86 1AA5 9EB7 4C47  B138 6510 870A 77F4 9A99";}];
+    keys =
+      [{ fingerprint = "2536 9E86 1AA5 9EB7 4C47  B138 6510 870A 77F4 9A99"; }];
   };
   _0xC45 = {
     email = "jason@0xc45.com";
@@ -206,7 +207,8 @@ file located in the root of the Nixpkgs repo.
     github = "4825764518";
     githubId = 100122841;
     name = "Kenzie";
-    keys = [{fingerprint = "D292 365E 3C46 A5AA 75EE  B30B 78DB 7EDE 3540 794B";}];
+    keys =
+      [{ fingerprint = "D292 365E 3C46 A5AA 75EE  B30B 78DB 7EDE 3540 794B"; }];
   };
   _48cf = {
     name = "czapek";
@@ -219,7 +221,8 @@ file located in the root of the Nixpkgs repo.
     github = "6543";
     githubId = 24977596;
     name = "6543";
-    keys = [{fingerprint = "8722 B61D 7234 1082 553B  201C B8BE 6D61 0E61 C862";}];
+    keys =
+      [{ fingerprint = "8722 B61D 7234 1082 553B  201C B8BE 6D61 0E61 C862"; }];
   };
   _6AA4FD = {
     email = "f6442954@gmail.com";
@@ -251,7 +254,8 @@ file located in the root of the Nixpkgs repo.
     github = "999eagle";
     githubId = 1221984;
     name = "Sophie Tauchert";
-    keys = [{fingerprint = "7B59 F09E 0FE5 BC34 F032  1FB4 5270 1DE5 F5F5 1125";}];
+    keys =
+      [{ fingerprint = "7B59 F09E 0FE5 BC34 F032  1FB4 5270 1DE5 F5F5 1125"; }];
   };
   _9glenda = {
     email = "plan9git@proton.me";
@@ -259,7 +263,8 @@ file located in the root of the Nixpkgs repo.
     github = "9glenda";
     githubId = 69043370;
     name = "9glenda";
-    keys = [{fingerprint = "DBF4 E6D0 90B8 BEA4 4BFE  1F1C 3442 4321 39B5 0691";}];
+    keys =
+      [{ fingerprint = "DBF4 E6D0 90B8 BEA4 4BFE  1F1C 3442 4321 39B5 0691"; }];
   };
   _9R = {
     email = "nix@9-r.net";
@@ -359,7 +364,8 @@ file located in the root of the Nixpkgs repo.
     github = "wahjava";
     githubId = 2255192;
     name = "Ashish SHUKLA";
-    keys = [{fingerprint = "F682 CDCC 39DC 0FEA E116  20B6 C746 CFA9 E74F A4B0";}];
+    keys =
+      [{ fingerprint = "F682 CDCC 39DC 0FEA E116  20B6 C746 CFA9 E74F A4B0"; }];
   };
   abbradar = {
     email = "ab@fmap.me";
@@ -457,7 +463,8 @@ file located in the root of the Nixpkgs repo.
     github = "acuteenvy";
     githubId = 126529524;
     name = "Lena";
-    keys = [{fingerprint = "CE85 54F7 B9BC AC0D D648  5661 AB5F C04C 3C94 443F";}];
+    keys =
+      [{ fingerprint = "CE85 54F7 B9BC AC0D D648  5661 AB5F C04C 3C94 443F"; }];
   };
   adam248 = {
     email = "adamjbutler091@gmail.com";
@@ -564,14 +571,16 @@ file located in the root of the Nixpkgs repo.
     github = "adtya";
     githubId = 22346805;
     name = "Adithya Nair";
-    keys = [{fingerprint = "51E4 F5AB 1B82 BE45 B422  9CC2 43A5 E25A A5A2 7849";}];
+    keys =
+      [{ fingerprint = "51E4 F5AB 1B82 BE45 B422  9CC2 43A5 E25A A5A2 7849"; }];
   };
   aduh95 = {
     email = "duhamelantoine1995@gmail.com";
     github = "aduh95";
     githubId = 14309773;
     name = "Antoine du Hamel";
-    keys = [{fingerprint = "C0D6 2484 39F1 D560 4AAF  FB40 21D9 00FF DB23 3756";}];
+    keys =
+      [{ fingerprint = "C0D6 2484 39F1 D560 4AAF  FB40 21D9 00FF DB23 3756"; }];
   };
   aerialx = {
     email = "aaron+nixos@aaronlindsay.com";
@@ -681,7 +690,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@aikoo7:matrix.org";
     github = "aikooo7";
     githubId = 79667753;
-    keys = [{fingerprint = "B0D7 2955 235F 6AB5 ACFA  1619 8C7F F5BB 1ADE F191";}];
+    keys =
+      [{ fingerprint = "B0D7 2955 235F 6AB5 ACFA  1619 8C7F F5BB 1ADE F191"; }];
   };
   aimpizza = {
     email = "rickomo.us@gmail.com";
@@ -797,7 +807,8 @@ file located in the root of the Nixpkgs repo.
     email = "alessandro.barenghi@tuta.io";
     github = "akkesm";
     githubId = 56970006;
-    keys = [{fingerprint = "50E2 669C AB38 2F4A 5F72  1667 0D6B FC01 D45E DADD";}];
+    keys =
+      [{ fingerprint = "50E2 669C AB38 2F4A 5F72  1667 0D6B FC01 D45E DADD"; }];
   };
   akru = {
     email = "mail@akru.me";
@@ -827,7 +838,8 @@ file located in the root of the Nixpkgs repo.
     github = "al3xtjames";
     githubId = 5672538;
     name = "Alex James";
-    keys = [{fingerprint = "F354 FFAB EA89 A49D 33ED  2590 4729 B829 AC5F CC72";}];
+    keys =
+      [{ fingerprint = "F354 FFAB EA89 A49D 33ED  2590 4729 B829 AC5F CC72"; }];
   };
   alanpearce = {
     email = "alan@alanpearce.eu";
@@ -941,7 +953,8 @@ file located in the root of the Nixpkgs repo.
     email = "ashpilkin@gmail.com";
     github = "alexshpilkin";
     githubId = 1010468;
-    keys = [{fingerprint = "B595 D74D 6615 C010 469F  5A13 73E9 AA11 4B3A 894B";}];
+    keys =
+      [{ fingerprint = "B595 D74D 6615 C010 469F  5A13 73E9 AA11 4B3A 894B"; }];
     matrix = "@alexshpilkin:matrix.org";
     name = "Alexander Shpilkin";
   };
@@ -1023,7 +1036,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@aloisw:kde.org";
     github = "alois31";
     githubId = 36605164;
-    keys = [{fingerprint = "CA97 A822 FF24 25D4 74AF  3E4B E0F5 9EA5 E521 6914";}];
+    keys =
+      [{ fingerprint = "CA97 A822 FF24 25D4 74AF  3E4B E0F5 9EA5 E521 6914"; }];
   };
   Alper-Celik = {
     email = "alper@alper-celik.dev";
@@ -1031,8 +1045,8 @@ file located in the root of the Nixpkgs repo.
     github = "Alper-Celik";
     githubId = 110625473;
     keys = [
-      {fingerprint = "6B69 19DD CEE0 FAF3 5C9F  2984 FA90 C0AB 738A B873";}
-      {fingerprint = "DF68 C500 4024 23CC F9C5  E6CA 3D17 C832 4696 FE70";}
+      { fingerprint = "6B69 19DD CEE0 FAF3 5C9F  2984 FA90 C0AB 738A B873"; }
+      { fingerprint = "DF68 C500 4024 23CC F9C5  E6CA 3D17 C832 4696 FE70"; }
     ];
   };
   alternateved = {
@@ -1046,7 +1060,8 @@ file located in the root of the Nixpkgs repo.
     email = "aluisio@aasg.name";
     github = "AluisioASG";
     githubId = 1904165;
-    keys = [{fingerprint = "7FDB 17B3 C29B 5BA6 E5A9  8BB2 9FAA 63E0 9750 6D9D";}];
+    keys =
+      [{ fingerprint = "7FDB 17B3 C29B 5BA6 E5A9  8BB2 9FAA 63E0 9750 6D9D"; }];
   };
   alunduil = {
     email = "alunduil@gmail.com";
@@ -1065,7 +1080,8 @@ file located in the root of the Nixpkgs repo.
     github = "alyaeanyx";
     githubId = 74795488;
     name = "alyaeanyx";
-    keys = [{fingerprint = "1F73 8879 5E5A 3DFC E2B3 FA32 87D1 AADC D25B 8DEE";}];
+    keys =
+      [{ fingerprint = "1F73 8879 5E5A 3DFC E2B3 FA32 87D1 AADC D25B 8DEE"; }];
   };
   aman9das = {
     email = "amandas62640@gmail.com";
@@ -1127,7 +1143,8 @@ file located in the root of the Nixpkgs repo.
     email = "matilde@diffyq.xyz";
     github = "matilde-ametrine";
     githubId = 90799677;
-    keys = [{fingerprint = "7931 EB4E 4712 D7BE 04F8  6D34 07EE 1FFC A58A 11C5";}];
+    keys =
+      [{ fingerprint = "7931 EB4E 4712 D7BE 04F8  6D34 07EE 1FFC A58A 11C5"; }];
   };
   amfl = {
     email = "amfl@none.none";
@@ -1169,7 +1186,8 @@ file located in the root of the Nixpkgs repo.
     github = "amyipdev";
     githubId = 46307646;
     name = "Amy Parker";
-    keys = [{fingerprint = "7786 034B D521 49F5 1B0A  2A14 B112 2F04 E962 DDC5";}];
+    keys =
+      [{ fingerprint = "7786 034B D521 49F5 1B0A  2A14 B112 2F04 E962 DDC5"; }];
   };
   amz-x = {
     email = "mail@amz-x.com";
@@ -1182,7 +1200,8 @@ file located in the root of the Nixpkgs repo.
     github = "0x61nas";
     githubId = 44965145;
     name = "Anas Elgarhy";
-    keys = [{fingerprint = "E10B D192 9231 08C7 3C35 7EC3 83E0 3DC6 F383 4086";}];
+    keys =
+      [{ fingerprint = "E10B D192 9231 08C7 3C35 7EC3 83E0 3DC6 F383 4086"; }];
   };
   AnatolyPopov = {
     email = "aipopov@live.ru";
@@ -1322,14 +1341,16 @@ file located in the root of the Nixpkgs repo.
     matrix = "@angryant:envs.net";
     github = "AngryAnt";
     githubId = 102513;
-    keys = [{fingerprint = "B7B7 582E 564E 789B FCB8  71AB 0C6D FE2F B234 534A";}];
+    keys =
+      [{ fingerprint = "B7B7 582E 564E 789B FCB8  71AB 0C6D FE2F B234 534A"; }];
   };
   anhdle14 = {
     name = "Le Anh Duc";
     email = "anhdle14@icloud.com";
     github = "anhdle14";
     githubId = 9645992;
-    keys = [{fingerprint = "AA4B 8EC3 F971 D350 482E  4E20 0299 AFF9 ECBB 5169";}];
+    keys =
+      [{ fingerprint = "AA4B 8EC3 F971 D350 482E  4E20 0299 AFF9 ECBB 5169"; }];
   };
   anhduy = {
     email = "vo@anhduy.io";
@@ -1342,7 +1363,8 @@ file located in the root of the Nixpkgs repo.
     email = "i@anillc.cn";
     github = "Anillc";
     githubId = 23411248;
-    keys = [{fingerprint = "6141 1E4F FE10 CE7B 2E14  CD76 0BE8 A88F 47B2 145C";}];
+    keys =
+      [{ fingerprint = "6141 1E4F FE10 CE7B 2E14  CD76 0BE8 A88F 47B2 145C"; }];
   };
   anirrudh = {
     email = "anik597@gmail.com";
@@ -1399,7 +1421,7 @@ file located in the root of the Nixpkgs repo.
         fingerprint = "06E8 4FF6 0CCF 7AFD 5101  76C9 0FBC D3EE 6310 7407";
       }
       # compare with https://keybase.io/anpin/pgp_keys.asc
-      {fingerprint = "DADF F3EA 06DC 8C1B 100A  24DB 312E 8F17 91C5 DA8C";}
+      { fingerprint = "DADF F3EA 06DC 8C1B 100A  24DB 312E 8F17 91C5 DA8C"; }
     ];
   };
   anpryl = {
@@ -1414,7 +1436,8 @@ file located in the root of the Nixpkgs repo.
     githubId = 48802534;
     name = "Anselm Schüler";
     matrix = "@schuelermine:matrix.org";
-    keys = [{fingerprint = "CDBF ECA8 36FE E340 1CEB  58FF BA34 EE1A BA3A 0955";}];
+    keys =
+      [{ fingerprint = "CDBF ECA8 36FE E340 1CEB  58FF BA34 EE1A BA3A 0955"; }];
   };
   anthonyroussel = {
     email = "anthony@roussel.dev";
@@ -1422,7 +1445,8 @@ file located in the root of the Nixpkgs repo.
     githubId = 220084;
     name = "Anthony Roussel";
     matrix = "@anthonyrsl:matrix.org";
-    keys = [{fingerprint = "472D 368A F107 F443 F3A5  C712 9DC4 987B 1A55 E75E";}];
+    keys =
+      [{ fingerprint = "472D 368A F107 F443 F3A5  C712 9DC4 987B 1A55 E75E"; }];
   };
   antoinerg = {
     email = "roygobeil.antoine@gmail.com";
@@ -1447,7 +1471,8 @@ file located in the root of the Nixpkgs repo.
     github = "antonmosich";
     githubId = 27223336;
     name = "Anton Mosich";
-    keys = [{fingerprint = "F401 287C 324F 0A1C B321  657B 9B96 97B8 FB18 7D14";}];
+    keys =
+      [{ fingerprint = "F401 287C 324F 0A1C B321  657B 9B96 97B8 FB18 7D14"; }];
   };
   antono = {
     email = "self@antono.info";
@@ -1503,7 +1528,8 @@ file located in the root of the Nixpkgs repo.
     github = "aplund";
     githubId = 1369436;
     name = "Austin Lund";
-    keys = [{fingerprint = "7083 E268 4BFD 845F 2B84  9E74 B695 8918 ED23 32CE";}];
+    keys =
+      [{ fingerprint = "7083 E268 4BFD 845F 2B84  9E74 B695 8918 ED23 32CE"; }];
   };
   applejag = {
     email = "applejag.luminance905@passmail.com";
@@ -1511,8 +1537,8 @@ file located in the root of the Nixpkgs repo.
     githubId = 2477952;
     name = "Kalle Fagerberg";
     keys = [
-      {fingerprint = "F68E 6DB3 79FB 1FF0 7C72  6479 9874 DEDD 3592 5ED0";}
-      {fingerprint = "8DDB 3994 0A34 4FE5 4F3B  3E77 F161 001D EE78 1051";}
+      { fingerprint = "F68E 6DB3 79FB 1FF0 7C72  6479 9874 DEDD 3592 5ED0"; }
+      { fingerprint = "8DDB 3994 0A34 4FE5 4F3B  3E77 F161 001D EE78 1051"; }
     ];
   };
   applePrincess = {
@@ -1520,7 +1546,8 @@ file located in the root of the Nixpkgs repo.
     github = "applePrincess";
     githubId = 17154507;
     name = "Lein Matsumaru";
-    keys = [{fingerprint = "BF8B F725 DA30 E53E 7F11  4ED8 AAA5 0652 F047 9205";}];
+    keys =
+      [{ fingerprint = "BF8B F725 DA30 E53E 7F11  4ED8 AAA5 0652 F047 9205"; }];
   };
   appsforartists = {
     github = "appsforartists";
@@ -1699,7 +1726,8 @@ file located in the root of the Nixpkgs repo.
     github = "artemist";
     githubId = 1226638;
     name = "Artemis Tosini";
-    keys = [{fingerprint = "3D2B B230 F9FA F0C5 1832  46DD 4FDC 96F1 61E7 BA8A";}];
+    keys =
+      [{ fingerprint = "3D2B B230 F9FA F0C5 1832  46DD 4FDC 96F1 61E7 BA8A"; }];
   };
   arthsmn = {
     name = "Arthur Cerqueira";
@@ -1762,7 +1790,8 @@ file located in the root of the Nixpkgs repo.
     email = "ascii@moth.contact";
     github = "asciimoth";
     githubId = 91414737;
-    keys = [{fingerprint = "C5C8 4658 CCFD 7E8E 71DE  E933 AF3A E54F C3A3 5C9F";}];
+    keys =
+      [{ fingerprint = "C5C8 4658 CCFD 7E8E 71DE  E933 AF3A E54F C3A3 5C9F"; }];
   };
   ashalkhakov = {
     email = "artyom.shalkhakov@gmail.com";
@@ -1806,7 +1835,8 @@ file located in the root of the Nixpkgs repo.
     github = "ashuramaruzxc";
     githubId = 72100551;
     name = "Mariia Holovata";
-    keys = [{fingerprint = "409D 201E 9450 8732 A49E  D0FC 6BDA F874 0068 08DF";}];
+    keys =
+      [{ fingerprint = "409D 201E 9450 8732 A49E  D0FC 6BDA F874 0068 08DF"; }];
   };
   asininemonkey = {
     email = "nixpkgs@asininemonkey.com";
@@ -1831,7 +1861,8 @@ file located in the root of the Nixpkgs repo.
     github = "aspulse";
     githubId = 84216737;
     name = "AsPulse / あすぱる";
-    keys = [{fingerprint = "C919 E69E A7C0 E147 9E0F  C26E 1EDA D0C6 70BD 062D";}];
+    keys =
+      [{ fingerprint = "C919 E69E A7C0 E147 9E0F  C26E 1EDA D0C6 70BD 062D"; }];
   };
   assistant = {
     email = "assistant.moetron@gmail.com";
@@ -1857,7 +1888,8 @@ file located in the root of the Nixpkgs repo.
     github = "astrobeastie";
     githubId = 26362368;
     name = "Vincent Fischer";
-    keys = [{fingerprint = "BF47 81E1 F304 1ADF 18CE  C401 DE16 C7D1 536D A72F";}];
+    keys =
+      [{ fingerprint = "BF47 81E1 F304 1ADF 18CE  C401 DE16 C7D1 536D A72F"; }];
   };
   astronaut0212 = {
     email = "goatastronaut0212@proton.me";
@@ -1882,7 +1914,8 @@ file located in the root of the Nixpkgs repo.
     github = "aszlig";
     githubId = 192147;
     name = "aszlig";
-    keys = [{fingerprint = "DD52 6BC7 767D BA28 16C0 95E5 6840 89CE 67EB B691";}];
+    keys =
+      [{ fingerprint = "DD52 6BC7 767D BA28 16C0 95E5 6840 89CE 67EB B691"; }];
   };
   atalii = {
     email = "taliauster@gmail.com";
@@ -1896,7 +1929,8 @@ file located in the root of the Nixpkgs repo.
     github = "AtaraxiaSjel";
     githubId = 5314145;
     name = "Dmitriy";
-    keys = [{fingerprint = "922D A6E7 58A0 FE4C FAB4 E4B2 FD26 6B81 0DF4 8DF2";}];
+    keys =
+      [{ fingerprint = "922D A6E7 58A0 FE4C FAB4 E4B2 FD26 6B81 0DF4 8DF2"; }];
   };
   atemu = {
     name = "Atemu";
@@ -1933,7 +1967,8 @@ file located in the root of the Nixpkgs repo.
     email = "m.abdolirad@gmail.com";
     github = "atkrad";
     githubId = 351364;
-    keys = [{fingerprint = "0380 F2F8 DF7A BA1A E7DB  D84A 1935 1496 62CA FDB8";}];
+    keys =
+      [{ fingerprint = "0380 F2F8 DF7A BA1A E7DB  D84A 1935 1496 62CA FDB8"; }];
   };
   atnnn = {
     email = "etienne@atnnn.com";
@@ -2000,7 +2035,8 @@ file located in the root of the Nixpkgs repo.
     email = "sven@autumnal.de";
     github = "sevenautumns";
     githubId = 20627275;
-    keys = [{fingerprint = "6A2E 7FDD 1037 11A8 B996  E28E B051 064E 2FCA B71B";}];
+    keys =
+      [{ fingerprint = "6A2E 7FDD 1037 11A8 B996  E28E B051 064E 2FCA B71B"; }];
   };
   avakhrenev = {
     email = "avakhrenev@gmail.com";
@@ -2049,14 +2085,16 @@ file located in the root of the Nixpkgs repo.
     github = "aviallon";
     githubId = 7479436;
     name = "Antoine Viallon";
-    keys = [{fingerprint = "4AC4 A28D 7208 FC6F 2B51  5EA9 D126 B13A B555 E16F";}];
+    keys =
+      [{ fingerprint = "4AC4 A28D 7208 FC6F 2B51  5EA9 D126 B13A B555 E16F"; }];
   };
   avitex = {
     email = "theavitex@gmail.com";
     github = "avitex";
     githubId = 5110816;
     name = "avitex";
-    keys = [{fingerprint = "271E 136C 178E 06FA EA4E  B854 8B36 6C44 3CAB E942";}];
+    keys =
+      [{ fingerprint = "271E 136C 178E 06FA EA4E  B854 8B36 6C44 3CAB E942"; }];
   };
   avnik = {
     email = "avn@avnik.info";
@@ -2093,7 +2131,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@azahi:azahi.cc";
     github = "azahi";
     githubId = 22211000;
-    keys = [{fingerprint = "2688 0377 C31D 9E81 9BDF  83A8 C8C6 BDDB 3847 F72B";}];
+    keys =
+      [{ fingerprint = "2688 0377 C31D 9E81 9BDF  83A8 C8C6 BDDB 3847 F72B"; }];
   };
   azazak123 = {
     email = "azazaka2002@gmail.com";
@@ -2119,14 +2158,16 @@ file located in the root of the Nixpkgs repo.
     github = "B4dM4n";
     githubId = 448169;
     name = "Fabian Möller";
-    keys = [{fingerprint = "6309 E212 29D4 DA30 AF24  BDED 754B 5C09 63C4 2C50";}];
+    keys =
+      [{ fingerprint = "6309 E212 29D4 DA30 AF24  BDED 754B 5C09 63C4 2C50"; }];
   };
   babbaj = {
     name = "babbaj";
     email = "babbaj45@gmail.com";
     github = "babbaj";
     githubId = 12820770;
-    keys = [{fingerprint = "6FBC A462 4EAF C69C A7C4  98C1 F044 3098 48A0 7CAC";}];
+    keys =
+      [{ fingerprint = "6FBC A462 4EAF C69C A7C4  98C1 F044 3098 48A0 7CAC"; }];
   };
   babeuh = {
     name = "Raphael Le Goaller";
@@ -2153,7 +2194,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@badele:matrix.org";
     github = "badele";
     githubId = 2806307;
-    keys = [{fingerprint = "00F4 21C4 C537 7BA3 9820 E13F 6B95 E13D E469 CC5D";}];
+    keys =
+      [{ fingerprint = "00F4 21C4 C537 7BA3 9820 E13F 6B95 E13D E469 CC5D"; }];
   };
   badmutex = {
     email = "github@badi.sh";
@@ -2232,7 +2274,8 @@ file located in the root of the Nixpkgs repo.
     github = "wandersoncferreira";
     githubId = 17708295;
     name = "Wanderson Ferreira";
-    keys = [{fingerprint = "A3E1 C409 B705 50B3 BF41  492B 5684 0A61 4DBE 37AE";}];
+    keys =
+      [{ fingerprint = "A3E1 C409 B705 50B3 BF41  492B 5684 0A61 4DBE 37AE"; }];
   };
   bastaynav = {
     name = "Ivan Bastrakov";
@@ -2240,7 +2283,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@bastaynav:matrix.org";
     github = "bastaynav";
     githubId = 6987136;
-    keys = [{fingerprint = "2C6D 37D4 6AA1 DCDA BE8D  F346 43E2 CF4C 01B9 4940";}];
+    keys =
+      [{ fingerprint = "2C6D 37D4 6AA1 DCDA BE8D  F346 43E2 CF4C 01B9 4940"; }];
   };
   basvandijk = {
     email = "v.dijk.bas@gmail.com";
@@ -2272,7 +2316,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@baukexyz:matrix.org";
     github = "Bauke";
     githubId = 19501722;
-    keys = [{fingerprint = "C593 27B5 9D0F 2622 23F6  1D03 C1C0 F299 52BC F558";}];
+    keys =
+      [{ fingerprint = "C593 27B5 9D0F 2622 23F6  1D03 C1C0 F299 52BC F558"; }];
   };
   bb010g = {
     email = "me@bb010g.com";
@@ -2298,12 +2343,10 @@ file located in the root of the Nixpkgs repo.
     github = "bbenne10";
     githubId = 687376;
     name = "Bryan Bennett";
-    keys = [
-      {
-        # compare with https://keybase.io/bbenne10
-        fingerprint = "41EA 00B4 00F9 6970 1CB2  D3AF EF90 E3E9 8B8F 5C0B";
-      }
-    ];
+    keys = [{
+      # compare with https://keybase.io/bbenne10
+      fingerprint = "41EA 00B4 00F9 6970 1CB2  D3AF EF90 E3E9 8B8F 5C0B";
+    }];
   };
   bbenno = {
     email = "nix@bbenno.com";
@@ -2401,14 +2444,16 @@ file located in the root of the Nixpkgs repo.
     email = "b.broich@posteo.de";
     github = "BenediktBroich";
     githubId = 32903896;
-    keys = [{fingerprint = "CB5C 7B3C 3E6F 2A59 A583  A90A 8A60 0376 7BE9 5976";}];
+    keys =
+      [{ fingerprint = "CB5C 7B3C 3E6F 2A59 A583  A90A 8A60 0376 7BE9 5976"; }];
   };
   benesim = {
     name = "Benjamin Isbarn";
     email = "benjamin.isbarn@gmail.com";
     github = "BeneSim";
     githubId = 29384538;
-    keys = [{fingerprint = "D35E C9CE E631 638F F1D8  B401 6F0E 410D C3EE D02";}];
+    keys =
+      [{ fingerprint = "D35E C9CE E631 638F F1D8  B401 6F0E 410D C3EE D02"; }];
   };
   benhiemer = {
     name = "Benedikt Hiemer";
@@ -2421,7 +2466,8 @@ file located in the root of the Nixpkgs repo.
     email = "benjaminedwardwebb@gmail.com";
     github = "benjaminedwardwebb";
     githubId = 7118777;
-    keys = [{fingerprint = "E9A3 7864 2165 28CE 507C  CA82 72EA BF75 C331 CD25";}];
+    keys =
+      [{ fingerprint = "E9A3 7864 2165 28CE 507C  CA82 72EA BF75 C331 CD25"; }];
   };
   Benjamin-L = {
     name = "Benjamin Lee";
@@ -2429,7 +2475,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@benjamin:computer.surgery";
     github = "Benjamin-L";
     githubId = 6504174;
-    keys = [{fingerprint = "9D84 09A0 44FC 1EEB AE2D  FA30 FB96 24E2 885D 55A4";}];
+    keys =
+      [{ fingerprint = "9D84 09A0 44FC 1EEB AE2D  FA30 FB96 24E2 885D 55A4"; }];
   };
   benkuhn = {
     email = "ben@ben-kuhn.com";
@@ -2442,7 +2489,8 @@ file located in the root of the Nixpkgs repo.
     github = "benlemasurier";
     githubId = 47993;
     name = "Ben LeMasurier";
-    keys = [{fingerprint = "0FD4 7407 EFD4 8FD8 8BF5  87B3 248D 430A E8E7 4189";}];
+    keys =
+      [{ fingerprint = "0FD4 7407 EFD4 8FD8 8BF5  87B3 248D 430A E8E7 4189"; }];
   };
   benley = {
     email = "benley@gmail.com";
@@ -2492,7 +2540,8 @@ file located in the root of the Nixpkgs repo.
     email = "nicolas@normie.dev";
     github = "berbiche";
     githubId = 20448408;
-    keys = [{fingerprint = "D446 E58D 87A0 31C7 EC15  88D7 B461 2924 45C6 E696";}];
+    keys =
+      [{ fingerprint = "D446 E58D 87A0 31C7 EC15  88D7 B461 2924 45C6 E696"; }];
   };
   berce = {
     email = "bert.moens@gmail.com";
@@ -2529,7 +2578,8 @@ file located in the root of the Nixpkgs repo.
     email = "berto.f@protonmail.com";
     github = "bertof";
     githubId = 9915675;
-    keys = [{fingerprint = "17C5 1EF9 C0FE 2EB2 FE56  BB53 FE98 AE5E C52B 1056";}];
+    keys =
+      [{ fingerprint = "17C5 1EF9 C0FE 2EB2 FE56  BB53 FE98 AE5E C52B 1056"; }];
   };
   betaboon = {
     email = "betaboon@0x80.ninja";
@@ -2650,7 +2700,8 @@ file located in the root of the Nixpkgs repo.
     email = "blankparticle@gmail.com";
     github = "BlankParticle";
     githubId = 130567419;
-    keys = [{fingerprint = "1757 64C3 7065 AA8D 614D  41C9 0ACE 126D 7B35 9261";}];
+    keys =
+      [{ fingerprint = "1757 64C3 7065 AA8D 614D  41C9 0ACE 126D 7B35 9261"; }];
   };
   blanky0230 = {
     email = "blanky0230@gmail.com";
@@ -2768,7 +2819,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@booklearner:matrix.org";
     github = "booklearner";
     githubId = 103979114;
-    keys = [{fingerprint = "17C7 95D4 871C 2F87 83C8  053D 0C61 C4E5 907F 76C8";}];
+    keys =
+      [{ fingerprint = "17C7 95D4 871C 2F87 83C8  053D 0C61 C4E5 907F 76C8"; }];
   };
   booniepepper = {
     name = "J.R. Hill";
@@ -2818,7 +2870,8 @@ file located in the root of the Nixpkgs repo.
     github = "Br1ght0ne";
     githubId = 12615679;
     name = "Oleksii Filonenko";
-    keys = [{fingerprint = "F549 3B7F 9372 5578 FDD3  D0B8 A1BC 8428 323E CFE8";}];
+    keys =
+      [{ fingerprint = "F549 3B7F 9372 5578 FDD3  D0B8 A1BC 8428 323E CFE8"; }];
   };
   br337 = {
     email = "brian.porumb@proton.me";
@@ -2909,7 +2962,7 @@ file located in the root of the Nixpkgs repo.
     github = "brhoades";
     githubId = 4763746;
     name = "Billy Rhoades";
-    keys = [{fingerprint = "BF4FCB85C69989B4ED95BF938AE74787A4B7C07E";}];
+    keys = [{ fingerprint = "BF4FCB85C69989B4ED95BF938AE74787A4B7C07E"; }];
   };
   b-rodrigues = {
     email = "bruno@brodrigues.co";
@@ -2940,7 +2993,8 @@ file located in the root of the Nixpkgs repo.
     email = "bsc@brsvh.org";
     github = "brsvh";
     githubId = 63050399;
-    keys = [{fingerprint = "7B74 0DB9 F2AC 6D3B 226B  C530 78D7 4502 D92E 0218";}];
+    keys =
+      [{ fingerprint = "7B74 0DB9 F2AC 6D3B 226B  C530 78D7 4502 D92E 0218"; }];
     matrix = "@brsvh:mozilla.org";
     name = "Burgess Chang";
   };
@@ -3073,8 +3127,8 @@ file located in the root of the Nixpkgs repo.
     name = "Vladimir Serov";
     keys = [
       # compare with https://keybase.io/cab404
-      {fingerprint = "1BB96810926F4E715DEF567E6BA7C26C3FDF7BB3";}
-      {fingerprint = "1EBC648C64D6045463013B3EB7EFFC271D55DB8A";}
+      { fingerprint = "1BB96810926F4E715DEF567E6BA7C26C3FDF7BB3"; }
+      { fingerprint = "1EBC648C64D6045463013B3EB7EFFC271D55DB8A"; }
     ];
   };
   CactiChameleon9 = {
@@ -3096,8 +3150,8 @@ file located in the root of the Nixpkgs repo.
     github = "cafkafk";
     githubId = 89321978;
     keys = [
-      {fingerprint = "7B9E E848 D074 AE03 7A0C  651A 8ED4 DEF7 375A 30C8";}
-      {fingerprint = "208A 2A66 8A2F CDE7 B5D3  8F64 CDDC 792F 6552 51ED";}
+      { fingerprint = "7B9E E848 D074 AE03 7A0C  651A 8ED4 DEF7 375A 30C8"; }
+      { fingerprint = "208A 2A66 8A2F CDE7 B5D3  8F64 CDDC 792F 6552 51ED"; }
     ];
   };
   CaitlinDavitt = {
@@ -3155,7 +3209,8 @@ file located in the root of the Nixpkgs repo.
     github = "cameronraysmith";
     githubId = 420942;
     name = "Cameron Smith";
-    keys = [{fingerprint = "3F14 C258 856E 88AE E0F9  661E FF04 3B36 8811 DD1C";}];
+    keys =
+      [{ fingerprint = "3F14 C258 856E 88AE E0F9  661E FF04 3B36 8811 DD1C"; }];
   };
   camillemndn = {
     email = "camillemondon@free.fr";
@@ -3199,8 +3254,8 @@ file located in the root of the Nixpkgs repo.
     github = "thecaralice";
     githubId = 43097806;
     keys = [
-      {fingerprint = "C7EA B182 2AB1 246C 0FB8  DD72 0514 0B67 902C D3AF";}
-      {fingerprint = "DA77 EDDB 4AF5 244C 665E  9176 A05E A86A 5834 1AA8";}
+      { fingerprint = "C7EA B182 2AB1 246C 0FB8  DD72 0514 0B67 902C D3AF"; }
+      { fingerprint = "DA77 EDDB 4AF5 244C 665E  9176 A05E A86A 5834 1AA8"; }
     ];
   };
   CardboardTurkey = {
@@ -3208,7 +3263,8 @@ file located in the root of the Nixpkgs repo.
     email = "kiran@ostrolenk.co.uk";
     github = "CardboardTurkey";
     githubId = 34030186;
-    keys = [{fingerprint = "8BC7 74E4 A2EC 7507 3B61  A647 0BBB 1C8B 1C36 39EE";}];
+    keys =
+      [{ fingerprint = "8BC7 74E4 A2EC 7507 3B61  A647 0BBB 1C8B 1C36 39EE"; }];
   };
   carloscraveiro = {
     email = "carlos.craveiro@usp.br";
@@ -3331,7 +3387,8 @@ file located in the root of the Nixpkgs repo.
     github = "cburstedde";
     githubId = 109908;
     name = "Carsten Burstedde";
-    keys = [{fingerprint = "1127 A432 6524 BF02 737B  544E 0704 CD9E 550A 6BCD";}];
+    keys =
+      [{ fingerprint = "1127 A432 6524 BF02 737B  544E 0704 CD9E 550A 6BCD"; }];
   };
   ccellado = {
     email = "annplague@gmail.com";
@@ -3396,8 +3453,8 @@ file located in the root of the Nixpkgs repo.
     githubId = 2054509;
     name = "Constantine Evans";
     keys = [
-      {fingerprint = "32B1 6EE7 DBA5 16DE 526E  4C5A B67D B1D2 0A93 A9F9";}
-      {fingerprint = "669C 1D24 5A87 DB34 6BE4  3216 1A1D 58B8 6AE2 AABD";}
+      { fingerprint = "32B1 6EE7 DBA5 16DE 526E  4C5A B67D B1D2 0A93 A9F9"; }
+      { fingerprint = "669C 1D24 5A87 DB34 6BE4  3216 1A1D 58B8 6AE2 AABD"; }
     ];
   };
   Ch1keen = {
@@ -3435,7 +3492,8 @@ file located in the root of the Nixpkgs repo.
     github = "LostAttractor";
     githubId = 46527539;
     name = "ChaosAttractor";
-    keys = [{fingerprint = "A137 4415 DB7C 6439 10EA  5BF1 0FEE 4E47 5940 E125";}];
+    keys =
+      [{ fingerprint = "A137 4415 DB7C 6439 10EA  5BF1 0FEE 4E47 5940 E125"; }];
   };
   charB66 = {
     email = "nix.disparate221@passinbox.com";
@@ -3459,7 +3517,8 @@ file located in the root of the Nixpkgs repo.
     email = "chayleaf-nix@pavluk.org";
     github = "chayleaf";
     githubId = 9590981;
-    keys = [{fingerprint = "4314 3701 154D 9E5F 7051  7ECF 7817 1AD4 6227 E68E";}];
+    keys =
+      [{ fingerprint = "4314 3701 154D 9E5F 7051  7ECF 7817 1AD4 6227 E68E"; }];
     matrix = "@chayleaf:matrix.pavluk.org";
     name = "Anna Pavlyuk";
   };
@@ -3493,7 +3552,8 @@ file located in the root of the Nixpkgs repo.
     githubId = 20300586;
     matrix = "@sammy:cherrykitten.dev";
     name = "CherryKitten";
-    keys = [{fingerprint = "264C FA1A 194C 585D F822  F673 C01A 7CBB A617 BD5F";}];
+    keys =
+      [{ fingerprint = "264C FA1A 194C 585D F822  F673 C01A 7CBB A617 BD5F"; }];
   };
   chessai = {
     email = "chessai1996@gmail.com";
@@ -3511,7 +3571,8 @@ file located in the root of the Nixpkgs repo.
     name = "Diego Rodriguez";
     github = "Chili-Man";
     githubId = 631802;
-    keys = [{fingerprint = "099E 3F97 FA08 3D47 8C75  EBEC E0EB AD78 F019 0BD9";}];
+    keys =
+      [{ fingerprint = "099E 3F97 FA08 3D47 8C75  EBEC E0EB AD78 F019 0BD9"; }];
   };
   chiroptical = {
     email = "chiroptical@gmail.com";
@@ -3620,7 +3681,8 @@ file located in the root of the Nixpkgs repo.
     github = "christoph-heiss";
     githubId = 7571069;
     name = "Christoph Heiss";
-    keys = [{fingerprint = "9C56 1D64 30B2 8D6B DCBC 9CEB 73D5 E7FD EE3D E49A";}];
+    keys =
+      [{ fingerprint = "9C56 1D64 30B2 8D6B DCBC 9CEB 73D5 E7FD EE3D E49A"; }];
   };
   chrpinedo = {
     github = "chrpinedo";
@@ -3638,7 +3700,8 @@ file located in the root of the Nixpkgs repo.
     email = "nixos@chuang.cz";
     github = "chuangzhu";
     githubId = 31200881;
-    keys = [{fingerprint = "5D03 A5E6 0754 A3E3 CA57 5037 E838 CED8 1CFF D3F9";}];
+    keys =
+      [{ fingerprint = "5D03 A5E6 0754 A3E3 CA57 5037 E838 CED8 1CFF D3F9"; }];
   };
   chvp = {
     email = "nixpkgs@cvpetegem.be";
@@ -3658,7 +3721,8 @@ file located in the root of the Nixpkgs repo.
     email = "cig0.github@gmail.com";
     github = "cig0";
     githubId = 394089;
-    keys = [{fingerprint = "1828 B459 DB9A 7EE2 03F4 7E6E AFBE ACC5 5D93 84A0";}];
+    keys =
+      [{ fingerprint = "1828 B459 DB9A 7EE2 03F4 7E6E AFBE ACC5 5D93 84A0"; }];
   };
   cigrainger = {
     name = "Christopher Grainger";
@@ -3689,7 +3753,8 @@ file located in the root of the Nixpkgs repo.
     github = "VertexA115";
     githubId = 5567402;
     name = "Alex Zero";
-    keys = [{fingerprint = "A0AA 4646 B8F6 9D45 4553  5A88 A515 50ED B450 302C";}];
+    keys =
+      [{ fingerprint = "A0AA 4646 B8F6 9D45 4553  5A88 A515 50ED B450 302C"; }];
   };
   cizra = {
     email = "todurov+nix@gmail.com";
@@ -3725,7 +3790,8 @@ file located in the root of the Nixpkgs repo.
     email = "nixpkgs-0efe364@ckie.dev";
     github = "ckiee";
     githubId = 25263210;
-    keys = [{fingerprint = "539F 0655 4D35 38A5 429A  E253 13E7 9449 C052 5215";}];
+    keys =
+      [{ fingerprint = "539F 0655 4D35 38A5 429A  E253 13E7 9449 C052 5215"; }];
     name = "ckie";
     matrix = "@ckie:ckie.dev";
   };
@@ -3746,7 +3812,8 @@ file located in the root of the Nixpkgs repo.
     github = "clebs";
     githubId = 1059661;
     name = "Borja Clemente";
-    keys = [{fingerprint = "C4E1 58BD FD33 3C77 B6C7  178E 2539 757E F64C 60DD";}];
+    keys =
+      [{ fingerprint = "C4E1 58BD FD33 3C77 B6C7  178E 2539 757E F64C 60DD"; }];
   };
   cleeyv = {
     email = "cleeyv@riseup.net";
@@ -3797,7 +3864,8 @@ file located in the root of the Nixpkgs repo.
     github = "cmars";
     githubId = 23741;
     name = "Casey Marshall";
-    keys = [{fingerprint = "6B78 7E5F B493 FA4F D009  5D10 6DEC 2758 ACD5 A973";}];
+    keys =
+      [{ fingerprint = "6B78 7E5F B493 FA4F D009  5D10 6DEC 2758 ACD5 A973"; }];
   };
   cmcdragonkai = {
     email = "roger.qiu@matrix.ai";
@@ -3834,7 +3902,8 @@ file located in the root of the Nixpkgs repo.
     github = "Coca162";
     githubId = 62479942;
     name = "Coca";
-    keys = [{fingerprint = "99CB 86FF 62BB 7DA4 8903  B16D 0328 2DF8 8179 AB19";}];
+    keys =
+      [{ fingerprint = "99CB 86FF 62BB 7DA4 8903  B16D 0328 2DF8 8179 AB19"; }];
   };
   coconnor = {
     email = "coreyoconnor@gmail.com";
@@ -3847,7 +3916,8 @@ file located in the root of the Nixpkgs repo.
     github = "code-asher";
     githubId = 45609798;
     name = "Asher";
-    keys = [{fingerprint = "6E3A FA6D 915C C2A4 D26F  C53E 7BB4 BA9C 783D 2BBC";}];
+    keys =
+      [{ fingerprint = "6E3A FA6D 915C C2A4 D26F  C53E 7BB4 BA9C 783D 2BBC"; }];
   };
   codebam = {
     name = "Sean Behan";
@@ -3855,7 +3925,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@codebam:fedora.im";
     github = "codebam";
     githubId = 6035884;
-    keys = [{fingerprint = "42CD E212 593C F2FD C723 48A8 0F6D 5021 A87F 92BA";}];
+    keys =
+      [{ fingerprint = "42CD E212 593C F2FD C723 48A8 0F6D 5021 A87F 92BA"; }];
   };
   codec = {
     email = "codec@fnord.cx";
@@ -3874,7 +3945,8 @@ file located in the root of the Nixpkgs repo.
     name = "Guy Boldon";
     github = "codifryed";
     githubId = 27779510;
-    keys = [{fingerprint = "FDF5 EF67 8CC1 FE22 1845  6A22 CF7B BB5B C756 1BD3";}];
+    keys =
+      [{ fingerprint = "FDF5 EF67 8CC1 FE22 1845  6A22 CF7B BB5B C756 1BD3"; }];
   };
   codsl = {
     email = "codsl@riseup.net";
@@ -3900,7 +3972,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@cofob:matrix.org";
     github = "cofob";
     githubId = 49928332;
-    keys = [{fingerprint = "5F3D 9D3D ECE0 8651 DE14  D29F ACAD 4265 E193 794D";}];
+    keys =
+      [{ fingerprint = "5F3D 9D3D ECE0 8651 DE14  D29F ACAD 4265 E193 794D"; }];
   };
   Cogitri = {
     email = "oss@cogitri.dev";
@@ -3934,7 +4007,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@cole-h:matrix.org";
     github = "cole-h";
     githubId = 28582702;
-    keys = [{fingerprint = "68B8 0D57 B2E5 4AC3 EC1F  49B0 B37E 0F23 7101 6A4C";}];
+    keys =
+      [{ fingerprint = "68B8 0D57 B2E5 4AC3 EC1F  49B0 B37E 0F23 7101 6A4C"; }];
   };
   colemickens = {
     email = "cole.mickens@gmail.com";
@@ -4043,8 +4117,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@corbansolo:matrix.org";
     name = "Corban Raun";
     keys = [
-      {fingerprint = "6607 0B24 8CE5 64ED 22CE  0950 A697 A56F 1F15 1189";}
-      {fingerprint = "D8CB 816A B678 A4E6 1EC7  5325 230F 4AC1 53F9 0F29";}
+      { fingerprint = "6607 0B24 8CE5 64ED 22CE  0950 A697 A56F 1F15 1189"; }
+      { fingerprint = "D8CB 816A B678 A4E6 1EC7  5325 230F 4AC1 53F9 0F29"; }
     ];
   };
   corngood = {
@@ -4093,7 +4167,8 @@ file located in the root of the Nixpkgs repo.
     github = "cpu";
     githubId = 292650;
     name = "Daniel McCarney";
-    keys = [{fingerprint = "8026 D24A A966 BF9C D3CD  CB3C 08FB 2BFC 470E 75B4";}];
+    keys =
+      [{ fingerprint = "8026 D24A A966 BF9C D3CD  CB3C 08FB 2BFC 470E 75B4"; }];
   };
   Crafter = {
     email = "crafter@crafter.rocks";
@@ -4148,7 +4223,8 @@ file located in the root of the Nixpkgs repo.
     name = "Jan Möller";
     github = "Croissong";
     githubId = 4162215;
-    keys = [{fingerprint = "CE97 9DEE 904C 26AA 3716  78C2 96A4 38F9 EE72 572F";}];
+    keys =
+      [{ fingerprint = "CE97 9DEE 904C 26AA 3716  78C2 96A4 38F9 EE72 572F"; }];
   };
   crschnick = {
     email = "crschnick@xpipe.io";
@@ -4162,14 +4238,16 @@ file located in the root of the Nixpkgs repo.
     github = "CRTified";
     githubId = 2440581;
     name = "Carl Richard Theodor Schneider";
-    keys = [{fingerprint = "2017 E152 BB81 5C16 955C  E612 45BC C1E2 709B 1788";}];
+    keys =
+      [{ fingerprint = "2017 E152 BB81 5C16 955C  E612 45BC C1E2 709B 1788"; }];
   };
   Cryolitia = {
     name = "Beiyan Cryolitia";
     email = "Cryolitia@gmail.com";
     github = "Cryolitia";
     githubId = 23723294;
-    keys = [{fingerprint = "1C3C 6547 538D 7152 310C 0EEA 84DD 0C01 30A5 4DF7";}];
+    keys =
+      [{ fingerprint = "1C3C 6547 538D 7152 310C 0EEA 84DD 0C01 30A5 4DF7"; }];
   };
   cryptix = {
     email = "cryptix@riseup.net";
@@ -4211,7 +4289,8 @@ file located in the root of the Nixpkgs repo.
     github = "cust0dian";
     githubId = 119854490;
     name = "Serg Nesterov";
-    keys = [{fingerprint = "6E7D BA30 DB5D BA60 693C  3BE3 1512 F6EB 84AE CC8C";}];
+    keys =
+      [{ fingerprint = "6E7D BA30 DB5D BA60 693C  3BE3 1512 F6EB 84AE CC8C"; }];
   };
   cwoac = {
     email = "oliver@codersoffortune.net";
@@ -4232,20 +4311,23 @@ file located in the root of the Nixpkgs repo.
     github = "CyberShadow";
     githubId = 160894;
 
-    keys = [{fingerprint = "BBED 1B08 8CED 7F95 8917 FBE8 5004 F0FA D051 576D";}];
+    keys =
+      [{ fingerprint = "BBED 1B08 8CED 7F95 8917 FBE8 5004 F0FA D051 576D"; }];
   };
   cynerd = {
     name = "Karel Kočí";
     email = "cynerd@email.cz";
     github = "Cynerd";
     githubId = 3811900;
-    keys = [{fingerprint = "2B1F 70F9 5F1B 48DA 2265 A7FA A6BC 8B8C EB31 659B";}];
+    keys =
+      [{ fingerprint = "2B1F 70F9 5F1B 48DA 2265 A7FA A6BC 8B8C EB31 659B"; }];
   };
   cyntheticfox = {
     email = "cyntheticfox@gh0st.sh";
     github = "cyntheticfox";
     githubId = 17628961;
-    keys = [{fingerprint = "73C1 C5DF 51E7 BB92 85E9  A262 5960 278C E235 F821";}];
+    keys =
+      [{ fingerprint = "73C1 C5DF 51E7 BB92 85E9  A262 5960 278C E235 F821"; }];
     matrix = "@houstdav000:gh0st.ems.host";
     name = "Cynthia Fox";
   };
@@ -4261,8 +4343,8 @@ file located in the root of the Nixpkgs repo.
     githubId = 2217136;
     name = "Ștefan D. Mihăilă";
     keys = [
-      {fingerprint = "CBC9 C7CC 51F0 4A61 3901 C723 6E68 A39B F16A 3ECB";}
-      {fingerprint = "7EAB 1447 5BBA 7DDE 7092 7276 6220 AD78 4622 0A52";}
+      { fingerprint = "CBC9 C7CC 51F0 4A61 3901 C723 6E68 A39B F16A 3ECB"; }
+      { fingerprint = "7EAB 1447 5BBA 7DDE 7092 7276 6220 AD78 4622 0A52"; }
     ];
   };
   cyplo = {
@@ -4295,7 +4377,8 @@ file located in the root of the Nixpkgs repo.
     email = "dadada@dadada.li";
     github = "dadada";
     githubId = 7216772;
-    keys = [{fingerprint = "D68C 8469 5C08 7E0F 733A  28D0 EEB8 D1CE 62C4 DFEA";}];
+    keys =
+      [{ fingerprint = "D68C 8469 5C08 7E0F 733A  28D0 EEB8 D1CE 62C4 DFEA"; }];
   };
   dalance = {
     email = "dalance@gmail.com";
@@ -4314,7 +4397,8 @@ file located in the root of the Nixpkgs repo.
     github = "DAlperin";
     githubId = 16063713;
     name = "Dov Alperin";
-    keys = [{fingerprint = "4EED 5096 B925 86FA 1101  6673 7F2C 07B9 1B52 BB61";}];
+    keys =
+      [{ fingerprint = "4EED 5096 B925 86FA 1101  6673 7F2C 07B9 1B52 BB61"; }];
   };
   DamienCassou = {
     email = "damien@cassou.me";
@@ -4339,7 +4423,8 @@ file located in the root of the Nixpkgs repo.
     email = "djc@djc.id.au";
     github = "danc86";
     githubId = 398575;
-    keys = [{fingerprint = "1C56 01F1 D70A B56F EABB  6BC0 26B5 AA2F DAF2 F30A";}];
+    keys =
+      [{ fingerprint = "1C56 01F1 D70A B56F EABB  6BC0 26B5 AA2F DAF2 F30A"; }];
   };
   dancek = {
     email = "hannu.hartikainen@gmail.com";
@@ -4426,7 +4511,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@danth:danth.me";
     github = "danth";
     githubId = 28959268;
-    keys = [{fingerprint = "4779 D1D5 3C97 2EAE 34A5  ED3D D8AF C4BF 0567 0F9D";}];
+    keys =
+      [{ fingerprint = "4779 D1D5 3C97 2EAE 34A5  ED3D D8AF C4BF 0567 0F9D"; }];
   };
   dan-theriault = {
     email = "nix@theriault.codes";
@@ -4464,7 +4550,8 @@ file located in the root of the Nixpkgs repo.
     email = "dasisdormax@mailbox.org";
     github = "dasisdormax";
     githubId = 3714905;
-    keys = [{fingerprint = "E59B A198 61B0 A9ED C1FA  3FB2 02BA 0D44 80CA 6C44";}];
+    keys =
+      [{ fingerprint = "E59B A198 61B0 A9ED C1FA  3FB2 02BA 0D44 80CA 6C44"; }];
     name = "Maximilian Wende";
   };
   das_j = {
@@ -4491,8 +4578,8 @@ file located in the root of the Nixpkgs repo.
     githubId = 28595242;
     name = "DataHearth";
     keys = [
-      {fingerprint = "A129 2547 0298 BFEE 7EE0 92B3 946E 2D0C 410C 7B3D";}
-      {fingerprint = "FFC4 92C1 5320 B05D 0F8D 7D58 ABF6 737C 6339 6D35";}
+      { fingerprint = "A129 2547 0298 BFEE 7EE0 92B3 946E 2D0C 410C 7B3D"; }
+      { fingerprint = "FFC4 92C1 5320 B05D 0F8D 7D58 ABF6 737C 6339 6D35"; }
     ];
   };
   davegallant = {
@@ -4543,7 +4630,8 @@ file located in the root of the Nixpkgs repo.
     github = "david-r-cox";
     githubId = 4259949;
     name = "David Cox";
-    keys = [{fingerprint = "0056 A3F6 9918 1E0D 8FF0  BCDE 65BB 07FA A4D9 4634";}];
+    keys =
+      [{ fingerprint = "0056 A3F6 9918 1E0D 8FF0  BCDE 65BB 07FA A4D9 4634"; }];
   };
   davidrusu = {
     email = "davidrusu.me@gmail.com";
@@ -4562,7 +4650,8 @@ file located in the root of the Nixpkgs repo.
     github = "davidtwco";
     githubId = 1295100;
     name = "David Wood";
-    keys = [{fingerprint = "5B08 313C 6853 E5BF FA91  A817 0176 0B4F 9F53 F154";}];
+    keys =
+      [{ fingerprint = "5B08 313C 6853 E5BF FA91  A817 0176 0B4F 9F53 F154"; }];
   };
   davisrichard437 = {
     email = "davisrichard437@gmail.com";
@@ -4629,7 +4718,8 @@ file located in the root of the Nixpkgs repo.
     github = "dbirks";
     githubId = 7545665;
     name = "David Birks";
-    keys = [{fingerprint = "B26F 9AD8 DA20 3392 EF87  C61A BB99 9F83 D9A1 9A36";}];
+    keys =
+      [{ fingerprint = "B26F 9AD8 DA20 3392 EF87  C61A BB99 9F83 D9A1 9A36"; }];
   };
   dblsaiko = {
     email = "me@dblsaiko.net";
@@ -4648,7 +4738,8 @@ file located in the root of the Nixpkgs repo.
     github = "dbrgn";
     githubId = 105168;
     name = "Danilo B.";
-    keys = [{fingerprint = "20EE 002D 778A E197 EF7D  0D2C B993 FF98 A90C 9AB1";}];
+    keys =
+      [{ fingerprint = "20EE 002D 778A E197 EF7D  0D2C B993 FF98 A90C 9AB1"; }];
   };
   dbrock = {
     email = "daniel@brockman.se";
@@ -4685,7 +4776,8 @@ file located in the root of the Nixpkgs repo.
     email = "dearrude@tfwno.gf";
     github = "DearRude";
     githubId = 30749142;
-    keys = [{fingerprint = "4E35 F2E5 2132 D654 E815  A672 DB2C BC24 2868 6000";}];
+    keys =
+      [{ fingerprint = "4E35 F2E5 2132 D654 E815  A672 DB2C BC24 2868 6000"; }];
   };
   declan = {
     name = "Declan Rixon";
@@ -4698,7 +4790,8 @@ file located in the root of the Nixpkgs repo.
     github = "deejayem";
     githubId = 2564003;
     name = "David Morgan";
-    keys = [{fingerprint = "9B43 6B14 77A8 79C2 6CDB  6604 C171 2510 02C2 00F2";}];
+    keys =
+      [{ fingerprint = "9B43 6B14 77A8 79C2 6CDB  6604 C171 2510 02C2 00F2"; }];
   };
   deemp = {
     email = "deempleton@gmail.com";
@@ -4723,7 +4816,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@defelo:matrix.defelo.de";
     github = "Defelo";
     githubId = 41747605;
-    keys = [{fingerprint = "6130 3BBA D7D1 BF74 EFA4  4E3B E7FE 2087 E438 0E64";}];
+    keys =
+      [{ fingerprint = "6130 3BBA D7D1 BF74 EFA4  4E3B E7FE 2087 E438 0E64"; }];
   };
   deifactor = {
     name = "Ash Zahlen";
@@ -4965,7 +5059,8 @@ file located in the root of the Nixpkgs repo.
     github = "d-goldin";
     githubId = 43349662;
     name = "Dima";
-    keys = [{fingerprint = "1C4E F4FE 7F8E D8B7 1E88 CCDF BAB1 D15F B7B4 D4CE";}];
+    keys =
+      [{ fingerprint = "1C4E F4FE 7F8E D8B7 1E88 CCDF BAB1 D15F B7B4 D4CE"; }];
   };
   dgollings = {
     email = "daniel.gollings+nixpkgs@gmail.com";
@@ -5049,7 +5144,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@dtc:diogotc.com";
     github = "diogotcorreia";
     githubId = 7467891;
-    keys = [{fingerprint = "111F 91B7 5F61 99D8 985B  4C70 12CF 31FD FF17 2B77";}];
+    keys =
+      [{ fingerprint = "111F 91B7 5F61 99D8 985B  4C70 12CF 31FD FF17 2B77"; }];
   };
   diogox = {
     name = "Diogo Xavier";
@@ -5091,14 +5187,16 @@ file located in the root of the Nixpkgs repo.
     email = "hello@ditsuke.com";
     github = "ditsuke";
     githubId = 72784348;
-    keys = [{fingerprint = "8FD2 153F 4889 541A 54F1  E09E 71B6 C31C 8A5A 9D21";}];
+    keys =
+      [{ fingerprint = "8FD2 153F 4889 541A 54F1  E09E 71B6 C31C 8A5A 9D21"; }];
   };
   dixslyf = {
     name = "Dixon Sean Low Yan Feng";
     email = "dixonseanlow@protonmail.com";
     github = "dixslyf";
     githubId = 56017218;
-    keys = [{fingerprint = "E6F4 BFB4 8DE3 893F 68FC  A15F FF5F 4B30 A41B BAC8";}];
+    keys =
+      [{ fingerprint = "E6F4 BFB4 8DE3 893F 68FC  A15F FF5F 4B30 A41B BAC8"; }];
   };
   djacu = {
     email = "daniel.n.baker@gmail.com";
@@ -5212,7 +5310,8 @@ file located in the root of the Nixpkgs repo.
     email = "silkmoth@protonmail.com";
     github = "asciimoth";
     githubId = 91414737;
-    keys = [{fingerprint = "7D6B AE0A A98A FDE9 3396  E721 F87E 15B8 3AA7 3087";}];
+    keys =
+      [{ fingerprint = "7D6B AE0A A98A FDE9 3396  E721 F87E 15B8 3AA7 3087"; }];
   };
   dominikh = {
     email = "dominik@honnef.co";
@@ -5224,13 +5323,15 @@ file located in the root of the Nixpkgs repo.
     github = "donovanglover";
     githubId = 2374245;
     name = "Donovan Glover";
-    keys = [{fingerprint = "EE7D 158E F9E7 660E 0C33  86B2 8FC5 F7D9 0A5D 8F4D";}];
+    keys =
+      [{ fingerprint = "EE7D 158E F9E7 660E 0C33  86B2 8FC5 F7D9 0A5D 8F4D"; }];
   };
   donteatoreo = {
     name = "DontEatOreo";
     github = "DontEatOreo";
     githubId = 57304299;
-    keys = [{fingerprint = "33CD 5C0A 673C C54D 661E  5E4C 0DB5 361B EEE5 30AB";}];
+    keys =
+      [{ fingerprint = "33CD 5C0A 673C C54D 661E  5E4C 0DB5 361B EEE5 30AB"; }];
   };
   doriath = {
     email = "tomasz.zurkowski@gmail.com";
@@ -5262,7 +5363,8 @@ file located in the root of the Nixpkgs repo.
     github = "dottedmag";
     githubId = 16120;
     name = "Misha Gusarov";
-    keys = [{fingerprint = "A8DF 1326 9E5D 9A38 E57C  FAC2 9D20 F650 3E33 8888";}];
+    keys =
+      [{ fingerprint = "A8DF 1326 9E5D 9A38 E57C  FAC2 9D20 F650 3E33 8888"; }];
   };
   dpaetzel = {
     email = "david.paetzel@posteo.de";
@@ -5275,7 +5377,8 @@ file located in the root of the Nixpkgs repo.
     github = "dpausp";
     githubId = 1965950;
     name = "Tobias Stenzel";
-    keys = [{fingerprint = "4749 0887 CF3B 85A1 6355  C671 78C7 DD40 DF23 FB16";}];
+    keys =
+      [{ fingerprint = "4749 0887 CF3B 85A1 6355  C671 78C7 DD40 DF23 FB16"; }];
   };
   dpc = {
     email = "dpc@dpc.pw";
@@ -5283,7 +5386,8 @@ file located in the root of the Nixpkgs repo.
     githubId = 9209;
     matrix = "@dpc:matrix.org";
     name = "Dawid Ciężarkiewicz";
-    keys = [{fingerprint = "0402 11D2 0830 2D71 5792 8197 86BB 1D5B 5575 7D38";}];
+    keys =
+      [{ fingerprint = "0402 11D2 0830 2D71 5792 8197 86BB 1D5B 5575 7D38"; }];
   };
   DPDmancul = {
     name = "Davide Peressoni";
@@ -5309,7 +5413,8 @@ file located in the root of the Nixpkgs repo.
     github = "dr460nf1r3";
     githubId = 12834713;
     name = "Nico Jensch";
-    keys = [{fingerprint = "D245 D484 F357 8CB1 7FD6  DA6B 67DB 29BF F3C9 6757";}];
+    keys =
+      [{ fingerprint = "D245 D484 F357 8CB1 7FD6  DA6B 67DB 29BF F3C9 6757"; }];
   };
   dragonginger = {
     email = "dragonginger10@gmail.com";
@@ -5351,7 +5456,8 @@ file located in the root of the Nixpkgs repo.
     github = "drperceptron";
     githubId = 92106371;
     name = "Dr Perceptron";
-    keys = [{fingerprint = "7E38 89D9 B1A8 B381 C8DE  A15F 95EB 6DFF 26D1 CEB0";}];
+    keys =
+      [{ fingerprint = "7E38 89D9 B1A8 B381 C8DE  A15F 95EB 6DFF 26D1 CEB0"; }];
   };
   DrSensor = {
     name = "Fahmi Akbar Wildana";
@@ -5366,7 +5472,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@drupol:matrix.org";
     github = "drupol";
     githubId = 252042;
-    keys = [{fingerprint = "85F3 72DF 4AF3 EF13 ED34  72A3 0AAF 2901 E804 0715";}];
+    keys =
+      [{ fingerprint = "85F3 72DF 4AF3 EF13 ED34  72A3 0AAF 2901 E804 0715"; }];
   };
   dsalaza4 = {
     email = "podany270895@gmail.com";
@@ -5379,7 +5486,8 @@ file located in the root of the Nixpkgs repo.
     email = "dominik.schrempf@gmail.com";
     github = "dschrempf";
     githubId = 5596239;
-    keys = [{fingerprint = "62BC E2BD 49DF ECC7 35C7  E153 875F 2BCF 163F 1B29";}];
+    keys =
+      [{ fingerprint = "62BC E2BD 49DF ECC7 35C7  E153 875F 2BCF 163F 1B29"; }];
   };
   dsferruzza = {
     email = "david.sferruzza@gmail.com";
@@ -5393,7 +5501,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@dani0854:matrix.org";
     github = "dani0854";
     githubId = 32674935;
-    keys = [{fingerprint = "E033 FE26 0E62 224B B35C  75C9 DE8B 9CED 0696 C600";}];
+    keys =
+      [{ fingerprint = "E033 FE26 0E62 224B B35C  75C9 DE8B 9CED 0696 C600"; }];
   };
   dsymbol = {
     name = "dsymbol";
@@ -5405,7 +5514,8 @@ file located in the root of the Nixpkgs repo.
     github = "dtzWill";
     githubId = 817330;
     name = "Will Dietz";
-    keys = [{fingerprint = "389A 78CB CD88 5E0C 4701  DEB9 FD42 C7D0 D414 94C8";}];
+    keys =
+      [{ fingerprint = "389A 78CB CD88 5E0C 4701  DEB9 FD42 C7D0 D414 94C8"; }];
   };
   dudymas = {
     email = "jeremy.white@cloudposse.com";
@@ -5424,7 +5534,8 @@ file located in the root of the Nixpkgs repo.
     github = "jollheef";
     githubId = 1749762;
     name = "Mikhail Klementev";
-    keys = [{fingerprint = "5DD7 C6F6 0630 F08E DAE7  4711 1525 585D 1B43 C62A";}];
+    keys =
+      [{ fingerprint = "5DD7 C6F6 0630 F08E DAE7  4711 1525 585D 1B43 C62A"; }];
   };
   dunxen = {
     email = "git@dunxen.dev";
@@ -5432,7 +5543,8 @@ file located in the root of the Nixpkgs repo.
     github = "dunxen";
     githubId = 3072149;
     name = "Duncan Dean";
-    keys = [{fingerprint = "9484 44FC E03B 05BA 5AB0  591E C37B 1C1D 44C7 86EE";}];
+    keys =
+      [{ fingerprint = "9484 44FC E03B 05BA 5AB0  591E C37B 1C1D 44C7 86EE"; }];
   };
   dvn0 = {
     email = "git@dvn.me";
@@ -5495,7 +5607,8 @@ file located in the root of the Nixpkgs repo.
     github = "e1mo";
     githubId = 61651268;
     name = "Moritz Fromm";
-    keys = [{fingerprint = "67BE E563 43B6 420D 550E  DF2A 6D61 7FD0 A85B AADA";}];
+    keys =
+      [{ fingerprint = "67BE E563 43B6 420D 550E  DF2A 6D61 7FD0 A85B AADA"; }];
   };
   eadwu = {
     email = "edmund.wu@protonmail.com";
@@ -5532,7 +5645,8 @@ file located in the root of the Nixpkgs repo.
     github = "ebbertd";
     githubId = 20522234;
     name = "Daniel Ebbert";
-    keys = [{fingerprint = "E765 FCA3 D9BF 7FDB 856E  AD73 47BC 1559 27CB B9C7";}];
+    keys =
+      [{ fingerprint = "E765 FCA3 D9BF 7FDB 856E  AD73 47BC 1559 27CB B9C7"; }];
   };
   ebzzry = {
     email = "ebzzry@ebzzry.io";
@@ -5575,7 +5689,8 @@ file located in the root of the Nixpkgs repo.
     github = "eddsteel";
     githubId = 206872;
     name = "Edd Steel";
-    keys = [{fingerprint = "1BE8 48D7 6C7C 4C51 349D  DDCC 3362 0159 D403 85A0";}];
+    keys =
+      [{ fingerprint = "1BE8 48D7 6C7C 4C51 349D  DDCC 3362 0159 D403 85A0"; }];
   };
   edef = {
     email = "edef@edef.eu";
@@ -5612,7 +5727,8 @@ file located in the root of the Nixpkgs repo.
     email = "ericdrex@gmail.com";
     github = "edrex";
     githubId = 14615;
-    keys = [{fingerprint = "AC47 2CCC 9867 4644 A9CF  EB28 1C5C 1ED0 9F66 6824";}];
+    keys =
+      [{ fingerprint = "AC47 2CCC 9867 4644 A9CF  EB28 1C5C 1ED0 9F66 6824"; }];
     matrix = "@edrex:matrix.org";
     name = "Eric Drechsel";
   };
@@ -5778,7 +5894,8 @@ file located in the root of the Nixpkgs repo.
     email = "fedi.jamoussi@protonmail.ch";
     github = "eljamm";
     githubId = 83901271;
-    keys = [{fingerprint = "FF59 E027 4EE2 E792 512B  BDC8 7630 FDF7 C8FB 1F3F";}];
+    keys =
+      [{ fingerprint = "FF59 E027 4EE2 E792 512B  BDC8 7630 FDF7 C8FB 1F3F"; }];
   };
   elkowar = {
     email = "thereal.elkowar@gmail.com";
@@ -5908,7 +6025,8 @@ file located in the root of the Nixpkgs repo.
     email = "emneo@kreog.com";
     github = "emneo-dev";
     githubId = 44233177;
-    keys = [{fingerprint = "5FD0 400D 0E78 EAF9 8431  4880 8EBF C4B9 24C6 2D20";}];
+    keys =
+      [{ fingerprint = "5FD0 400D 0E78 EAF9 8431  4880 8EBF C4B9 24C6 2D20"; }];
   };
   emptyflask = {
     email = "jon@emptyflask.dev";
@@ -5970,7 +6088,8 @@ file located in the root of the Nixpkgs repo.
     email = "eownerdead@disroot.org";
     github = "eownerdead";
     githubId = 141208772;
-    keys = [{fingerprint = "4715 17D6 2495 A273 4DDB  5661 009E 5630 5CA5 4D63";}];
+    keys =
+      [{ fingerprint = "4715 17D6 2495 A273 4DDB  5661 009E 5630 5CA5 4D63"; }];
   };
   eperuffo = {
     email = "info@emanueleperuffo.com";
@@ -6001,14 +6120,16 @@ file located in the root of the Nixpkgs repo.
     github = "ercao";
     githubId = 51725284;
     name = "ercao";
-    keys = [{fingerprint = "F3B0 36F7 B0CB 0964 3C12  D3C7 FFAB D125 7ECF 0889";}];
+    keys =
+      [{ fingerprint = "F3B0 36F7 B0CB 0964 3C12  D3C7 FFAB D125 7ECF 0889"; }];
   };
   erdnaxe = {
     email = "erdnaxe@crans.org";
     github = "erdnaxe";
     githubId = 2663216;
     name = "Alexandre Iooss";
-    keys = [{fingerprint = "2D37 1AD2 7E2B BC77 97E1  B759 6C79 278F 3FCD CC02";}];
+    keys =
+      [{ fingerprint = "2D37 1AD2 7E2B BC77 97E1  B759 6C79 278F 3FCD CC02"; }];
   };
   ereslibre = {
     email = "ereslibre@ereslibre.es";
@@ -6054,7 +6175,8 @@ file located in the root of the Nixpkgs repo.
     github = "erictapen";
     githubId = 11532355;
     name = "Kerstin Humm";
-    keys = [{fingerprint = "F178 B4B4 6165 6D1B 7C15  B55D 4029 3358 C7B9 326B";}];
+    keys =
+      [{ fingerprint = "F178 B4B4 6165 6D1B 7C15  B55D 4029 3358 C7B9 326B"; }];
   };
   ericthemagician = {
     email = "eric@ericyen.com";
@@ -6132,7 +6254,8 @@ file located in the root of the Nixpkgs repo.
     github = "ethancedwards8";
     githubId = 60861925;
     name = "Ethan Carter Edwards";
-    keys = [{fingerprint = "0E69 0F46 3457 D812 3387  C978 F93D DAFA 26EF 2458";}];
+    keys =
+      [{ fingerprint = "0E69 0F46 3457 D812 3387  C978 F93D DAFA 26EF 2458"; }];
   };
   ethercrow = {
     email = "ethercrow@gmail.com";
@@ -6171,7 +6294,8 @@ file located in the root of the Nixpkgs repo.
     github = "etu";
     githubId = 461970;
     name = "Elis Hirwing";
-    keys = [{fingerprint = "67FE 98F2 8C44 CF22 1828  E12F D57E FA62 5C9A 925F";}];
+    keys =
+      [{ fingerprint = "67FE 98F2 8C44 CF22 1828  E12F D57E FA62 5C9A 925F"; }];
   };
   euank = {
     email = "euank-nixpkg@euank.com";
@@ -6191,7 +6315,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@evalexpr:matrix.org";
     github = "evalexpr";
     githubId = 23485511;
-    keys = [{fingerprint = "8129 5B85 9C5A F703 C2F4  1E29 2D1D 402E 1776 3DD6";}];
+    keys =
+      [{ fingerprint = "8129 5B85 9C5A F703 C2F4  1E29 2D1D 402E 1776 3DD6"; }];
   };
   evan-goode = {
     email = "mail@evangoo.de";
@@ -6241,7 +6366,8 @@ file located in the root of the Nixpkgs repo.
     github = "evilbulgarian";
     githubId = 1960413;
     name = "Vladi Gergov";
-    keys = [{fingerprint = "50D5 67C5 D693 15A2 76F5  5634 3758 5F3C A9EC BFA4";}];
+    keys =
+      [{ fingerprint = "50D5 67C5 D693 15A2 76F5  5634 3758 5F3C A9EC BFA4"; }];
   };
   evilmav = {
     email = "elenskiy.ilya@gmail.com";
@@ -6298,7 +6424,8 @@ file located in the root of the Nixpkgs repo.
     github = "expipiplus1";
     githubId = 857308;
     name = "Ellie Hermaszewska";
-    keys = [{fingerprint = "FC1D 3E4F CBCA 80DF E870  6397 C811 6E3A 0C1C A76A";}];
+    keys =
+      [{ fingerprint = "FC1D 3E4F CBCA 80DF E870  6397 C811 6E3A 0C1C A76A"; }];
   };
   exploitoverload = {
     email = "nix@exploitoverload.com";
@@ -6343,7 +6470,8 @@ file located in the root of the Nixpkgs repo.
     name = "Fabian Affolter";
     github = "fabaff";
     githubId = 116184;
-    keys = [{fingerprint = "2F6C 930F D3C4 7E38 6AFA  4EB4 E23C D2DD 36A4 397F";}];
+    keys =
+      [{ fingerprint = "2F6C 930F D3C4 7E38 6AFA  4EB4 E23C D2DD 36A4 397F"; }];
   };
   fabiangd = {
     email = "fabian.g.droege@gmail.com";
@@ -6356,7 +6484,8 @@ file located in the root of the Nixpkgs repo.
     github = "fabianhauser";
     githubId = 368799;
     name = "Fabian Hauser";
-    keys = [{fingerprint = "50B7 11F4 3DFD 2018 DCE6  E8D0 8A52 A140 BEBF 7D2C";}];
+    keys =
+      [{ fingerprint = "50B7 11F4 3DFD 2018 DCE6  E8D0 8A52 A140 BEBF 7D2C"; }];
   };
   fabianhjr = {
     email = "fabianhjr@protonmail.com";
@@ -6387,7 +6516,8 @@ file located in the root of the Nixpkgs repo.
     github = "fangpenlin";
     githubId = 201615;
     name = "Fang-Pen Lin";
-    keys = [{fingerprint = "7130 3454 A7CD 0F0A 941A  F9A3 2A26 9964 AD29 2131";}];
+    keys =
+      [{ fingerprint = "7130 3454 A7CD 0F0A 941A  F9A3 2A26 9964 AD29 2131"; }];
   };
   farcaller = {
     name = "Vladimir Pouzanov";
@@ -6474,14 +6604,16 @@ file located in the root of the Nixpkgs repo.
     matrix = "@nico:felbinger.eu";
     github = "felbinger";
     githubId = 26925347;
-    keys = [{fingerprint = "0797 D238 9769 CA1E 57B7 2ED9 2BA7 8116 87C9 0DE4";}];
+    keys =
+      [{ fingerprint = "0797 D238 9769 CA1E 57B7 2ED9 2BA7 8116 87C9 0DE4"; }];
   };
   felipeqq2 = {
     name = "Felipe Silva";
     email = "nixpkgs@felipeqq2.rocks";
     github = "felipeqq2";
     githubId = 71830138;
-    keys = [{fingerprint = "7391 BF2D A2C3 B2C9 BE25  ACA9 C7A7 4616 F302 5DF4";}];
+    keys =
+      [{ fingerprint = "7391 BF2D A2C3 B2C9 BE25  ACA9 C7A7 4616 F302 5DF4"; }];
     matrix = "@felipeqq2:pub.solar";
   };
   felixalbrigtsen = {
@@ -6514,7 +6646,7 @@ file located in the root of the Nixpkgs repo.
         # historical
         fingerprint = "6AB3 7A28 5420 9A41 82D9  0068 910A CB9F 6BD2 6F58";
       }
-      {fingerprint = "7E08 6842 0934 AA1D 6821  1F2A 671E 39E6 744C 807D";}
+      { fingerprint = "7E08 6842 0934 AA1D 6821  1F2A 671E 39E6 744C 807D"; }
     ];
   };
   fernsehmuell = {
@@ -6550,9 +6682,9 @@ file located in the root of the Nixpkgs repo.
     github = "fidgetingbits";
     githubId = 13679876;
     keys = [
-      {fingerprint = "U+vNNrQxJRj3NPu9EoD0LFZssRbk6LBg4YPN5nFvQvs";}
-      {fingerprint = "lX5ewVcaQLxuzqI92gujs3jFNki4d8qF+PATexMijoQ";}
-      {fingerprint = "elY15tXap1tddxbBVoUoAioe1u0RDWti5rc9cauSmwo";}
+      { fingerprint = "U+vNNrQxJRj3NPu9EoD0LFZssRbk6LBg4YPN5nFvQvs"; }
+      { fingerprint = "lX5ewVcaQLxuzqI92gujs3jFNki4d8qF+PATexMijoQ"; }
+      { fingerprint = "elY15tXap1tddxbBVoUoAioe1u0RDWti5rc9cauSmwo"; }
     ];
   };
   figsoda = {
@@ -6609,7 +6741,8 @@ file located in the root of the Nixpkgs repo.
     github = "Flakebi";
     githubId = 6499211;
     name = "Sebastian Neubauer";
-    keys = [{fingerprint = "2F93 661D AC17 EA98 A104  F780 ECC7 55EE 583C 1672";}];
+    keys =
+      [{ fingerprint = "2F93 661D AC17 EA98 A104  F780 ECC7 55EE 583C 1672"; }];
   };
   flandweber = {
     email = "finn@landweber.xyz";
@@ -6715,7 +6848,8 @@ file located in the root of the Nixpkgs repo.
     githubId = 34962634;
     matrix = "@foodogsquared:matrix.org";
     name = "Gabriel Arazas";
-    keys = [{fingerprint = "DDD7 D0BD 602E 564B AA04  FC35 1431 0D91 4115 2B92";}];
+    keys =
+      [{ fingerprint = "DDD7 D0BD 602E 564B AA04  FC35 1431 0D91 4115 2B92"; }];
   };
   fooker = {
     email = "fooker@lab.sh";
@@ -6728,7 +6862,8 @@ file located in the root of the Nixpkgs repo.
     github = "foolnotion";
     githubId = 844222;
     name = "Bogdan Burlacu";
-    keys = [{fingerprint = "B722 6464 838F 8BDB 2BEA  C8C8 5B0E FDDF BA81 6105";}];
+    keys =
+      [{ fingerprint = "B722 6464 838F 8BDB 2BEA  C8C8 5B0E FDDF BA81 6105"; }];
   };
   Forden = {
     email = "forden@zuku.tech";
@@ -6753,7 +6888,8 @@ file located in the root of the Nixpkgs repo.
     github = "fpletz";
     githubId = 114159;
     name = "Franz Pletz";
-    keys = [{fingerprint = "8A39 615D CE78 AF08 2E23  F303 846F DED7 7926 17B4";}];
+    keys =
+      [{ fingerprint = "8A39 615D CE78 AF08 2E23  F303 846F DED7 7926 17B4"; }];
   };
   fps = {
     email = "mista.tapas@gmx.net";
@@ -6865,7 +7001,8 @@ file located in the root of the Nixpkgs repo.
     githubId = 10263813;
     name = "Dominic Shelton";
     matrix = "@frogamic:beeper.com";
-    keys = [{fingerprint = "779A 7CA8 D51C C53A 9C51  43F7 AAE0 70F0 67EC 00A5";}];
+    keys =
+      [{ fingerprint = "779A 7CA8 D51C C53A 9C51  43F7 AAE0 70F0 67EC 00A5"; }];
   };
   frontear = {
     name = "Ali Rizvi";
@@ -6873,7 +7010,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@frontear:matrix.org";
     github = "Frontear";
     githubId = 31909298;
-    keys = [{fingerprint = "C170 11B7 C0AA BB3F 7415  022C BCB5 CEFD E222 82F5";}];
+    keys =
+      [{ fingerprint = "C170 11B7 C0AA BB3F 7415  022C BCB5 CEFD E222 82F5"; }];
   };
   frontsideair = {
     email = "photonia@gmail.com";
@@ -6898,7 +7036,8 @@ file located in the root of the Nixpkgs repo.
     email = "luiz@lferraz.com";
     github = "Fryuni";
     githubId = 11063910;
-    keys = [{fingerprint = "2109 4B0E 560B 031E F539  62C8 2B56 8731 DB24 47EC";}];
+    keys =
+      [{ fingerprint = "2109 4B0E 560B 031E F539  62C8 2B56 8731 DB24 47EC"; }];
   };
   fsagbuya = {
     email = "fa@m-labs.ph";
@@ -6954,7 +7093,8 @@ file located in the root of the Nixpkgs repo.
     github = "funkeleinhorn";
     githubId = 103313934;
     name = "Funkeleinhorn";
-    keys = [{fingerprint = "689D 1C81 DA0D 1EB2 F029  D24E C7BE A25A 0A33 5A72";}];
+    keys =
+      [{ fingerprint = "689D 1C81 DA0D 1EB2 F029  D24E C7BE A25A 0A33 5A72"; }];
   };
   fusion809 = {
     email = "brentonhorne77@gmail.com";
@@ -6990,7 +7130,8 @@ file located in the root of the Nixpkgs repo.
     github = "fx-chun";
     githubId = 40049608;
     name = "Faye Chun";
-    keys = [{fingerprint = "ACB8 DB1F E88D A908 6332  BDB1 5A71 B010 2FD7 3FC0";}];
+    keys =
+      [{ fingerprint = "ACB8 DB1F E88D A908 6332  BDB1 5A71 B010 2FD7 3FC0"; }];
   };
   fxfactorial = {
     email = "edgar.factorial@gmail.com";
@@ -7034,14 +7175,16 @@ file located in the root of the Nixpkgs repo.
     github = "gabyx";
     githubId = 647437;
     name = "Gabriel Nützi";
-    keys = [{fingerprint = "90AE CCB9 7AD3 4CE4 3AED  9402 E969 172A B075 7EB8";}];
+    keys =
+      [{ fingerprint = "90AE CCB9 7AD3 4CE4 3AED  9402 E969 172A B075 7EB8"; }];
   };
   gador = {
     email = "florian.brandes@posteo.de";
     github = "gador";
     githubId = 1883533;
     name = "Florian Brandes";
-    keys = [{fingerprint = "0200 3EF8 8D2B CF2D 8F00  FFDC BBB3 E40E 5379 7FD9";}];
+    keys =
+      [{ fingerprint = "0200 3EF8 8D2B CF2D 8F00  FFDC BBB3 E40E 5379 7FD9"; }];
   };
   gaelreyrol = {
     email = "me@gaelreyrol.dev";
@@ -7049,7 +7192,8 @@ file located in the root of the Nixpkgs repo.
     name = "Gaël Reyrol";
     github = "gaelreyrol";
     githubId = 498465;
-    keys = [{fingerprint = "3492 D8FA ACFF 4C5F A56E  50B7 DFB9 B69A 2C42 7F61";}];
+    keys =
+      [{ fingerprint = "3492 D8FA ACFF 4C5F A56E  50B7 DFB9 B69A 2C42 7F61"; }];
   };
   GaetanLepage = {
     email = "gaetan@glepage.com";
@@ -7069,7 +7213,8 @@ file located in the root of the Nixpkgs repo.
     name = "The Galaxy";
     github = "ga1aksy";
     githubId = 148551648;
-    keys = [{fingerprint = "48CA 3873 9E9F CA8E 76A0  835A E3DE CF85 4212 E1EA";}];
+    keys =
+      [{ fingerprint = "48CA 3873 9E9F CA8E 76A0  835A E3DE CF85 4212 E1EA"; }];
   };
   gal_bolle = {
     email = "florent.becker@ens-lyon.org";
@@ -7189,14 +7334,16 @@ file located in the root of the Nixpkgs repo.
     email = "genericnerdyusername@proton.me";
     github = "GenericNerdyUsername";
     githubId = 111183546;
-    keys = [{fingerprint = "58CE D4BE 6B10 149E DA80  A990 2F48 6356 A4CB 30F3";}];
+    keys =
+      [{ fingerprint = "58CE D4BE 6B10 149E DA80  A990 2F48 6356 A4CB 30F3"; }];
   };
   genofire = {
     name = "genofire";
     email = "geno+dev@fireorbit.de";
     github = "genofire";
     githubId = 6905586;
-    keys = [{fingerprint = "386E D1BF 848A BB4A 6B4A  3C45 FC83 907C 125B C2BC";}];
+    keys =
+      [{ fingerprint = "386E D1BF 848A BB4A 6B4A  3C45 FC83 907C 125B C2BC"; }];
   };
   geoffreyfrogeye = {
     name = "Geoffrey Frogeye";
@@ -7204,14 +7351,16 @@ file located in the root of the Nixpkgs repo.
     matrix = "@geoffrey:frogeye.fr";
     github = "GeoffreyFrogeye";
     githubId = 1685403;
-    keys = [{fingerprint = "4FBA 930D 314A 0321 5E2C  DB0A 8312 C8CA C1BA C289";}];
+    keys =
+      [{ fingerprint = "4FBA 930D 314A 0321 5E2C  DB0A 8312 C8CA C1BA C289"; }];
   };
   georgesalkhouri = {
     name = "Georges Alkhouri";
     email = "incense.stitch_0w@icloud.com";
     github = "GeorgesAlkhouri";
     githubId = 6077574;
-    keys = [{fingerprint = "1608 9E8D 7C59 54F2 6A7A 7BD0 8BD2 09DC C54F D339";}];
+    keys =
+      [{ fingerprint = "1608 9E8D 7C59 54F2 6A7A 7BD0 8BD2 09DC C54F D339"; }];
   };
   georgewhewell = {
     email = "georgerw@gmail.com";
@@ -7224,7 +7373,8 @@ file located in the root of the Nixpkgs repo.
     github = "georgyo";
     githubId = 19374;
     name = "George Shammas";
-    keys = [{fingerprint = "D0CF 440A A703 E0F9 73CB  A078 82BB 70D5 41AE 2DB4";}];
+    keys =
+      [{ fingerprint = "D0CF 440A A703 E0F9 73CB  A078 82BB 70D5 41AE 2DB4"; }];
   };
   gepbird = {
     email = "gutyina.gergo.2@gmail.com";
@@ -7232,8 +7382,8 @@ file located in the root of the Nixpkgs repo.
     githubId = 29818440;
     name = "Gutyina Gergő";
     keys = [
-      {fingerprint = "RoAfvqa6w1l8Vdm3W60TDXurYwJ6h03VEGD+wDNGEwc";}
-      {fingerprint = "MP2UpIRtJpbFFqyucP431H/FPCfn58UhEUTro4lXtRs";}
+      { fingerprint = "RoAfvqa6w1l8Vdm3W60TDXurYwJ6h03VEGD+wDNGEwc"; }
+      { fingerprint = "MP2UpIRtJpbFFqyucP431H/FPCfn58UhEUTro4lXtRs"; }
     ];
   };
   gerg-l = {
@@ -7309,7 +7459,8 @@ file located in the root of the Nixpkgs repo.
     github = "ghthor";
     githubId = 160298;
     name = "Will Owens";
-    keys = [{fingerprint = "8E98 BB01 BFF8 AEA4 E303  FC4C 8074 09C9 2CE2 3033";}];
+    keys =
+      [{ fingerprint = "8E98 BB01 BFF8 AEA4 E303  FC4C 8074 09C9 2CE2 3033"; }];
   };
   ghuntley = {
     email = "ghuntley@ghuntley.com";
@@ -7328,7 +7479,8 @@ file located in the root of the Nixpkgs repo.
     github = "gigglesquid";
     githubId = 3685154;
     name = "Jack connors";
-    keys = [{fingerprint = "21DF 8034 B212 EDFF 9F19  9C19 F65B 7583 7ABF D019";}];
+    keys =
+      [{ fingerprint = "21DF 8034 B212 EDFF 9F19  9C19 F65B 7583 7ABF D019"; }];
   };
   gila = {
     email = "jeffry.molanus@gmail.com";
@@ -7412,7 +7564,8 @@ file located in the root of the Nixpkgs repo.
     email = "root@gws.fyi";
     github = "glittershark";
     githubId = 1481027;
-    keys = [{fingerprint = "0F11 A989 879E 8BBB FDC1  E236 44EF 5B5E 861C 09A7";}];
+    keys =
+      [{ fingerprint = "0F11 A989 879E 8BBB FDC1  E236 44EF 5B5E 861C 09A7"; }];
   };
   gloaming = {
     email = "ch9871@gmail.com";
@@ -7453,7 +7606,8 @@ file located in the root of the Nixpkgs repo.
     github = "Gobidev";
     githubId = 50576978;
     name = "Adrian Groh";
-    keys = [{fingerprint = "62BD BF30 83E9 7076 9665 B60B 3AA3 153E 98B0 D771";}];
+    keys =
+      [{ fingerprint = "62BD BF30 83E9 7076 9665 B60B 3AA3 153E 98B0 D771"; }];
   };
   goertzenator = {
     email = "daniel.goertzen@gmail.com";
@@ -7472,7 +7626,8 @@ file located in the root of the Nixpkgs repo.
     github = "GoldsteinE";
     githubId = 12019211;
     name = "Maximilian Siling";
-    keys = [{fingerprint = "0BAF 2D87 CB43 746F 6237  2D78 DE60 31AB A0BB 269A";}];
+    keys =
+      [{ fingerprint = "0BAF 2D87 CB43 746F 6237  2D78 DE60 31AB A0BB 269A"; }];
   };
   Golo300 = {
     email = "lanzingertm@gmail.com";
@@ -7503,21 +7658,24 @@ file located in the root of the Nixpkgs repo.
     email = "gauvain@govanify.com";
     github = "GovanifY";
     githubId = 6375438;
-    keys = [{fingerprint = "5214 2D39 A7CE F8FA 872B  CA7F DE62 E1E2 A614 5556";}];
+    keys =
+      [{ fingerprint = "5214 2D39 A7CE F8FA 872B  CA7F DE62 E1E2 A614 5556"; }];
   };
   gp2112 = {
     email = "me@guip.dev";
     github = "gp2112";
     githubId = 26512375;
     name = "Guilherme Paixão";
-    keys = [{fingerprint = "4382 7E28 86E5 C34F 38D5  7753 8C81 4D62 5FBD 99D1";}];
+    keys =
+      [{ fingerprint = "4382 7E28 86E5 C34F 38D5  7753 8C81 4D62 5FBD 99D1"; }];
   };
   gpanders = {
     name = "Gregory Anders";
     email = "greg@gpanders.com";
     github = "gpanders";
     githubId = 8965202;
-    keys = [{fingerprint = "B9D5 0EDF E95E ECD0 C135  00A9 56E9 3C2F B6B0 8BDB";}];
+    keys =
+      [{ fingerprint = "B9D5 0EDF E95E ECD0 C135  00A9 56E9 3C2F B6B0 8BDB"; }];
   };
   gpl = {
     email = "nixos-6c64ce18-bbbc-414f-8dcb-f9b6b47fe2bc@isopleth.org";
@@ -7578,14 +7736,16 @@ file located in the root of the Nixpkgs repo.
     github = "GRBurst";
     githubId = 4647221;
     name = "GRBurst";
-    keys = [{fingerprint = "7FC7 98AB 390E 1646 ED4D  8F1F 797F 6238 68CD 00C2";}];
+    keys =
+      [{ fingerprint = "7FC7 98AB 390E 1646 ED4D  8F1F 797F 6238 68CD 00C2"; }];
   };
   greaka = {
     email = "git@greaka.de";
     github = "greaka";
     githubId = 2805834;
     name = "Greaka";
-    keys = [{fingerprint = "6275 FB5C C9AC 9D85 FF9E  44C5 EE92 A5CD C367 118C";}];
+    keys =
+      [{ fingerprint = "6275 FB5C C9AC 9D85 FF9E  44C5 EE92 A5CD C367 118C"; }];
   };
   greg = {
     email = "greg.hellings@gmail.com";
@@ -7744,7 +7904,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@h7x4:nani.wtf";
     github = "h7x4";
     githubId = 14929991;
-    keys = [{fingerprint = "F7D3 7890 228A 9074 40E1  FD48 46B9 228E 814A 2AAC";}];
+    keys =
+      [{ fingerprint = "F7D3 7890 228A 9074 40E1  FD48 46B9 228E 814A 2AAC"; }];
   };
   hacker1024 = {
     name = "hacker1024";
@@ -7805,7 +7966,8 @@ file located in the root of the Nixpkgs repo.
     github = "HaoZeke";
     githubId = 4336207;
     name = "Rohit Goswami";
-    keys = [{fingerprint = "74B1 F67D 8E43 A94A 7554  0768 9CCC E364 02CB 49A6";}];
+    keys =
+      [{ fingerprint = "74B1 F67D 8E43 A94A 7554  0768 9CCC E364 02CB 49A6"; }];
   };
   happyalu = {
     email = "alok@parlikar.com";
@@ -7831,7 +7993,8 @@ file located in the root of the Nixpkgs repo.
     github = "hardselius";
     githubId = 1422583;
     name = "Martin Hardselius";
-    keys = [{fingerprint = "3F35 E4CA CBF4 2DE1 2E90  53E5 03A6 E6F7 8693 6619";}];
+    keys =
+      [{ fingerprint = "3F35 E4CA CBF4 2DE1 2E90  53E5 03A6 E6F7 8693 6619"; }];
   };
   harrisonthorne = {
     email = "harrisonthorne@proton.me";
@@ -7899,7 +8062,8 @@ file located in the root of the Nixpkgs repo.
     email = "hdhog@hdhog.ru";
     github = "hdhog";
     githubId = 386666;
-    keys = [{fingerprint = "A25F 6321 AAB4 4151 4085  9924 952E ACB7 6703 BA63";}];
+    keys =
+      [{ fingerprint = "A25F 6321 AAB4 4151 4085  9924 952E ACB7 6703 BA63"; }];
   };
   hectorj = {
     email = "hector.jusforgues+nixos@gmail.com";
@@ -8041,7 +8205,8 @@ file located in the root of the Nixpkgs repo.
     github = "heyimnova";
     githubId = 115728866;
     name = "Nova Witterick";
-    keys = [{fingerprint = "4304 6B43 8D83 078E 3DF7  10D6 DEB0 E15C 6D2A 5A7C";}];
+    keys =
+      [{ fingerprint = "4304 6B43 8D83 078E 3DF7  10D6 DEB0 E15C 6D2A 5A7C"; }];
   };
   hh = {
     email = "hh@m-labs.hk";
@@ -8086,7 +8251,8 @@ file located in the root of the Nixpkgs repo.
     github = "vale981";
     githubId = 4025991;
     name = "Valentin Boettcher";
-    keys = [{fingerprint = "45A9 9917 578C D629 9F5F  B5B4 C22D 4DE4 D7B3 2D19";}];
+    keys =
+      [{ fingerprint = "45A9 9917 578C D629 9F5F  B5B4 C22D 4DE4 D7B3 2D19"; }];
   };
   hitsmaxft = {
     name = "Bhe Hongtyu";
@@ -8105,7 +8271,8 @@ file located in the root of the Nixpkgs repo.
     name = "Henrik Jonsson";
     github = "hkjn";
     githubId = 287215;
-    keys = [{fingerprint = "D618 7A03 A40A 3D56 62F5  4B46 03EF BF83 9A5F DC15";}];
+    keys =
+      [{ fingerprint = "D618 7A03 A40A 3D56 62F5  4B46 03EF BF83 9A5F DC15"; }];
   };
   hleboulanger = {
     email = "hleboulanger@protonmail.com";
@@ -8130,7 +8297,8 @@ file located in the root of the Nixpkgs repo.
     email = "hello@haseebmajid.dev";
     github = "hmajid2301";
     githubId = 998807;
-    keys = [{fingerprint = "A236 785D 59F1 9076 1E9C E8EC 7828 3DB3 D233 E1F9";}];
+    keys =
+      [{ fingerprint = "A236 785D 59F1 9076 1E9C E8EC 7828 3DB3 D233 E1F9"; }];
   };
   hmenke = {
     name = "Henri Menke";
@@ -8138,7 +8306,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@hmenke:matrix.org";
     github = "hmenke";
     githubId = 1903556;
-    keys = [{fingerprint = "F1C5 760E 45B9 9A44 72E9  6BFB D65C 9AFB 4C22 4DA3";}];
+    keys =
+      [{ fingerprint = "F1C5 760E 45B9 9A44 72E9  6BFB D65C 9AFB 4C22 4DA3"; }];
   };
   hodapp = {
     email = "hodapp87@gmail.com";
@@ -8182,7 +8351,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@honnip:matrix.org";
     github = "honnip";
     githubId = 108175486;
-    keys = [{fingerprint = "E4DD 51F7 FA3F DCF1 BAF6  A72C 576E 43EF 8482 E415";}];
+    keys =
+      [{ fingerprint = "E4DD 51F7 FA3F DCF1 BAF6  A72C 576E 43EF 8482 E415"; }];
   };
   hoppla20 = {
     email = "privat@vincentcui.de";
@@ -8245,7 +8415,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@huantian:huantian.dev";
     github = "huantianad";
     githubId = 20760920;
-    keys = [{fingerprint = "731A 7A05 AD8B 3AE5 956A  C227 4A03 18E0 4E55 5DE5";}];
+    keys =
+      [{ fingerprint = "731A 7A05 AD8B 3AE5 956A  C227 4A03 18E0 4E55 5DE5"; }];
   };
   hubble = {
     name = "Hubble the Wolverine";
@@ -8277,7 +8448,8 @@ file located in the root of the Nixpkgs repo.
     github = "HugoReeves";
     githubId = 20039091;
     name = "Hugo Reeves";
-    keys = [{fingerprint = "78C2 E81C 828A 420B 269A  EBC1 49FA 39F8 A7F7 35F9";}];
+    keys =
+      [{ fingerprint = "78C2 E81C 828A 420B 269A  EBC1 49FA 39F8 A7F7 35F9"; }];
   };
   hulr = {
     github = "hulr";
@@ -8301,7 +8473,8 @@ file located in the root of the Nixpkgs repo.
     github = "Huy-Ngo";
     name = "Ngô Ngọc Đức Huy";
     githubId = 19296926;
-    keys = [{fingerprint = "DF12 23B1 A9FD C5BE 3DA5  B6F7 904A F1C7 CDF6 95C3";}];
+    keys =
+      [{ fingerprint = "DF12 23B1 A9FD C5BE 3DA5  B6F7 904A F1C7 CDF6 95C3"; }];
   };
   hypersw = {
     email = "baltic@hypersw.net";
@@ -8320,7 +8493,8 @@ file located in the root of the Nixpkgs repo.
     email = "bryan@hyshka.com";
     github = "hyshka";
     githubId = 2090758;
-    keys = [{fingerprint = "24F4 1925 28C4 8797 E539  F247 DB2D 93D1 BFAA A6EA";}];
+    keys =
+      [{ fingerprint = "24F4 1925 28C4 8797 E539  F247 DB2D 93D1 BFAA A6EA"; }];
   };
   hyzual = {
     email = "hyzual@gmail.com";
@@ -8344,7 +8518,8 @@ file located in the root of the Nixpkgs repo.
     github = "iagocq";
     githubId = 18238046;
     name = "Iago Manoel Brito";
-    keys = [{fingerprint = "DF90 9D58 BEE4 E73A 1B8C  5AF3 35D3 9F9A 9A1B C8DA";}];
+    keys =
+      [{ fingerprint = "DF90 9D58 BEE4 E73A 1B8C  5AF3 35D3 9F9A 9A1B C8DA"; }];
   };
   iammrinal0 = {
     email = "nixpkgs@mrinalpurohit.in";
@@ -8382,7 +8557,8 @@ file located in the root of the Nixpkgs repo.
     github = "ibizaman";
     githubId = 1044950;
     name = "Pierre Penninckx";
-    keys = [{fingerprint = "A01F 10C6 7176 B2AE 2A34  1A56 D4C5 C37E 6031 A3FE";}];
+    keys =
+      [{ fingerprint = "A01F 10C6 7176 B2AE 2A34  1A56 D4C5 C37E 6031 A3FE"; }];
   };
   iblech = {
     email = "iblech@speicherleck.de";
@@ -8586,7 +8762,8 @@ file located in the root of the Nixpkgs repo.
     github = "impl";
     githubId = 41129;
     name = "Noah Fontes";
-    keys = [{fingerprint = "F5B2 BE1B 9AAD 98FE 2916  5597 3665 FFF7 9D38 7BAA";}];
+    keys =
+      [{ fingerprint = "F5B2 BE1B 9AAD 98FE 2916  5597 3665 FFF7 9D38 7BAA"; }];
   };
   imrying = {
     email = "philiprying@gmail.com";
@@ -8630,7 +8807,8 @@ file located in the root of the Nixpkgs repo.
     github = "infinisil";
     githubId = 20525370;
     name = "Silvan Mosberger";
-    keys = [{fingerprint = "6C2B 55D4 4E04 8266 6B7D  DA1A 422E 9EDA E015 7170";}];
+    keys =
+      [{ fingerprint = "6C2B 55D4 4E04 8266 6B7D  DA1A 422E 9EDA E015 7170"; }];
   };
   infinitivewitch = {
     name = "Infinitive Witch";
@@ -8638,7 +8816,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@infinitivewitch:fedora.im";
     github = "infinitivewitch";
     githubId = 128256833;
-    keys = [{fingerprint = "CF3D F4AD C7BD 1FDB A88B  E4B3 CA2D 43DA 939D 94FB";}];
+    keys =
+      [{ fingerprint = "CF3D F4AD C7BD 1FDB A88B  E4B3 CA2D 43DA 939D 94FB"; }];
   };
   ingenieroariel = {
     email = "ariel@nunez.co";
@@ -8651,7 +8830,8 @@ file located in the root of the Nixpkgs repo.
     github = "Intuinewin";
     githubId = 13691729;
     name = "Antoine Labarussias";
-    keys = [{fingerprint = "5CB5 9AA0 D180 1997 2FB3  E0EC 943A 1DE9 372E BE4E";}];
+    keys =
+      [{ fingerprint = "5CB5 9AA0 D180 1997 2FB3  E0EC 943A 1DE9 372E BE4E"; }];
   };
   invokes-su = {
     email = "nixpkgs-commits@deshaw.com";
@@ -8688,7 +8868,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@irenes:matrix.org";
     github = "IreneKnapp";
     githubId = 157678;
-    keys = [{fingerprint = "E864 BDFA AB55 36FD C905  5195 DBF2 52AF FB26 19FD";}];
+    keys =
+      [{ fingerprint = "E864 BDFA AB55 36FD C905  5195 DBF2 52AF FB26 19FD"; }];
   };
   ironicbadger = {
     email = "alexktz@gmail.com";
@@ -8719,7 +8900,8 @@ file located in the root of the Nixpkgs repo.
     email = "isgy@teiyg.com";
     github = "tgys";
     githubId = 13622947;
-    keys = [{fingerprint = "1412 816B A9FA F62F D051 1975 D3E1 B013 B463 1293";}];
+    keys =
+      [{ fingerprint = "1412 816B A9FA F62F D051 1975 D3E1 B013 B463 1293"; }];
   };
   ius = {
     email = "j.de.gram@gmail.com";
@@ -8751,13 +8933,15 @@ file located in the root of the Nixpkgs repo.
     github = "ivanbrennan";
     githubId = 1672874;
     name = "Ivan Brennan";
-    keys = [{fingerprint = "7311 2700 AB4F 4CDF C68C  F6A5 79C3 C47D C652 EA54";}];
+    keys =
+      [{ fingerprint = "7311 2700 AB4F 4CDF C68C  F6A5 79C3 C47D C652 EA54"; }];
   };
   ivankovnatsky = {
     github = "ivankovnatsky";
     githubId = 75213;
     name = "Ivan Kovnatsky";
-    keys = [{fingerprint = "6BD3 7248 30BD 941E 9180  C1A3 3A33 FA4C 82ED 674F";}];
+    keys =
+      [{ fingerprint = "6BD3 7248 30BD 941E 9180  C1A3 3A33 FA4C 82ED 674F"; }];
   };
   ivanmoreau = {
     email = "Iván Molina Rebolledo";
@@ -8854,7 +9038,8 @@ file located in the root of the Nixpkgs repo.
     email = "contact@ja1den.me";
     github = "ja1den";
     githubId = 49811314;
-    keys = [{fingerprint = "CC36 4CF4 32DD 443F 27FC  033C 3475 AA20 D72F 6A93";}];
+    keys =
+      [{ fingerprint = "CC36 4CF4 32DD 443F 27FC  033C 3475 AA20 D72F 6A93"; }];
   };
   jab = {
     name = "Joshua Bronson";
@@ -8910,7 +9095,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@jakehamilton:matrix.org";
     github = "jakehamilton";
     githubId = 7005773;
-    keys = [{fingerprint = "B982 0250 1720 D540 6A18  2DA8 188E 4945 E85B 2D21";}];
+    keys =
+      [{ fingerprint = "B982 0250 1720 D540 6A18  2DA8 188E 4945 E85B 2D21"; }];
   };
   jakeisnt = {
     name = "Jacob Chvatal";
@@ -9106,7 +9292,8 @@ file located in the root of the Nixpkgs repo.
     github = "jcouyang";
     githubId = 1235045;
     name = "Jichao Ouyang";
-    keys = [{fingerprint = "A506 C38D 5CC8 47D0 DF01  134A DA8B 833B 5260 4E63";}];
+    keys =
+      [{ fingerprint = "A506 C38D 5CC8 47D0 DF01  134A DA8B 833B 5260 4E63"; }];
   };
   jcs090218 = {
     email = "jcs090218@gmail.com";
@@ -9142,7 +9329,8 @@ file located in the root of the Nixpkgs repo.
     email = "jdanek@redhat.com";
     github = "jirkadanek";
     githubId = 17877663;
-    keys = [{fingerprint = "D4A6 F051 AD58 2E7C BCED  5439 6927 5CAD F15D 872E";}];
+    keys =
+      [{ fingerprint = "D4A6 F051 AD58 2E7C BCED  5439 6927 5CAD F15D 872E"; }];
     name = "Jiri Daněk";
   };
   jdbaldry = {
@@ -9283,7 +9471,8 @@ file located in the root of the Nixpkgs repo.
     github = "jfchevrette";
     githubId = 3001;
     name = "Jean-Francois Chevrette";
-    keys = [{fingerprint = "B612 96A9 498E EECD D5E9  C0F0 67A0 5858 0129 0DC6";}];
+    keys =
+      [{ fingerprint = "B612 96A9 498E EECD D5E9  C0F0 67A0 5858 0129 0DC6"; }];
   };
   jflanglois = {
     email = "yourstruly@julienlanglois.me";
@@ -9296,7 +9485,8 @@ file located in the root of the Nixpkgs repo.
     email = "jeremyfleischman@gmail.com";
     github = "jfly";
     githubId = 277474;
-    keys = [{fingerprint = "F1F1 3395 8E8E 9CC4 D9FC  9647 1931 9CD8 416A 642B";}];
+    keys =
+      [{ fingerprint = "F1F1 3395 8E8E 9CC4 D9FC  9647 1931 9CD8 416A 642B"; }];
   };
   jfroche = {
     name = "Jean-François Roche";
@@ -9304,7 +9494,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@jfroche:matrix.pyxel.cloud";
     github = "jfroche";
     githubId = 207369;
-    keys = [{fingerprint = "7EB1 C02A B62B B464 6D7C  E4AE D1D0 9DE1 69EA 19A0";}];
+    keys =
+      [{ fingerprint = "7EB1 C02A B62B B464 6D7C  E4AE D1D0 9DE1 69EA 19A0"; }];
   };
   jfvillablanca = {
     email = "jmfv.dev@gmail.com";
@@ -9427,7 +9618,8 @@ file located in the root of the Nixpkgs repo.
     github = "jlamur";
     githubId = 7054317;
     name = "Jules Lamur";
-    keys = [{fingerprint = "B768 6CD7 451A 650D 9C54  4204 6710 CF0C 1CBD 7762";}];
+    keys =
+      [{ fingerprint = "B768 6CD7 451A 650D 9C54  4204 6710 CF0C 1CBD 7762"; }];
   };
   jlbribeiro = {
     email = "nix@jlbribeiro.com";
@@ -9494,7 +9686,7 @@ file located in the root of the Nixpkgs repo.
         fingerprint = "EC08 7AA3 DEAD A972 F015  6371 DC7A E56A E98E 02D7";
       }
       # Email encryption
-      {fingerprint = "816D 23F5 E672 EC58 7674  4A73 197F 9A63 2D13 9E30";}
+      { fingerprint = "816D 23F5 E672 EC58 7674  4A73 197F 9A63 2D13 9E30"; }
     ];
   };
   jmettes = {
@@ -9561,7 +9753,8 @@ file located in the root of the Nixpkgs repo.
     github = "JoaquinTrinanes";
     name = "Joaquín Triñanes";
     githubId = 1385934;
-    keys = [{fingerprint = "3A13 5C15 E1D5 850D 2F90  AB25 6E14 46DD 451C 6BAF";}];
+    keys =
+      [{ fingerprint = "3A13 5C15 E1D5 850D 2F90  AB25 6E14 46DD 451C 6BAF"; }];
   };
   jobojeha = {
     email = "jobojeha@jeppener.de";
@@ -9719,7 +9912,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@jojosch:jswc.de";
     github = "jojosch";
     githubId = 327488;
-    keys = [{fingerprint = "7249 70E6 A661 D84E 8B47  678A 0590 93B1 A278 BCD0";}];
+    keys =
+      [{ fingerprint = "7249 70E6 A661 D84E 8B47  678A 0590 93B1 A278 BCD0"; }];
   };
   jokatzke = {
     email = "jokatzke@fastmail.com";
@@ -9731,12 +9925,10 @@ file located in the root of the Nixpkgs repo.
     email = "ioannis.koutras@gmail.com";
     github = "jokogr";
     githubId = 1252547;
-    keys = [
-      {
-        # compare with https://keybase.io/joko
-        fingerprint = "B154 A8F9 0610 DB45 0CA8  CF39 85EA E7D9 DF56 C5CA";
-      }
-    ];
+    keys = [{
+      # compare with https://keybase.io/joko
+      fingerprint = "B154 A8F9 0610 DB45 0CA8  CF39 85EA E7D9 DF56 C5CA";
+    }];
     name = "Ioannis Koutras";
   };
   jonaenz = {
@@ -9745,7 +9937,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@jona:matrix.jonaenz.de";
     github = "JonaEnz";
     githubId = 57130301;
-    keys = [{fingerprint = "1CC5 B67C EB9A 13A5 EDF6 F10E 0B4A 3662 FC58 9202";}];
+    keys =
+      [{ fingerprint = "1CC5 B67C EB9A 13A5 EDF6 F10E 0B4A 3662 FC58 9202"; }];
   };
   jonafato = {
     email = "jon@jonafato.com";
@@ -9993,7 +10186,8 @@ file located in the root of the Nixpkgs repo.
     name = "Julien Coolen";
     github = "jtcoolen";
     githubId = 54635632;
-    keys = [{fingerprint = "4C68 56EE DFDA 20FB 77E8  9169 1964 2151 C218 F6F5";}];
+    keys =
+      [{ fingerprint = "4C68 56EE DFDA 20FB 77E8  9169 1964 2151 C218 F6F5"; }];
   };
   jtobin = {
     email = "jared@jtobin.io";
@@ -10026,7 +10220,8 @@ file located in the root of the Nixpkgs repo.
     github = "jcmuller";
     matrix = "@jcmuller@beeper.com";
     name = "Juan C. Müller";
-    keys = [{fingerprint = "D78D 25D8 A1B8 2596 267F  35B8 F44E A51A 28F9 B4A7";}];
+    keys =
+      [{ fingerprint = "D78D 25D8 A1B8 2596 267F  35B8 F44E A51A 28F9 B4A7"; }];
   };
   juaningan = {
     email = "juaningan@gmail.com";
@@ -10137,7 +10332,8 @@ file located in the root of the Nixpkgs repo.
     github = "jvanbruegge";
     githubId = 1529052;
     name = "Jan van Brügge";
-    keys = [{fingerprint = "3513 5CE5 77AD 711F 3825  9A99 3665 72BE 7D6C 78A2";}];
+    keys =
+      [{ fingerprint = "3513 5CE5 77AD 711F 3825  9A99 3665 72BE 7D6C 78A2"; }];
   };
   jwatt = {
     email = "jwatt@broken.watch";
@@ -10205,14 +10401,16 @@ file located in the root of the Nixpkgs repo.
     github = "kachick";
     githubId = 1180335;
     name = "Kenichi Kamiya";
-    keys = [{fingerprint = "9121 5D87 20CA B405 C63F  24D2 EF6E 574D 040A E2A5";}];
+    keys =
+      [{ fingerprint = "9121 5D87 20CA B405 C63F  24D2 EF6E 574D 040A E2A5"; }];
   };
   kaction = {
     name = "Dmitry Bogatov";
     email = "KAction@disroot.org";
     github = "KAction";
     githubId = 44864956;
-    keys = [{fingerprint = "3F87 0A7C A7B4 3731 2F13  6083 749F D4DF A2E9 4236";}];
+    keys =
+      [{ fingerprint = "3F87 0A7C A7B4 3731 2F13  6083 749F D4DF A2E9 4236"; }];
   };
   kaiha = {
     email = "kai.harries@gmail.com";
@@ -10250,7 +10448,8 @@ file located in the root of the Nixpkgs repo.
     email = "kamadorueda@gmail.com";
     github = "kamadorueda";
     githubId = 47480384;
-    keys = [{fingerprint = "2BE3 BAFD 793E A349 ED1F  F00F 04D0 CEAF 916A 9A40";}];
+    keys =
+      [{ fingerprint = "2BE3 BAFD 793E A349 ED1F  F00F 04D0 CEAF 916A 9A40"; }];
   };
   kamilchm = {
     email = "kamil.chm@gmail.com";
@@ -10263,7 +10462,8 @@ file located in the root of the Nixpkgs repo.
     email = "me@kamillaova.dev";
     github = "Kamillaova";
     githubId = 54859825;
-    keys = [{fingerprint = "B2D0 AA53 8DBE 60B0 0811  3FC0 2D52 5F67 791E 5834";}];
+    keys =
+      [{ fingerprint = "B2D0 AA53 8DBE 60B0 0811  3FC0 2D52 5F67 791E 5834"; }];
   };
   kampfschlaefer = {
     email = "arnold@arnoldarts.de";
@@ -10377,7 +10577,8 @@ file located in the root of the Nixpkgs repo.
     github = "kennyballou";
     githubId = 2186188;
     name = "Kenny Ballou";
-    keys = [{fingerprint = "932F 3E8E 1C0F 4A98 95D7  B8B8 B0CA A28A 0295 8308";}];
+    keys =
+      [{ fingerprint = "932F 3E8E 1C0F 4A98 95D7  B8B8 B0CA A28A 0295 8308"; }];
   };
   kenran = {
     email = "johannes.maier@mailbox.org";
@@ -10415,7 +10616,8 @@ file located in the root of the Nixpkgs repo.
     github = "kevincox";
     githubId = 494012;
     name = "Kevin Cox";
-    keys = [{fingerprint = "B66B 891D D83B 0E67 7D84 FC30 9BB9 2CC1 552E 99AA";}];
+    keys =
+      [{ fingerprint = "B66B 891D D83B 0E67 7D84 FC30 9BB9 2CC1 552E 99AA"; }];
   };
   kevingriffin = {
     email = "me@kevin.jp";
@@ -10447,7 +10649,8 @@ file located in the root of the Nixpkgs repo.
     github = "kgtkr";
     githubId = 17868838;
     name = "kgtkr";
-    keys = [{fingerprint = "B30D BE93 81E0 3D5D F301 88C8 1F6E B951 9F57 3241";}];
+    keys =
+      [{ fingerprint = "B30D BE93 81E0 3D5D F301 88C8 1F6E B951 9F57 3241"; }];
   };
   khaneliman = {
     email = "khaneliman12@gmail.com";
@@ -10478,7 +10681,8 @@ file located in the root of the Nixpkgs repo.
     github = "khrj";
     githubId = 44947946;
     name = "Khushraj Rathod";
-    keys = [{fingerprint = "1988 3FD8 EA2E B4EC 0A93  1E22 B77B 2A40 E770 2F19";}];
+    keys =
+      [{ fingerprint = "1988 3FD8 EA2E B4EC 0A93  1E22 B77B 2A40 E770 2F19"; }];
   };
   KibaFox = {
     email = "kiba.fox@foxypossibilities.com";
@@ -10635,7 +10839,8 @@ file located in the root of the Nixpkgs repo.
     github = "kittywitch";
     githubId = 67870215;
     name = "Kat Inskip";
-    keys = [{fingerprint = "9CC6 44B5 69CD A59B C874  C4C9 E8DD E3ED 1C90 F3A0";}];
+    keys =
+      [{ fingerprint = "9CC6 44B5 69CD A59B C874  C4C9 E8DD E3ED 1C90 F3A0"; }];
   };
   kjeremy = {
     email = "kjeremy@gmail.com";
@@ -10678,7 +10883,8 @@ file located in the root of the Nixpkgs repo.
     name = "Finn Behrens";
     github = "Kloenk";
     githubId = 12898828;
-    keys = [{fingerprint = "6881 5A95 D715 D429 659B  48A4 B924 45CF C954 6F9D";}];
+    keys =
+      [{ fingerprint = "6881 5A95 D715 D429 659B  48A4 B924 45CF C954 6F9D"; }];
   };
   kmcopper = {
     email = "kmcopper@danwin1210.me";
@@ -10946,7 +11152,8 @@ file located in the root of the Nixpkgs repo.
     github = "kugland";
     githubId = 1173932;
     name = "André Kugland";
-    keys = [{fingerprint = "6A62 5E60 E3FF FCAE B3AA  50DC 1DA9 3817 80CD D833";}];
+    keys =
+      [{ fingerprint = "6A62 5E60 E3FF FCAE B3AA  50DC 1DA9 3817 80CD D833"; }];
   };
   kupac = {
     github = "Kupac";
@@ -10989,7 +11196,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@kwaa:matrix.org";
     github = "kwaa";
     githubId = 50108258;
-    keys = [{fingerprint = "ABCB A12F 1A8E 3CCC F10B  5109 4444 7777 3333 4444";}];
+    keys =
+      [{ fingerprint = "ABCB A12F 1A8E 3CCC F10B  5109 4444 7777 3333 4444"; }];
   };
   kwohlfahrt = {
     email = "kai.wohlfahrt@gmail.com";
@@ -11014,7 +11222,8 @@ file located in the root of the Nixpkgs repo.
     github = "KyleOndy";
     githubId = 1640900;
     name = "Kyle Ondy";
-    keys = [{fingerprint = "3C79 9D26 057B 64E6 D907  B0AC DB0E 3C33 491F 91C9";}];
+    keys =
+      [{ fingerprint = "3C79 9D26 057B 64E6 D907  B0AC DB0E 3C33 491F 91C9"; }];
   };
   kylesferrazza = {
     name = "Kyle Sferrazza";
@@ -11023,7 +11232,8 @@ file located in the root of the Nixpkgs repo.
     github = "kylesferrazza";
     githubId = 6677292;
 
-    keys = [{fingerprint = "5A9A 1C9B 2369 8049 3B48  CF5B 81A1 5409 4816 2372";}];
+    keys =
+      [{ fingerprint = "5A9A 1C9B 2369 8049 3B48  CF5B 81A1 5409 4816 2372"; }];
   };
   l0b0 = {
     email = "victor@engmark.name";
@@ -11048,7 +11258,8 @@ file located in the root of the Nixpkgs repo.
     email = "iam@lach.pw";
     github = "CertainLach";
     githubId = 6235312;
-    keys = [{fingerprint = "323C 95B5 DBF7 2D74 8570  C0B7 40B5 D694 8143 175F";}];
+    keys =
+      [{ fingerprint = "323C 95B5 DBF7 2D74 8570  C0B7 40B5 D694 8143 175F"; }];
     name = "Yaroslav Bolyukin";
   };
   lachrymal = {
@@ -11061,7 +11272,8 @@ file located in the root of the Nixpkgs repo.
     email = "joseph@lafreniere.xyz";
     github = "lafrenierejm";
     githubId = 11155300;
-    keys = [{fingerprint = "0375 DD9A EDD1 68A3 ADA3  9EBA EE23 6AA0 141E FCA3";}];
+    keys =
+      [{ fingerprint = "0375 DD9A EDD1 68A3 ADA3  9EBA EE23 6AA0 141E FCA3"; }];
     name = "Joseph LaFreniere";
   };
   lagoja = {
@@ -11110,7 +11322,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@Las:matrix.org";
     github = "L-as";
     githubId = 22075344;
-    keys = [{fingerprint = "A093 EA17 F450 D4D1 60A0  1194 AC45 8A7D 1087 D025";}];
+    keys =
+      [{ fingerprint = "A093 EA17 F450 D4D1 60A0  1194 AC45 8A7D 1087 D025"; }];
     name = "Las Safin";
   };
   lasandell = {
@@ -11210,14 +11423,16 @@ file located in the root of the Nixpkgs repo.
     name = "Lucius Hu";
     github = "lebensterben";
     githubId = 1222865;
-    keys = [{fingerprint = "80C6 77F2 ED0B E732 3835 A8D3 7E47 4E82 E29B 5A7A";}];
+    keys =
+      [{ fingerprint = "80C6 77F2 ED0B E732 3835 A8D3 7E47 4E82 E29B 5A7A"; }];
   };
   lecoqjacob = {
     name = "Jacob LeCoq";
     email = "lecoqjacob@gmail.com";
     githubId = 9278174;
     github = "lecoqjacob";
-    keys = [{fingerprint = "C505 1E8B 06AC 1776 6875  1B60 93AF DAD0 10B3 CB8D";}];
+    keys =
+      [{ fingerprint = "C505 1E8B 06AC 1776 6875  1B60 93AF DAD0 10B3 CB8D"; }];
   };
   ledif = {
     email = "refuse@gmail.com";
@@ -11247,7 +11462,8 @@ file located in the root of the Nixpkgs repo.
     github = "leifhelm";
     githubId = 31693262;
     name = "Jakob Leifhelm";
-    keys = [{fingerprint = "4A82 F68D AC07 9FFD 8BF0  89C4 6817 AA02 3810 0822";}];
+    keys =
+      [{ fingerprint = "4A82 F68D AC07 9FFD 8BF0  89C4 6817 AA02 3810 0822"; }];
   };
   leixb = {
     email = "abone9999+nixpkgs@gmail.com";
@@ -11255,7 +11471,8 @@ file located in the root of the Nixpkgs repo.
     github = "Leixb";
     githubId = 17183803;
     name = "Aleix Boné";
-    keys = [{fingerprint = "63D3 F436 EDE8 7E1F 1292  24AF FC03 5BB2 BB28 E15D";}];
+    keys =
+      [{ fingerprint = "63D3 F436 EDE8 7E1F 1292  24AF FC03 5BB2 BB28 E15D"; }];
   };
   lejonet = {
     email = "daniel@kuehn.se";
@@ -11272,7 +11489,8 @@ file located in the root of the Nixpkgs repo.
   leo248 = {
     github = "leo248";
     githubId = 95365184;
-    keys = [{fingerprint = "81E3 418D C1A2 9687 2C4D  96DC BB1A 818F F295 26D2";}];
+    keys =
+      [{ fingerprint = "81E3 418D C1A2 9687 2C4D  96DC BB1A 818F F295 26D2"; }];
     name = "leo248";
   };
   leo60228 = {
@@ -11281,7 +11499,8 @@ file located in the root of the Nixpkgs repo.
     github = "leo60228";
     githubId = 8355305;
     name = "leo60228";
-    keys = [{fingerprint = "5BE4 98D5 1C24 2CCD C21A  4604 AC6F 4BA0 78E6 7833";}];
+    keys =
+      [{ fingerprint = "5BE4 98D5 1C24 2CCD C21A  4604 AC6F 4BA0 78E6 7833"; }];
   };
   leona = {
     email = "nix@leona.is";
@@ -11304,7 +11523,8 @@ file located in the root of the Nixpkgs repo.
   leonm1 = {
     github = "leonm1";
     githubId = 32306579;
-    keys = [{fingerprint = "C12D F14B DC9D 64E1 44C3  4D8A 755C DA4E 5923 416A";}];
+    keys =
+      [{ fingerprint = "C12D F14B DC9D 64E1 44C3  4D8A 755C DA4E 5923 416A"; }];
     matrix = "@mattleon:matrix.org";
     name = "Matt Leon";
   };
@@ -11344,7 +11564,8 @@ file located in the root of the Nixpkgs repo.
     email = "lexugeyky@outlook.com";
     github = "LEXUGE";
     githubId = 13804737;
-    keys = [{fingerprint = "7FE2 113A A08B 695A C8B8  DDE6 AE53 B4C2 E58E DD45";}];
+    keys =
+      [{ fingerprint = "7FE2 113A A08B 695A C8B8  DDE6 AE53 B4C2 E58E DD45"; }];
   };
   lf- = {
     email = "nix-maint@lfcode.ca";
@@ -11381,7 +11602,8 @@ file located in the root of the Nixpkgs repo.
     github = "Liassica";
     githubId = 115422798;
     name = "Liassica";
-    keys = [{fingerprint = "83BE 3033 6164 B971 FA82  7036 0D34 0E59 4980 7BDD";}];
+    keys =
+      [{ fingerprint = "83BE 3033 6164 B971 FA82  7036 0D34 0E59 4980 7BDD"; }];
   };
   liberatys = {
     email = "liberatys@hey.com";
@@ -11440,7 +11662,8 @@ file located in the root of the Nixpkgs repo.
     github = "liketechnik";
     githubId = 24209689;
 
-    keys = [{fingerprint = "92D8 A09D 03DD B774 AABD 53B9 E136 2F07 D750 DB5C";}];
+    keys =
+      [{ fingerprint = "92D8 A09D 03DD B774 AABD 53B9 E136 2F07 D750 DB5C"; }];
   };
   lilacious = {
     email = "yuchenhe126@gmail.com";
@@ -11491,7 +11714,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@me:linj.tech";
     github = "jian-lin";
     githubId = 75130626;
-    keys = [{fingerprint = "80EE AAD8 43F9 3097 24B5  3D7E 27E9 7B91 E63A 7FF8";}];
+    keys =
+      [{ fingerprint = "80EE AAD8 43F9 3097 24B5  3D7E 27E9 7B91 E63A 7FF8"; }];
   };
   link2xt = {
     email = "link2xt@testrun.org";
@@ -11542,7 +11766,8 @@ file located in the root of the Nixpkgs repo.
     github = "livnev";
     githubId = 3964494;
     name = "Lev Livnev";
-    keys = [{fingerprint = "74F5 E5CC 19D3 B5CB 608F  6124 68FF 81E6 A785 0F49";}];
+    keys =
+      [{ fingerprint = "74F5 E5CC 19D3 B5CB 608F  6124 68FF 81E6 A785 0F49"; }];
   };
   liyangau = {
     email = "d@aufomm.com";
@@ -11586,7 +11811,8 @@ file located in the root of the Nixpkgs repo.
     github = "lockejan";
     githubId = 25434434;
     name = "Jan Schmitt";
-    keys = [{fingerprint = "1763 9903 2D7C 5B82 5D5A  0EAD A2BC 3C6F 1435 1991";}];
+    keys =
+      [{ fingerprint = "1763 9903 2D7C 5B82 5D5A  0EAD A2BC 3C6F 1435 1991"; }];
   };
   locochoco = {
     email = "contact@locochoco.dev";
@@ -11619,7 +11845,8 @@ file located in the root of the Nixpkgs repo.
     github = "legendofmiracles";
     githubId = 30902201;
     name = "legendofmiracles";
-    keys = [{fingerprint = "CC50 F82C 985D 2679 0703  AF15 19B0 82B3 DEFE 5451";}];
+    keys =
+      [{ fingerprint = "CC50 F82C 985D 2679 0703  AF15 19B0 82B3 DEFE 5451"; }];
   };
   longer = {
     email = "michal@mieszczak.com.pl";
@@ -11680,7 +11907,8 @@ file located in the root of the Nixpkgs repo.
     email = "loveisgrief@tuta.io";
     github = "LoveIsGrief";
     githubId = 2829538;
-    keys = [{fingerprint = "9847 4F48 18C6 4E0A F0C5  3529 E96D 1EDF A053 45EB";}];
+    keys =
+      [{ fingerprint = "9847 4F48 18C6 4E0A F0C5  3529 E96D 1EDF A053 45EB"; }];
   };
   lovek323 = {
     email = "jason@oconal.id.au";
@@ -11694,7 +11922,8 @@ file located in the root of the Nixpkgs repo.
     github = "lovesegfault";
     githubId = 7243783;
     name = "Bernardo Meurer";
-    keys = [{fingerprint = "F193 7596 57D5 6DA4 CCD4  786B F4C0 D53B 8D14 C246";}];
+    keys =
+      [{ fingerprint = "F193 7596 57D5 6DA4 CCD4  786B F4C0 D53B 8D14 C246"; }];
   };
   lowfatcomputing = {
     email = "andreas.wagner@lowfatcomputing.org";
@@ -11714,7 +11943,8 @@ file located in the root of the Nixpkgs repo.
     github = "loispostula";
     githubId = 1423612;
     name = "Loïs Postula";
-    keys = [{fingerprint = "0B4A E7C7 D3B7 53F5 3B3D  774C 3819 3C6A 09C3 9ED1";}];
+    keys =
+      [{ fingerprint = "0B4A E7C7 D3B7 53F5 3B3D  774C 3819 3C6A 09C3 9ED1"; }];
   };
   lrewega = {
     email = "lrewega@c32.ca";
@@ -11753,7 +11983,8 @@ file located in the root of the Nixpkgs repo.
     githubId = 153414530;
     matrix = "@ltstf1re:converser.eu";
     name = "Little Starfire";
-    keys = [{fingerprint = "FE6C C3C9 2ACF 4367 2B56  5B22 8603 2ACC 051A 873D";}];
+    keys =
+      [{ fingerprint = "FE6C C3C9 2ACF 4367 2B56  5B22 8603 2ACC 051A 873D"; }];
   };
   lu15w1r7h = {
     email = "lwirth2000@gmail.com";
@@ -11784,7 +12015,8 @@ file located in the root of the Nixpkgs repo.
     github = "lucas-deangelis";
     githubId = 55180995;
     name = "Lucas De Angelis";
-    keys = [{fingerprint = "3C8B D3AD 93BB 1F36 B8FF  30BD 8627 E5ED F74B 5BF4";}];
+    keys =
+      [{ fingerprint = "3C8B D3AD 93BB 1F36 B8FF  30BD 8627 E5ED F74B 5BF4"; }];
   };
   lucasew = {
     email = "lucas59356@gmail.com";
@@ -11827,7 +12059,8 @@ file located in the root of the Nixpkgs repo.
     github = "ludovicopiero";
     githubId = 44255157;
     name = "Ludovico Piero";
-    keys = [{fingerprint = "72CA 4F61 46C6 0DAB 6193  4D35 3911 DD27 6CFE 779C";}];
+    keys =
+      [{ fingerprint = "72CA 4F61 46C6 0DAB 6193  4D35 3911 DD27 6CFE 779C"; }];
   };
   lufia = {
     email = "lufia@lufia.org";
@@ -11840,7 +12073,8 @@ file located in the root of the Nixpkgs repo.
     email = "luflosi@luflosi.de";
     github = "Luflosi";
     githubId = 15217907;
-    keys = [{fingerprint = "66D1 3048 2B5F 2069 81A6  6B83 6F98 7CCF 224D 20B9";}];
+    keys =
+      [{ fingerprint = "66D1 3048 2B5F 2069 81A6  6B83 6F98 7CCF 224D 20B9"; }];
   };
   luftmensch-luftmensch = {
     email = "valentinobocchetti59@gmail.com";
@@ -11859,7 +12093,8 @@ file located in the root of the Nixpkgs repo.
     github = "propet";
     githubId = 8515861;
     name = "Luis D. Aranda Sánchez";
-    keys = [{fingerprint = "AB7C 81F4 9E07 CC64 F3E7  BC25 DCAC C6F4 AAFC C04E";}];
+    keys =
+      [{ fingerprint = "AB7C 81F4 9E07 CC64 F3E7  BC25 DCAC C6F4 AAFC C04E"; }];
   };
   luisnquin = {
     email = "lpaandres2020@gmail.com";
@@ -11886,7 +12121,8 @@ file located in the root of the Nixpkgs repo.
     name = "Luiz Ribeiro";
     github = "luizribeiro";
     githubId = 112069;
-    keys = [{fingerprint = "97A0 AE5E 03F3 499B 7D7A  65C6 76A4 1432 37EF 5817";}];
+    keys =
+      [{ fingerprint = "97A0 AE5E 03F3 499B 7D7A  65C6 76A4 1432 37EF 5817"; }];
   };
   lukas-heiligenbrunner = {
     email = "lukas.heiligenbrunner@gmail.com";
@@ -11955,12 +12191,10 @@ file located in the root of the Nixpkgs repo.
     github = "lunik1";
     githubId = 13547699;
     name = "Corin Hoad";
-    keys = [
-      {
-        # fingerprint = "BA3A 5886 AE6D 526E 20B4  57D6 6A37 DF94 8318 8492"; # old key, superseded
-        fingerprint = "6E69 6A19 4BD8 BFAE 7362  ACDB 6437 4619 95CA 7F16";
-      }
-    ];
+    keys = [{
+      # fingerprint = "BA3A 5886 AE6D 526E 20B4  57D6 6A37 DF94 8318 8492"; # old key, superseded
+      fingerprint = "6E69 6A19 4BD8 BFAE 7362  ACDB 6437 4619 95CA 7F16";
+    }];
   };
   LunNova = {
     email = "nixpkgs-maintainer@lunnova.dev";
@@ -12060,14 +12294,16 @@ file located in the root of the Nixpkgs repo.
     email = "max@haland.org";
     github = "mabster314";
     githubId = 5741741;
-    keys = [{fingerprint = "71EF 8F1F 0C24 8B4D 5CDC 1B47 74B3 D790 77EE 37A8";}];
+    keys =
+      [{ fingerprint = "71EF 8F1F 0C24 8B4D 5CDC 1B47 74B3 D790 77EE 37A8"; }];
   };
   macalinao = {
     email = "me@ianm.com";
     name = "Ian Macalinao";
     github = "macalinao";
     githubId = 401263;
-    keys = [{fingerprint = "1147 43F1 E707 6F3E 6F4B  2C96 B9A8 B592 F126 F8E8";}];
+    keys =
+      [{ fingerprint = "1147 43F1 E707 6F3E 6F4B  2C96 B9A8 B592 F126 F8E8"; }];
   };
   mac-chaffee = {
     name = "Mac Chaffee";
@@ -12099,7 +12335,8 @@ file located in the root of the Nixpkgs repo.
     github = "m-rey";
     githubId = 42996147;
     name = "Mæve";
-    keys = [{fingerprint = "96C9 D086 CC9D 7BD7 EF24  80E2 9168 796A 1CC3 AEA2";}];
+    keys =
+      [{ fingerprint = "96C9 D086 CC9D 7BD7 EF24  80E2 9168 796A 1CC3 AEA2"; }];
   };
   mafo = {
     email = "Marc.Fontaine@gmx.de";
@@ -12177,7 +12414,8 @@ file located in the root of the Nixpkgs repo.
     github = "makuru-dd";
     githubId = 58048293;
     name = "Makuru";
-    keys = [{fingerprint = "5B22 7123 362F DEF1 8F79  BF2B 4792 3A0F EEB5 51C7";}];
+    keys =
+      [{ fingerprint = "5B22 7123 362F DEF1 8F79  BF2B 4792 3A0F EEB5 51C7"; }];
   };
   malbarbo = {
     email = "malbarbo@gmail.com";
@@ -12395,7 +12633,8 @@ file located in the root of the Nixpkgs repo.
     github = "marzipankaiser";
     githubId = 2551444;
     name = "Marcial Gaißert";
-    keys = [{fingerprint = "B573 5118 0375 A872 FBBF  7770 B629 036B E399 EEE9";}];
+    keys =
+      [{ fingerprint = "B573 5118 0375 A872 FBBF  7770 B629 036B E399 EEE9"; }];
   };
   masaeedu = {
     email = "masaeedu@gmail.com";
@@ -12510,7 +12749,8 @@ file located in the root of the Nixpkgs repo.
     github = "matthewpi";
     githubId = 26559841;
     name = "Matthew Penner";
-    keys = [{fingerprint = "5118 F1CC B7B0 6C17 4DD1  5267 3131 1906 AD4C F6D6";}];
+    keys =
+      [{ fingerprint = "5118 F1CC B7B0 6C17 4DD1  5267 3131 1906 AD4C F6D6"; }];
   };
   matthiasbenaets = {
     email = "matthias.benaets@gmail.com";
@@ -12536,7 +12776,8 @@ file located in the root of the Nixpkgs repo.
     name = "Matthieu Barthel";
     github = "MatthieuBarthel";
     githubId = 435534;
-    keys = [{fingerprint = "80EB 0F2B 484A BB80 7BEF  4145 BA23 F10E AADC 2E26";}];
+    keys =
+      [{ fingerprint = "80EB 0F2B 484A BB80 7BEF  4145 BA23 F10E AADC 2E26"; }];
   };
   matthuszagh = {
     email = "huszaghmatt@gmail.com";
@@ -12568,7 +12809,8 @@ file located in the root of the Nixpkgs repo.
     githubId = 5046562;
     matrix = "@mattsturg:matrix.org";
     name = "Matt Sturgeon";
-    keys = [{fingerprint = "7082 22EA 1808 E39A 83AC  8B18 4F91 844C ED1A 8299";}];
+    keys =
+      [{ fingerprint = "7082 22EA 1808 E39A 83AC  8B18 4F91 844C ED1A 8299"; }];
   };
   matusf = {
     email = "matus.ferech@gmail.com";
@@ -12593,7 +12835,8 @@ file located in the root of the Nixpkgs repo.
     github = "mawis";
     githubId = 2042030;
     name = "Matthias Wimmer";
-    keys = [{fingerprint = "CAEC A12D CE23 37A6 6DFD  17B0 7AC7 631D 70D6 C898";}];
+    keys =
+      [{ fingerprint = "CAEC A12D CE23 37A6 6DFD  17B0 7AC7 631D 70D6 C898"; }];
   };
   max-amb = {
     email = "max_a@e.email";
@@ -12606,7 +12849,8 @@ file located in the root of the Nixpkgs repo.
     github = "maxbrunet";
     githubId = 32458727;
     name = "Maxime Brunet";
-    keys = [{fingerprint = "E9A2 EE26 EAC6 B3ED 6C10  61F3 4379 62FF 87EC FE2B";}];
+    keys =
+      [{ fingerprint = "E9A2 EE26 EAC6 B3ED 6C10  61F3 4379 62FF 87EC FE2B"; }];
   };
   maxdamantus = {
     email = "maxdamantus@gmail.com";
@@ -12643,7 +12887,8 @@ file located in the root of the Nixpkgs repo.
     github = "max-niederman";
     githubId = 19580458;
     name = "Max Niederman";
-    keys = [{fingerprint = "1DE4 424D BF77 1192 5DC4  CF5E 9AED 8814 81D8 444E";}];
+    keys =
+      [{ fingerprint = "1DE4 424D BF77 1192 5DC4  CF5E 9AED 8814 81D8 444E"; }];
   };
   maxstrid = {
     email = "mxwhenderson@gmail.com";
@@ -12751,7 +12996,8 @@ file located in the root of the Nixpkgs repo.
     github = "mccurdyc";
     githubId = 5546264;
     name = "Colton J. McCurdy";
-    keys = [{fingerprint = "D709 03C8 0BE9 ACDC 14F0  3BFB 77BF E531 397E DE94";}];
+    keys =
+      [{ fingerprint = "D709 03C8 0BE9 ACDC 14F0  3BFB 77BF E531 397E DE94"; }];
   };
   mcmtroffaes = {
     email = "matthias.troffaes@gmail.com";
@@ -12766,8 +13012,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@cnx:loang.net";
     name = "Nguyễn Gia Phong";
     keys = [
-      {fingerprint = "E90E 11B8 0493 343B 6132  E394 2714 8B2C 06A2 224B";}
-      {fingerprint = "838A FE0D 55DC 074E 360F  943A 84B6 9CE6 F3F6 B767";}
+      { fingerprint = "E90E 11B8 0493 343B 6132  E394 2714 8B2C 06A2 224B"; }
+      { fingerprint = "838A FE0D 55DC 074E 360F  943A 84B6 9CE6 F3F6 B767"; }
     ];
   };
   mcwitt = {
@@ -12799,7 +13045,8 @@ file located in the root of the Nixpkgs repo.
     github = "mdlayher";
     githubId = 1926905;
     name = "Matt Layher";
-    keys = [{fingerprint = "D709 03C8 0BE9 ACDC 14F0  3BFB 77BF E531 397E DE94";}];
+    keys =
+      [{ fingerprint = "D709 03C8 0BE9 ACDC 14F0  3BFB 77BF E531 397E DE94"; }];
   };
   mdorman = {
     email = "mdorman@jaunder.io";
@@ -12897,7 +13144,8 @@ file located in the root of the Nixpkgs repo.
     github = "melvyn2";
     githubId = 9157412;
     name = "melvyn";
-    keys = [{fingerprint = "232B 9F00 2153 CA86 849C  9224 25A2 B728 0CE3 AFF6";}];
+    keys =
+      [{ fingerprint = "232B 9F00 2153 CA86 849C  9224 25A2 B728 0CE3 AFF6"; }];
   };
   mephistophiles = {
     email = "mussitantesmortem@gmail.com";
@@ -12992,7 +13240,8 @@ file located in the root of the Nixpkgs repo.
     github = "miangraham";
     githubId = 704580;
     name = "M. Ian Graham";
-    keys = [{fingerprint = "8CE3 2906 516F C4D8 D373  308A E189 648A 55F5 9A9F";}];
+    keys =
+      [{ fingerprint = "8CE3 2906 516F C4D8 D373  308A E189 648A 55F5 9A9F"; }];
   };
   mib = {
     name = "mib";
@@ -13000,7 +13249,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@mib:kanp.ai";
     github = "mibmo";
     githubId = 87388017;
-    keys = [{fingerprint = "AB0D C647 B2F7 86EB 045C 7EFE CF6E 67DE D6DC 1E3F";}];
+    keys =
+      [{ fingerprint = "AB0D C647 B2F7 86EB 045C 7EFE CF6E 67DE D6DC 1E3F"; }];
   };
   mic92 = {
     email = "joerg@thalheim.io";
@@ -13008,12 +13258,10 @@ file located in the root of the Nixpkgs repo.
     github = "Mic92";
     githubId = 96200;
     name = "Jörg Thalheim";
-    keys = [
-      {
-        # compare with https://keybase.io/Mic92
-        fingerprint = "3DEE 1C55 6E1C 3DC5 54F5  875A 003F 2096 411B 5F92";
-      }
-    ];
+    keys = [{
+      # compare with https://keybase.io/Mic92
+      fingerprint = "3DEE 1C55 6E1C 3DC5 54F5  875A 003F 2096 411B 5F92";
+    }];
   };
   michaeladler = {
     email = "therisen06@gmail.com";
@@ -13062,7 +13310,8 @@ file located in the root of the Nixpkgs repo.
     name = "Michael Pacheco";
     github = "MichaelPachec0";
     githubId = 48970112;
-    keys = [{fingerprint = "8D12 991F 5558 C501 70B2  779C 7811 46B0 B5F9 5F64";}];
+    keys =
+      [{ fingerprint = "8D12 991F 5558 C501 70B2  779C 7811 46B0 B5F9 5F64"; }];
   };
   michaelpj = {
     email = "me@michaelpj.com";
@@ -13112,7 +13361,8 @@ file located in the root of the Nixpkgs repo.
     github = "midchildan";
     githubId = 7343721;
     name = "midchildan";
-    keys = [{fingerprint = "FEF0 AE2D 5449 3482 5F06  40AA 186A 1EDA C5C6 3F83";}];
+    keys =
+      [{ fingerprint = "FEF0 AE2D 5449 3482 5F06  40AA 186A 1EDA C5C6 3F83"; }];
   };
   mig4ng = {
     email = "mig4ng@gmail.com";
@@ -13173,7 +13423,8 @@ file located in the root of the Nixpkgs repo.
     github = "mikroskeem";
     githubId = 3490861;
     name = "Mark Vainomaa";
-    keys = [{fingerprint = "DB43 2895 CF68 F0CE D4B7  EF60 DA01 5B05 B5A1 1B22";}];
+    keys =
+      [{ fingerprint = "DB43 2895 CF68 F0CE D4B7  EF60 DA01 5B05 B5A1 1B22"; }];
   };
   milahu = {
     email = "milahu@gmail.com";
@@ -13246,7 +13497,8 @@ file located in the root of the Nixpkgs repo.
     github = "minijackson";
     githubId = 1200507;
     name = "Rémi Nicole";
-    keys = [{fingerprint = "3196 83D3 9A1B 4DE1 3DC2  51FD FEA8 88C9 F5D6 4F62";}];
+    keys =
+      [{ fingerprint = "3196 83D3 9A1B 4DE1 3DC2  51FD FEA8 88C9 F5D6 4F62"; }];
   };
   minion3665 = {
     name = "Skyler Grey";
@@ -13254,7 +13506,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@minion3665:matrix.org";
     github = "Minion3665";
     githubId = 34243578;
-    keys = [{fingerprint = "D520 AC8D 7C96 9212 5B2B  BD3A 1AFD 1025 6B3C 714D";}];
+    keys =
+      [{ fingerprint = "D520 AC8D 7C96 9212 5B2B  BD3A 1AFD 1025 6B3C 714D"; }];
   };
   minizilla = {
     email = "m.billyzaelani@gmail.com";
@@ -13292,7 +13545,8 @@ file located in the root of the Nixpkgs repo.
     github = "mirrorwitch";
     githubId = 146672255;
     name = "mirrorwitch";
-    keys = [{fingerprint = "C3E7 F8C4 9CBC 9320 D360  B117 8516 D0FA 7D8F 58FC";}];
+    keys =
+      [{ fingerprint = "C3E7 F8C4 9CBC 9320 D360  B117 8516 D0FA 7D8F 58FC"; }];
   };
   Misaka13514 = {
     name = "Misaka13514";
@@ -13300,7 +13554,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@misaka13514:matrix.org";
     github = "Misaka13514";
     githubId = 54669781;
-    keys = [{fingerprint = "293B 93D8 A471 059F 85D7  16A6 5BA9 2099 D9BE 2DAA";}];
+    keys =
+      [{ fingerprint = "293B 93D8 A471 059F 85D7  16A6 5BA9 2099 D9BE 2DAA"; }];
   };
   mislavzanic = {
     email = "mislavzanic3@gmail.com";
@@ -13314,7 +13569,8 @@ file located in the root of the Nixpkgs repo.
     githubId = 5727578;
     matrix = "@misterio:matrix.org";
     name = "Gabriel Fontes";
-    keys = [{fingerprint = "7088 C742 1873 E0DB 97FF  17C2 245C AB70 B4C2 25E9";}];
+    keys =
+      [{ fingerprint = "7088 C742 1873 E0DB 97FF  17C2 245C AB70 B4C2 25E9"; }];
   };
   mistydemeo = {
     email = "misty@axo.dev";
@@ -13382,7 +13638,8 @@ file located in the root of the Nixpkgs repo.
     github = "mkf";
     githubId = 7753506;
     name = "Michał Krzysztof Feiler";
-    keys = [{fingerprint = "1E36 9940 CC7E 01C4 CFE8  F20A E35C 2D7C 2C6A C724";}];
+    keys =
+      [{ fingerprint = "1E36 9940 CC7E 01C4 CFE8  F20A E35C 2D7C 2C6A C724"; }];
   };
   mkg = {
     email = "mkg@vt.edu";
@@ -13396,7 +13653,8 @@ file located in the root of the Nixpkgs repo.
     github = "mkg20001";
     githubId = 7735145;
     name = "Maciej Krüger";
-    keys = [{fingerprint = "E90C BA34 55B3 6236 740C  038F 0D94 8CE1 9CF4 9C5F";}];
+    keys =
+      [{ fingerprint = "E90C BA34 55B3 6236 740C  038F 0D94 8CE1 9CF4 9C5F"; }];
   };
   mksafavi = {
     name = "MK Safavi";
@@ -13409,7 +13667,8 @@ file located in the root of the Nixpkgs repo.
     github = "mktip";
     githubId = 45905717;
     name = "Mohammad Issa";
-    keys = [{fingerprint = "64BE BF11 96C3 DD7A 443E  8314 1DC0 82FA DE5B A863";}];
+    keys =
+      [{ fingerprint = "64BE BF11 96C3 DD7A 443E  8314 1DC0 82FA DE5B A863"; }];
   };
   mlaradji = {
     name = "Mohamed Laradji";
@@ -13510,7 +13769,8 @@ file located in the root of the Nixpkgs repo.
     email = "me@momee.mt";
     github = "momeemt";
     githubId = 43488453;
-    keys = [{fingerprint = "D94F EA9F 5B08 F6A1 7B8F  EB8B ACB5 4F0C BC6A A7C6";}];
+    keys =
+      [{ fingerprint = "D94F EA9F 5B08 F6A1 7B8F  EB8B ACB5 4F0C BC6A A7C6"; }];
   };
   monaaraj = {
     name = "Mon Aaraj";
@@ -13543,7 +13803,8 @@ file located in the root of the Nixpkgs repo.
     email = "chris@cdom.io";
     github = "montchr";
     githubId = 1757914;
-    keys = [{fingerprint = "6460 4147 C434 F65E C306  A21F 135E EDD0 F719 34F3";}];
+    keys =
+      [{ fingerprint = "6460 4147 C434 F65E C306  A21F 135E EDD0 F719 34F3"; }];
   };
   moody = {
     email = "moody@posixcafe.org";
@@ -13568,7 +13829,8 @@ file located in the root of the Nixpkgs repo.
     github = "Moredread";
     githubId = 100848;
     name = "André-Patrick Bubel";
-    keys = [{fingerprint = "4412 38AD CAD3 228D 876C  5455 118C E7C4 24B4 5728";}];
+    keys =
+      [{ fingerprint = "4412 38AD CAD3 228D 876C  5455 118C E7C4 24B4 5728"; }];
   };
   moretea = {
     email = "maarten@moretea.nl";
@@ -13598,7 +13860,8 @@ file located in the root of the Nixpkgs repo.
     email = "motiejus@jakstys.lt";
     github = "motiejus";
     githubId = 107720;
-    keys = [{fingerprint = "5F6B 7A8A 92A2 60A4 3704  9BEB 6F13 3A0C 1C28 48D7";}];
+    keys =
+      [{ fingerprint = "5F6B 7A8A 92A2 60A4 3704  9BEB 6F13 3A0C 1C28 48D7"; }];
     matrix = "@motiejus:jakstys.lt";
     name = "Motiejus Jakštys";
   };
@@ -13685,7 +13948,8 @@ file located in the root of the Nixpkgs repo.
     name = "Egor Martynov";
     github = "mrtnvgr";
     githubId = 48406064;
-    keys = [{fingerprint = "6FAD DB43 D5A5 FE52 6835  0943 5B33 79E9 81EF 48B1";}];
+    keys =
+      [{ fingerprint = "6FAD DB43 D5A5 FE52 6835  0943 5B33 79E9 81EF 48B1"; }];
   };
   mrVanDalo = {
     email = "contact@ingolf-wagner.de";
@@ -13699,7 +13963,8 @@ file located in the root of the Nixpkgs repo.
     name = "Moritz Sanft";
     github = "msanft";
     githubId = 58110325;
-    keys = [{fingerprint = "3CAC 1D21 3D97 88FF 149A  E116 BB8B 30F5 A024 C31C";}];
+    keys =
+      [{ fingerprint = "3CAC 1D21 3D97 88FF 149A  E116 BB8B 30F5 A024 C31C"; }];
   };
   mschristiansen = {
     email = "mikkel@rheosystems.com";
@@ -13839,7 +14104,8 @@ file located in the root of the Nixpkgs repo.
     github = "Munksgaard";
     githubId = 230613;
     matrix = "@philip:matrix.munksgaard.me";
-    keys = [{fingerprint = "5658 4D09 71AF E45F CC29 6BD7 4CE6 2A90 EFC0 B9B2";}];
+    keys =
+      [{ fingerprint = "5658 4D09 71AF E45F CC29 6BD7 4CE6 2A90 EFC0 B9B2"; }];
   };
   mupdt = {
     email = "nix@pdtpartners.com";
@@ -13859,7 +14125,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@maxime:visonneau.fr";
     github = "mvisonneau";
     githubId = 1761583;
-    keys = [{fingerprint = "EC63 0CEA E8BC 5EE5 5C58  F2E3 150D 6F0A E919 8D24";}];
+    keys =
+      [{ fingerprint = "EC63 0CEA E8BC 5EE5 5C58  F2E3 150D 6F0A E919 8D24"; }];
   };
   mvnetbiz = {
     email = "mvnetbiz@gmail.com";
@@ -13932,17 +14199,16 @@ file located in the root of the Nixpkgs repo.
     github = "n3oney";
     githubId = 30625554;
     matrix = "@neoney:matrix.org";
-    keys = [{fingerprint = "9E6A 25F2 C1F2 9D76 ED00  1932 1261 173A 01E1 0298";}];
+    keys =
+      [{ fingerprint = "9E6A 25F2 C1F2 9D76 ED00  1932 1261 173A 01E1 0298"; }];
   };
   n8henrie = {
     name = "Nathan Henrie";
     github = "n8henrie";
     githubId = 1234956;
-    "keys" = [
-      {
-        "fingerprint" = "F21A 6194 C9DB 9899 CD09 E24E 434B 2C14 B8C3 3422";
-      }
-    ];
+    "keys" = [{
+      "fingerprint" = "F21A 6194 C9DB 9899 CD09 E24E 434B 2C14 B8C3 3422";
+    }];
   };
   nadir-ishiguro = {
     github = "nadir-ishiguro";
@@ -13966,7 +14232,8 @@ file located in the root of the Nixpkgs repo.
     github = "nagy";
     githubId = 692274;
     name = "Daniel Nagy";
-    keys = [{fingerprint = "F6AE 2C60 9196 A1BC ECD8  7108 1B8E 8DCB 576F B671";}];
+    keys =
+      [{ fingerprint = "F6AE 2C60 9196 A1BC ECD8  7108 1B8E 8DCB 576F B671"; }];
   };
   nalbyuites = {
     email = "ashijit007@gmail.com";
@@ -14012,7 +14279,8 @@ file located in the root of the Nixpkgs repo.
     github = "nasirhm";
     githubId = 35005234;
     name = "Nasir Hussain";
-    keys = [{fingerprint = "7A10 AB8E 0BEC 566B 090C  9BE3 D812 6E55 9CE7 C35D";}];
+    keys =
+      [{ fingerprint = "7A10 AB8E 0BEC 566B 090C  9BE3 D812 6E55 9CE7 C35D"; }];
   };
   nat-418 = {
     github = "nat-418";
@@ -14047,7 +14315,8 @@ file located in the root of the Nixpkgs repo.
     github = "natsukium";
     githubId = 25083790;
     name = "Tomoya Otabi";
-    keys = [{fingerprint = "3D14 6004 004C F882 D519  6CD4 9EA4 5A31 DB99 4C53";}];
+    keys =
+      [{ fingerprint = "3D14 6004 004C F882 D519  6CD4 9EA4 5A31 DB99 4C53"; }];
   };
   natto1784 = {
     email = "natto@weirdnatto.in";
@@ -14061,7 +14330,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@naxdy:naxdy.org";
     github = "Naxdy";
     githubId = 4532582;
-    keys = [{fingerprint = "BDEA AB07 909D B96F 4106 85F1 CC15 0758 46BC E91B";}];
+    keys =
+      [{ fingerprint = "BDEA AB07 909D B96F 4106 85F1 CC15 0758 46BC E91B"; }];
   };
   nayala = {
     name = "Nia";
@@ -14073,7 +14343,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@nazarewk:matrix.org";
     github = "nazarewk";
     githubId = 3494992;
-    keys = [{fingerprint = "4BFF 0614 03A2 47F0 AA0B 4BC4 916D 8B67 2418 92AE";}];
+    keys =
+      [{ fingerprint = "4BFF 0614 03A2 47F0 AA0B 4BC4 916D 8B67 2418 92AE"; }];
   };
   nbr = {
     github = "nbr";
@@ -14099,7 +14370,8 @@ file located in the root of the Nixpkgs repo.
     github = "ncfavier";
     githubId = 4323933;
     name = "Naïm Favier";
-    keys = [{fingerprint = "F3EB 4BBB 4E71 99BC 299C  D4E9 95AF CE82 1190 8325";}];
+    keys =
+      [{ fingerprint = "F3EB 4BBB 4E71 99BC 299C  D4E9 95AF CE82 1190 8325"; }];
   };
   nckx = {
     email = "github@tobias.gr";
@@ -14210,7 +14482,8 @@ file located in the root of the Nixpkgs repo.
     email = "me@netali.de";
     github = "NetaliDev";
     githubId = 15304894;
-    keys = [{fingerprint = "F729 2594 6F58 0B05 8FB3  F271 9C55 E636 426B 40A9";}];
+    keys =
+      [{ fingerprint = "F729 2594 6F58 0B05 8FB3  F271 9C55 E636 426B 40A9"; }];
   };
   netcrns = {
     email = "jason.wing@gmx.de";
@@ -14224,7 +14497,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@netfox:catgirl.cloud";
     github = "0xnetfox";
     githubId = 97521402;
-    keys = [{fingerprint = "E8E9 43D7 EB83 DB77 E41C  D87F 9C77 CB70 F2E6 3EF7";}];
+    keys =
+      [{ fingerprint = "E8E9 43D7 EB83 DB77 E41C  D87F 9C77 CB70 F2E6 3EF7"; }];
   };
   netixx = {
     email = "dev.espinetfrancois@gmail.com";
@@ -14250,7 +14524,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@networkexception:nwex.de";
     github = "networkException";
     githubId = 42888162;
-    keys = [{fingerprint = "A0B9 48C5 A263 55C2 035F  8567 FBB7 2A94 52D9 1A72";}];
+    keys =
+      [{ fingerprint = "A0B9 48C5 A263 55C2 035F  8567 FBB7 2A94 52D9 1A72"; }];
   };
   neverbehave = {
     email = "i@never.pet";
@@ -14312,7 +14587,8 @@ file located in the root of the Nixpkgs repo.
     github = "nicbk";
     githubId = 77309427;
     name = "Nicolás Kennedy";
-    keys = [{fingerprint = "7BC1 77D9 C222 B1DC FB2F  0484 C061 089E FEBF 7A35";}];
+    keys =
+      [{ fingerprint = "7BC1 77D9 C222 B1DC FB2F  0484 C061 089E FEBF 7A35"; }];
   };
   nicegamer7 = {
     name = "Kermina Awad";
@@ -14354,14 +14630,16 @@ file located in the root of the Nixpkgs repo.
     github = "nicolas-goudry";
     githubId = 8753998;
     name = "Nicolas Goudry";
-    keys = [{fingerprint = "21B6 A59A 4E89 0B1B 83E3 0CDB 01C8 8C03 5450 9AA9";}];
+    keys =
+      [{ fingerprint = "21B6 A59A 4E89 0B1B 83E3 0CDB 01C8 8C03 5450 9AA9"; }];
   };
   nicoo = {
     email = "nicoo@debian.org";
     github = "nbraud";
     githubId = 1155801;
     name = "nicoo";
-    keys = [{fingerprint = "E44E 9EA5 4B8E 256A FB73 49D3 EC9D 3708 72BC 7A8C";}];
+    keys =
+      [{ fingerprint = "E44E 9EA5 4B8E 256A FB73 49D3 EC9D 3708 72BC 7A8C"; }];
   };
   nidabdella = {
     name = "Mohamed Nidabdella";
@@ -14374,7 +14652,8 @@ file located in the root of the Nixpkgs repo.
     github = "meithecatte";
     githubId = 23580910;
     name = "Jakub Kądziołka";
-    keys = [{fingerprint = "E576 BFB2 CF6E B13D F571  33B9 E315 A758 4613 1564";}];
+    keys =
+      [{ fingerprint = "E576 BFB2 CF6E B13D F571  33B9 E315 A758 4613 1564"; }];
   };
   nielsegberts = {
     email = "nix@nielsegberts.nl";
@@ -14437,7 +14716,8 @@ file located in the root of the Nixpkgs repo.
     github = "nim65s";
     githubId = 131929;
     name = "Guilhem Saurel";
-    keys = [{fingerprint = "9B1A 7906 5D2F 2B80 6C8A  5A1C 7D2A CDAF 4653 CF28";}];
+    keys =
+      [{ fingerprint = "9B1A 7906 5D2F 2B80 6C8A  5A1C 7D2A CDAF 4653 CF28"; }];
   };
   ninjafb = {
     email = "oscar@oronberg.com";
@@ -14478,7 +14758,8 @@ file located in the root of the Nixpkgs repo.
     github = "nixbitcoin";
     githubId = 45737139;
     name = "nixbitcoindev";
-    keys = [{fingerprint = "577A 3452 7F3E 2A85 E80F  E164 DD11 F9AD 5308 B3BA";}];
+    keys =
+      [{ fingerprint = "577A 3452 7F3E 2A85 E80F  E164 DD11 F9AD 5308 B3BA"; }];
   };
   nixinator = {
     email = "33lockdown33@protonmail.com";
@@ -14509,7 +14790,8 @@ file located in the root of the Nixpkgs repo.
     email = "n@nk.je";
     github = "NKJe";
     githubId = 1102306;
-    keys = [{fingerprint = "B956 C6A4 22AF 86A0 8F77  A8CA DE3B ADFE CD31 A89D";}];
+    keys =
+      [{ fingerprint = "B956 C6A4 22AF 86A0 8F77  A8CA DE3B ADFE CD31 A89D"; }];
   };
   nkpvk = {
     email = "niko.pavlinek@gmail.com";
@@ -14620,7 +14902,8 @@ file located in the root of the Nixpkgs repo.
     email = "bandali@gnu.org";
     github = "bandali0";
     githubId = 1254858;
-    keys = [{fingerprint = "BE62 7373 8E61 6D6D 1B3A  08E8 A21A 0202 4881 6103";}];
+    keys =
+      [{ fingerprint = "BE62 7373 8E61 6D6D 1B3A  08E8 A21A 0202 4881 6103"; }];
   };
   not-my-segfault = {
     email = "michal@tar.black";
@@ -14800,7 +15083,8 @@ file located in the root of the Nixpkgs repo.
     github = "nydragon";
     email = "nix@ccnlc.eu";
     githubId = 56591727;
-    keys = [{fingerprint = "25FF 8464 F062 7EC0 0129 6A43 14AA 30A8 65EA 1209";}];
+    keys =
+      [{ fingerprint = "25FF 8464 F062 7EC0 0129 6A43 14AA 30A8 65EA 1209"; }];
   };
   nzbr = {
     email = "nixos@nzbr.de";
@@ -14808,7 +15092,8 @@ file located in the root of the Nixpkgs repo.
     githubId = 7851175;
     name = "nzbr";
     matrix = "@nzbr:nzbr.de";
-    keys = [{fingerprint = "BF3A 3EE6 3144 2C5F C9FB  39A7 6C78 B50B 97A4 2F8A";}];
+    keys =
+      [{ fingerprint = "BF3A 3EE6 3144 2C5F C9FB  39A7 6C78 B50B 97A4 2F8A"; }];
   };
   nzhang-zh = {
     email = "n.zhang.hp.au@gmail.com";
@@ -14846,7 +15131,8 @@ file located in the root of the Nixpkgs repo.
     github = "obfusk";
     githubId = 1260687;
     name = "FC Stegerman";
-    keys = [{fingerprint = "D5E4 A51D F8D2 55B9 FAC6  A9BB 2F96 07F0 9B36 0F2D";}];
+    keys =
+      [{ fingerprint = "D5E4 A51D F8D2 55B9 FAC6  A9BB 2F96 07F0 9B36 0F2D"; }];
   };
   obreitwi = {
     email = "oliver@breitwieser.eu";
@@ -14865,7 +15151,8 @@ file located in the root of the Nixpkgs repo.
     github = "ocfox";
     githubId = 47410251;
     name = "ocfox";
-    keys = [{fingerprint = "939E F8A5 CED8 7F50 5BB5  B2D0 24BC 2738 5F70 234F";}];
+    keys =
+      [{ fingerprint = "939E F8A5 CED8 7F50 5BB5  B2D0 24BC 2738 5F70 234F"; }];
   };
   octodi = {
     name = "octodi";
@@ -14879,7 +15166,8 @@ file located in the root of the Nixpkgs repo.
     github = "oddlama";
     githubId = 31919558;
     name = "oddlama";
-    keys = [{fingerprint = "680A A614 E988 DE3E 84E0  DEFA 503F 6C06 8410 4B0A";}];
+    keys =
+      [{ fingerprint = "680A A614 E988 DE3E 84E0  DEFA 503F 6C06 8410 4B0A"; }];
   };
   odi = {
     email = "oliver.dunkl@gmail.com";
@@ -14985,7 +15273,8 @@ file located in the root of the Nixpkgs repo.
     email = "dev@onemoresuza.mailer.me";
     github = "onemoresuza";
     githubId = 106456302;
-    keys = [{fingerprint = "484F D3B8 BAD7 BF5D 8B68  2AEA A2ED 1159 935E 4D7E";}];
+    keys =
+      [{ fingerprint = "484F D3B8 BAD7 BF5D 8B68  2AEA A2ED 1159 935E 4D7E"; }];
   };
   onixie = {
     email = "onixie@gmail.com";
@@ -15034,7 +15323,8 @@ file located in the root of the Nixpkgs repo.
     email = "oliverwilkes2006@icloud.com";
     github = "ooliver1";
     githubId = 34910574;
-    keys = [{fingerprint = "D055 8A23 3947 B7A0 F966  B07F 0B41 0348 9833 7273";}];
+    keys =
+      [{ fingerprint = "D055 8A23 3947 B7A0 F966  B07F 0B41 0348 9833 7273"; }];
   };
   opeik = {
     email = "sandro@stikic.com";
@@ -15065,7 +15355,8 @@ file located in the root of the Nixpkgs repo.
     github = "orhun";
     githubId = 24392180;
     name = "Orhun Parmaksız";
-    keys = [{fingerprint = "165E 0FF7 C48C 226E 1EC3 63A7 F834 2482 4B3E 4B90";}];
+    keys =
+      [{ fingerprint = "165E 0FF7 C48C 226E 1EC3 63A7 F834 2482 4B3E 4B90"; }];
   };
   orichter = {
     email = "richter-oliver@gmx.net";
@@ -15120,7 +15411,8 @@ file located in the root of the Nixpkgs repo.
     github = "ostrolucky";
     githubId = 496233;
     name = "Gabriel Ostrolucký";
-    keys = [{fingerprint = "6611 22A7 B778 6E4A E99A  9D6E C79A D015 19EF B134";}];
+    keys =
+      [{ fingerprint = "6611 22A7 B778 6E4A E99A  9D6E C79A D015 19EF B134"; }];
   };
   otavio = {
     email = "otavio.salvador@ossystems.com.br";
@@ -15151,28 +15443,32 @@ file located in the root of the Nixpkgs repo.
     github = "oxalica";
     githubId = 14816024;
     name = "oxalica";
-    keys = [{fingerprint = "F90F FD6D 585C 2BA1 F13D  E8A9 7571 654C F88E 31C2";}];
+    keys =
+      [{ fingerprint = "F90F FD6D 585C 2BA1 F13D  E8A9 7571 654C F88E 31C2"; }];
   };
   oxapentane = {
     email = "blame@oxapentane.com";
     github = "oxapentane";
     githubId = 1297357;
     name = "Grigory Shipunov";
-    keys = [{fingerprint = "DD09 98E6 CDF2 9453 7FC6  04F9 91FA 5E5B F9AA 901C";}];
+    keys =
+      [{ fingerprint = "DD09 98E6 CDF2 9453 7FC6  04F9 91FA 5E5B F9AA 901C"; }];
   };
   oxij = {
     email = "oxij@oxij.org";
     github = "oxij";
     githubId = 391919;
     name = "Jan Malakhovski";
-    keys = [{fingerprint = "514B B966 B46E 3565 0508  86E8 0E6C A66E 5C55 7AA8";}];
+    keys =
+      [{ fingerprint = "514B B966 B46E 3565 0508  86E8 0E6C A66E 5C55 7AA8"; }];
   };
   oxzi = {
     email = "post@0x21.biz";
     github = "oxzi";
     githubId = 8402811;
     name = "Alvar Penning";
-    keys = [{fingerprint = "EB14 4E67 E57D 27E2 B5A4  CD8C F32A 4563 7FA2 5E31";}];
+    keys =
+      [{ fingerprint = "EB14 4E67 E57D 27E2 B5A4  CD8C F32A 4563 7FA2 5E31"; }];
   };
   oyren = {
     email = "m.scheuren@oyra.eu";
@@ -15355,7 +15651,8 @@ file located in the root of the Nixpkgs repo.
     github = "PatrickDaG";
     githubId = 58092422;
     name = "Patrick";
-    keys = [{fingerprint = "5E4C 3D74 80C2 35FE 2F0B  D23F 7DD6 A72E C899 617D";}];
+    keys =
+      [{ fingerprint = "5E4C 3D74 80C2 35FE 2F0B  D23F 7DD6 A72E C899 617D"; }];
   };
   patricksjackson = {
     email = "patrick@jackson.dev";
@@ -15368,7 +15665,8 @@ file located in the root of the Nixpkgs repo.
     github = "Patryk27";
     githubId = 3395477;
     name = "Patryk Wychowaniec";
-    keys = [{fingerprint = "196A BFEC 6A1D D1EC 7594  F8D1 F625 47D0 75E0 9767";}];
+    keys =
+      [{ fingerprint = "196A BFEC 6A1D D1EC 7594  F8D1 F625 47D0 75E0 9767"; }];
   };
   patryk4815 = {
     email = "patryk.sondej@gmail.com";
@@ -15429,7 +15727,8 @@ file located in the root of the Nixpkgs repo.
     github = "pbek";
     githubId = 1798101;
     name = "Patrizio Bekerle";
-    keys = [{fingerprint = "E005 48D5 D6AC 812C AAD2  AFFA 9C42 B05E 5913 60DC";}];
+    keys =
+      [{ fingerprint = "E005 48D5 D6AC 812C AAD2  AFFA 9C42 B05E 5913 60DC"; }];
   };
   pbeucher = {
     email = "pierre@crafteo.io";
@@ -15581,7 +15880,8 @@ file located in the root of the Nixpkgs repo.
     github = "peterwilli";
     githubId = 1212814;
     name = "Peter Willemsen";
-    keys = [{fingerprint = "A37F D403 88E2 D026 B9F6  9617 5C9D D4BF B96A 28F0";}];
+    keys =
+      [{ fingerprint = "A37F D403 88E2 D026 B9F6  9617 5C9D D4BF B96A 28F0"; }];
   };
   peti = {
     email = "simons@cryp.to";
@@ -15614,7 +15914,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@phaer:matrix.org";
     github = "phaer";
     githubId = 101753;
-    keys = [{fingerprint = "5D69 CF04 B7BC 2BC1 A567  9267 00BC F29B 3208 0700";}];
+    keys =
+      [{ fingerprint = "5D69 CF04 B7BC 2BC1 A567  9267 00BC F29B 3208 0700"; }];
   };
   phdcybersec = {
     name = "Léo Lavaur";
@@ -15622,7 +15923,8 @@ file located in the root of the Nixpkgs repo.
 
     github = "phdcybersec";
     githubId = 82591009;
-    keys = [{fingerprint = "7756 E88F 3C6A 47A5 C5F0  CDFB AB54 6777 F93E 20BF";}];
+    keys =
+      [{ fingerprint = "7756 E88F 3C6A 47A5 C5F0  CDFB AB54 6777 F93E 20BF"; }];
   };
   phdyellow = {
     name = "Phil Dyer";
@@ -15636,7 +15938,8 @@ file located in the root of the Nixpkgs repo.
 
     github = "phfroidmont";
     githubId = 8150907;
-    keys = [{fingerprint = "3AC6 F170 F011 33CE 393B  CD94 BE94 8AFD 7E78 73BE";}];
+    keys =
+      [{ fingerprint = "3AC6 F170 F011 33CE 393B  CD94 BE94 8AFD 7E78 73BE"; }];
   };
   phijor = {
     name = "Philipp Joram";
@@ -15655,7 +15958,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@phil8o:matrix.org";
     github = "philclifford";
     githubId = 8797027;
-    keys = [{fingerprint = "FC15 E59F 0CFA 9329 101B  71D9 92F7 A790 E9BA F1F7";}];
+    keys =
+      [{ fingerprint = "FC15 E59F 0CFA 9329 101B  71D9 92F7 A790 E9BA F1F7"; }];
     name = "Phil Clifford";
   };
   phile314 = {
@@ -15791,7 +16095,8 @@ file located in the root of the Nixpkgs repo.
     github = "pingiun";
     githubId = 1576660;
     name = "Jelle Besseling";
-    keys = [{fingerprint = "A3A3 65AE 16ED A7A0 C29C  88F1 9712 452E 8BE3 372E";}];
+    keys =
+      [{ fingerprint = "A3A3 65AE 16ED A7A0 C29C  88F1 9712 452E 8BE3 372E"; }];
   };
   pinkcreeper100 = {
     email = "benmoreosm@gmail.com";
@@ -15804,7 +16109,8 @@ file located in the root of the Nixpkgs repo.
     github = "pinpox";
     githubId = 1719781;
     name = "Pablo Ovelleiro Corral";
-    keys = [{fingerprint = "D03B 218C AE77 1F77 D7F9  20D9 823A 6154 4264 08D3";}];
+    keys =
+      [{ fingerprint = "D03B 218C AE77 1F77 D7F9  20D9 823A 6154 4264 08D3"; }];
   };
   piotrkwiecinski = {
     email = "piokwiecinski+nixpkgs@gmail.com";
@@ -15890,7 +16196,8 @@ file located in the root of the Nixpkgs repo.
     email = "labadens.pierre+nixpkgs@gmail.com";
     github = "plabadens";
     githubId = 4303706;
-    keys = [{fingerprint = "B00F E582 FD3F 0732 EA48  3937 F558 14E4 D687 4375";}];
+    keys =
+      [{ fingerprint = "B00F E582 FD3F 0732 EA48  3937 F558 14E4 D687 4375"; }];
   };
   pladypus = {
     name = "Peter Loftus";
@@ -15952,7 +16259,8 @@ file located in the root of the Nixpkgs repo.
     github = "pmenke-de";
     githubId = 898922;
     name = "Philipp Menke";
-    keys = [{fingerprint = "ED54 5EFD 64B6 B5AA EC61 8C16 EB7F 2D4C CBE2 3B69";}];
+    keys =
+      [{ fingerprint = "ED54 5EFD 64B6 B5AA EC61 8C16 EB7F 2D4C CBE2 3B69"; }];
   };
   pmeunier = {
     email = "pierre-etienne.meunier@inria.fr";
@@ -15972,7 +16280,8 @@ file located in the root of the Nixpkgs repo.
     name = "Philip White";
     github = "philipmw";
     githubId = 1379645;
-    keys = [{fingerprint = "9AB0 6C94 C3D1 F9D0 B9D9  A832 BC54 6FB3 B16C 8B0B";}];
+    keys =
+      [{ fingerprint = "9AB0 6C94 C3D1 F9D0 B9D9  A832 BC54 6FB3 B16C 8B0B"; }];
   };
   pmy = {
     email = "pmy@xqzp.net";
@@ -16009,7 +16318,8 @@ file located in the root of the Nixpkgs repo.
     github = "pnotequalnp";
     githubId = 46154511;
     name = "Kevin Mullins";
-    keys = [{fingerprint = "2CD2 B030 BD22 32EF DF5A  008A 3618 20A4 5DB4 1E9A";}];
+    keys =
+      [{ fingerprint = "2CD2 B030 BD22 32EF DF5A  008A 3618 20A4 5DB4 1E9A"; }];
   };
   podocarp = {
     email = "xdjiaxd@gmail.com";
@@ -16093,7 +16403,8 @@ file located in the root of the Nixpkgs repo.
     github = "poscat0x04";
     githubId = 53291983;
     name = "Poscat Tarski";
-    keys = [{fingerprint = "48AD DE10 F27B AFB4 7BB0  CCAF 2D25 95A0 0D08 ACE0";}];
+    keys =
+      [{ fingerprint = "48AD DE10 F27B AFB4 7BB0  CCAF 2D25 95A0 0D08 ACE0"; }];
   };
   posch = {
     email = "tp@fonz.de";
@@ -16135,7 +16446,8 @@ file located in the root of the Nixpkgs repo.
     github = "pradyuman";
     githubId = 9904569;
     name = "Pradyuman Vig";
-    keys = [{fingerprint = "240B 57DE 4271 2480 7CE3  EAC8 4F74 D536 1C4C A31E";}];
+    keys =
+      [{ fingerprint = "240B 57DE 4271 2480 7CE3  EAC8 4F74 D536 1C4C A31E"; }];
   };
   preisschild = {
     email = "florian@florianstroeger.com";
@@ -16149,7 +16461,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@presto8:matrix.org";
     github = "presto8";
     githubId = 246631;
-    keys = [{fingerprint = "3E46 7EF1 54AA A1D0 C7DF  A694 E45C B17F 1940 CA52";}];
+    keys =
+      [{ fingerprint = "3E46 7EF1 54AA A1D0 C7DF  A694 E45C B17F 1940 CA52"; }];
   };
   priegger = {
     email = "philipp@riegger.name";
@@ -16186,7 +16499,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@princemachiavelli:matrix.org";
     github = "Princemachiavelli";
     githubId = 2730968;
-    keys = [{fingerprint = "DD54 130B ABEC B65C 1F6B  2A38 8312 4F97 A318 EA18";}];
+    keys =
+      [{ fingerprint = "DD54 130B ABEC B65C 1F6B  2A38 8312 4F97 A318 EA18"; }];
   };
   p-rintz = {
     email = "nix@rintz.net";
@@ -16266,7 +16580,8 @@ file located in the root of the Nixpkgs repo.
     github = "prrlvr";
     githubId = 33699501;
     name = "Pierre-Olivier Rey";
-    keys = [{fingerprint = "40A0 78FD 297B 0AC1 E6D8  A119 4D38 49D9 9555 1307";}];
+    keys =
+      [{ fingerprint = "40A0 78FD 297B 0AC1 E6D8  A119 4D38 49D9 9555 1307"; }];
   };
   prtzl = {
     email = "matej.blagsic@protonmail.com";
@@ -16279,7 +16594,8 @@ file located in the root of the Nixpkgs repo.
     github = "prusnak";
     githubId = 42201;
     name = "Pavol Rusnak";
-    keys = [{fingerprint = "86E6 792F C27B FD47 8860  C110 91F3 B339 B9A0 2A3D";}];
+    keys =
+      [{ fingerprint = "86E6 792F C27B FD47 8860  C110 91F3 B339 B9A0 2A3D"; }];
   };
   psanford = {
     email = "psanford@sanford.io";
@@ -16293,7 +16609,8 @@ file located in the root of the Nixpkgs repo.
     githubId = 37886;
     name = "Philipp Schmitt";
     matrix = "@pschmitt:one.ems.host";
-    keys = [{fingerprint = "9FBF 2ABF FB37 F7F3 F502  44E5 DC43 9C47 EACB 17F9";}];
+    keys =
+      [{ fingerprint = "9FBF 2ABF FB37 F7F3 F502  44E5 DC43 9C47 EACB 17F9"; }];
   };
   pshirshov = {
     email = "pshirshov@eml.cc";
@@ -16410,7 +16727,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@pyrox:pyrox.dev";
     github = "pyrox0";
     githubId = 35778371;
-    keys = [{fingerprint = "4CA9 72FB ADC8 1416 0F10  3138 FE1D 8A7D 620C 611F";}];
+    keys =
+      [{ fingerprint = "4CA9 72FB ADC8 1416 0F10  3138 FE1D 8A7D 620C 611F"; }];
   };
   pyxels = {
     email = "pyxels.dev@gmail.com";
@@ -16430,7 +16748,8 @@ file located in the root of the Nixpkgs repo.
     github = "qbit";
     githubId = 68368;
     matrix = "@qbit:tapenet.org";
-    keys = [{fingerprint = "3586 3350 BFEA C101 DB1A 4AF0 1F81 112D 62A9 ADCE";}];
+    keys =
+      [{ fingerprint = "3586 3350 BFEA C101 DB1A 4AF0 1F81 112D 62A9 ADCE"; }];
   };
   qdlmcfresh = {
     name = "Philipp Urlbauer";
@@ -16498,7 +16817,8 @@ file located in the root of the Nixpkgs repo.
     github = "quentinmit";
     githubId = 115761;
     name = "Quentin Smith";
-    keys = [{fingerprint = "1C71 A066 5400 AACD 142E  B1A0 04EE 05A8 FCEF B697";}];
+    keys =
+      [{ fingerprint = "1C71 A066 5400 AACD 142E  B1A0 04EE 05A8 FCEF B697"; }];
   };
   quentini = {
     email = "quentini@airmail.cc";
@@ -16536,7 +16856,8 @@ file located in the root of the Nixpkgs repo.
     githubId = 2768870;
     name = "Alyssa Ross";
     matrix = "@qyliss:fairydust.space";
-    keys = [{fingerprint = "7573 56D7 79BB B888 773E  415E 736C CDF9 EF51 BD97";}];
+    keys =
+      [{ fingerprint = "7573 56D7 79BB B888 773E  415E 736C CDF9 EF51 BD97"; }];
   };
   qyriad = {
     email = "qyriad@qyriad.me";
@@ -16574,7 +16895,8 @@ file located in the root of the Nixpkgs repo.
     email = "pr9@tuta.io";
     github = "rafa-dot-el";
     githubId = 104688305;
-    keys = [{fingerprint = "5F0B 3EAC F1F9 8155 0946 CDF5 469E 3255 A40D 2AD6";}];
+    keys =
+      [{ fingerprint = "5F0B 3EAC F1F9 8155 0946 CDF5 469E 3255 A40D 2AD6"; }];
   };
   rafaelgg = {
     email = "rafael.garcia.gallego@gmail.com";
@@ -16624,7 +16946,8 @@ file located in the root of the Nixpkgs repo.
     github = "rake5k";
     githubId = 13007345;
     name = "Christian Harke";
-    keys = [{fingerprint = "4EBB 30F1 E89A 541A A7F2 52BE 830A 9728 6309 66F4";}];
+    keys =
+      [{ fingerprint = "4EBB 30F1 E89A 541A A7F2 52BE 830A 9728 6309 66F4"; }];
   };
   rakesh4g = {
     email = "rakeshgupta4u@gmail.com";
@@ -16650,7 +16973,8 @@ file located in the root of the Nixpkgs repo.
     email = "nix@caseylink.com";
     github = "Ramblurr";
     githubId = 14830;
-    keys = [{fingerprint = "978C 4D08 058B A26E B97C  B518 2078 2DBC ACFA ACDA";}];
+    keys =
+      [{ fingerprint = "978C 4D08 058B A26E B97C  B518 2078 2DBC ACFA ACDA"; }];
   };
   ramkromberg = {
     email = "ramkromberg@mail.com";
@@ -16726,7 +17050,8 @@ file located in the root of the Nixpkgs repo.
     githubId = 98173832;
     name = "Balthazar Patiachvili";
     matrix = "@ratcornu:skweel.skaven.org";
-    keys = [{fingerprint = "1B91 F087 3D06 1319 D3D0  7F91 FA47 BDA2 6048 9ADA";}];
+    keys =
+      [{ fingerprint = "1B91 F087 3D06 1319 D3D0  7F91 FA47 BDA2 6048 9ADA"; }];
   };
   ratsclub = {
     email = "victor@freire.dev.br";
@@ -16786,7 +17111,8 @@ file located in the root of the Nixpkgs repo.
     name = "Rocky Breslow";
     github = "rbreslow";
     githubId = 1774125;
-    keys = [{fingerprint = "B5B7 BCA0 EE6F F31E 263A  69E3 A0D3 2ACC A38B 88ED";}];
+    keys =
+      [{ fingerprint = "B5B7 BCA0 EE6F F31E 263A  69E3 A0D3 2ACC A38B 88ED"; }];
   };
   rbrewer = {
     email = "rwb123@gmail.com";
@@ -16805,7 +17131,7 @@ file located in the root of the Nixpkgs repo.
     github = "rconybea";
     githubId = 8570969;
     name = "Roland Conybeare";
-    keys = [{fingerprint = "bw5Cr/4ul1C2UvxopphbZbFI1i5PCSnOmPID7mJ/Ogo";}];
+    keys = [{ fingerprint = "bw5Cr/4ul1C2UvxopphbZbFI1i5PCSnOmPID7mJ/Ogo"; }];
   };
   rdnetto = {
     email = "rdnetto@gmail.com";
@@ -16827,7 +17153,7 @@ file located in the root of the Nixpkgs repo.
     githubId = 7413633;
     keys = [
       # compare with https://keybase.io/reckenrode
-      {fingerprint = "01D7 5486 3A6D 64EA AC77 0D26 FBF1 9A98 2CCE 0048";}
+      { fingerprint = "01D7 5486 3A6D 64EA AC77 0D26 FBF1 9A98 2CCE 0048"; }
     ];
   };
   redbaron = {
@@ -16949,7 +17275,8 @@ file located in the root of the Nixpkgs repo.
     name = "Tassilo Tanneberger";
     github = "tanneberger";
     githubId = 32239737;
-    keys = [{fingerprint = "91EB E870 1639 1323 642A  6803 B966 009D 57E6 9CC6";}];
+    keys =
+      [{ fingerprint = "91EB E870 1639 1323 642A  6803 B966 009D 57E6 9CC6"; }];
   };
   rewine = {
     email = "lhongxu@outlook.com";
@@ -16974,7 +17301,7 @@ file located in the root of the Nixpkgs repo.
     email = "nixpkgs@rgbcu.be";
     github = "RGBCube";
     githubId = 78925721;
-    keys = [{fingerprint = "jPaU3Vpm/GN0tUuDg72n2+bd9dDMWe4bnKM325eP7eI";}];
+    keys = [{ fingerprint = "jPaU3Vpm/GN0tUuDg72n2+bd9dDMWe4bnKM325eP7eI"; }];
   };
   rgnns = {
     email = "jglievano@gmail.com";
@@ -17127,8 +17454,8 @@ file located in the root of the Nixpkgs repo.
     github = "rissson";
     githubId = 18313093;
     keys = [
-      {fingerprint = "8A0E 6A7C 08AB B9DE 67DE  2A13 F6FD 87B1 5C26 3EC9";}
-      {fingerprint = "C0A7 A9BB 115B C857 4D75  EA99 BBB7 A680 1DF1 E03F";}
+      { fingerprint = "8A0E 6A7C 08AB B9DE 67DE  2A13 F6FD 87B1 5C26 3EC9"; }
+      { fingerprint = "C0A7 A9BB 115B C857 4D75  EA99 BBB7 A680 1DF1 E03F"; }
     ];
   };
   rixed = {
@@ -17192,7 +17519,8 @@ file located in the root of the Nixpkgs repo.
     github = "rnhmjoj";
     githubId = 2817565;
     name = "Michele Guerini Rocco";
-    keys = [{fingerprint = "92B2 904F D293 C94D C4C9  3E6B BFBA F4C9 75F7 6450";}];
+    keys =
+      [{ fingerprint = "92B2 904F D293 C94D C4C9  3E6B BFBA F4C9 75F7 6450"; }];
   };
   roastiek = {
     email = "r.dee.b.b@gmail.com";
@@ -17332,7 +17660,8 @@ file located in the root of the Nixpkgs repo.
     github = "Rookeur";
     githubId = 57438432;
     name = "Adrien Langou";
-    keys = [{fingerprint = "3B8F FC41 0094 2CB4 5A2A  7DF2 5A44 DA8F 9071 91B0";}];
+    keys =
+      [{ fingerprint = "3B8F FC41 0094 2CB4 5A2A  7DF2 5A44 DA8F 9071 91B0"; }];
   };
   roosemberth = {
     email = "roosembert.palacios+nixpkgs@posteo.ch";
@@ -17340,13 +17669,15 @@ file located in the root of the Nixpkgs repo.
     github = "roosemberth";
     githubId = 3621083;
     name = "Roosembert (Roosemberth) Palacios";
-    keys = [{fingerprint = "78D9 1871 D059 663B 6117  7532 CAAA ECE5 C224 2BB7";}];
+    keys =
+      [{ fingerprint = "78D9 1871 D059 663B 6117  7532 CAAA ECE5 C224 2BB7"; }];
   };
   rople380 = {
     name = "rople380";
     github = "rople380";
     githubId = 55679162;
-    keys = [{fingerprint = "1401 1B63 393D 16C1 AA9C  C521 8526 B757 4A53 6236";}];
+    keys =
+      [{ fingerprint = "1401 1B63 393D 16C1 AA9C  C521 8526 B757 4A53 6236"; }];
   };
   rosehobgoblin = {
     name = "J. L. Bowden";
@@ -17371,7 +17702,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@rosscomputerguy:matrix.org";
     github = "RossComputerGuy";
     githubId = 19699320;
-    keys = [{fingerprint = "FD5D F7A8 85BB 378A 0157  5356 B09C 4220 3566 9AF8";}];
+    keys =
+      [{ fingerprint = "FD5D F7A8 85BB 378A 0157  5356 B09C 4220 3566 9AF8"; }];
   };
   rostan-t = {
     name = "Rostan Tabet";
@@ -17437,7 +17769,8 @@ file located in the root of the Nixpkgs repo.
     github = "rrbutani";
     githubId = 7833358;
     matrix = "@rbutani:matrix.org";
-    keys = [{fingerprint = "7DCA 5615 8AB2 621F 2F32  9FF4 1C7C E491 479F A273";}];
+    keys =
+      [{ fingerprint = "7DCA 5615 8AB2 621F 2F32  9FF4 1C7C E491 479F A273"; }];
     name = "Rahul Butani";
   };
   rski = {
@@ -17533,7 +17866,8 @@ file located in the root of the Nixpkgs repo.
     email = "hi@grass.show";
     github = "running-grass";
     githubId = 17241154;
-    keys = [{fingerprint = "5156 0FAB FF32 83EC BC8C  EA13 9344 3660 9397 0138";}];
+    keys =
+      [{ fingerprint = "5156 0FAB FF32 83EC BC8C  EA13 9344 3660 9397 0138"; }];
   };
   rushmorem = {
     email = "rushmore@webenchanter.com";
@@ -17618,7 +17952,8 @@ file located in the root of the Nixpkgs repo.
     github = "ryane";
     githubId = 7346;
     name = "Ryan Eschinger";
-    keys = [{fingerprint = "E4F4 1EAB BF0F C785 06D8  62EF EF68 CF41 D42A 593D";}];
+    keys =
+      [{ fingerprint = "E4F4 1EAB BF0F C785 06D8  62EF EF68 CF41 D42A 593D"; }];
   };
   ryangibb = {
     email = "ryan@freumh.org";
@@ -17661,7 +17996,8 @@ file located in the root of the Nixpkgs repo.
     github = "rycee";
     githubId = 798147;
     name = "Robert Helgesson";
-    keys = [{fingerprint = "36CA CF52 D098 CC0E 78FB  0CB1 3573 356C 25C4 24D4";}];
+    keys =
+      [{ fingerprint = "36CA CF52 D098 CC0E 78FB  0CB1 3573 356C 25C4 24D4"; }];
   };
   ryneeverett = {
     email = "ryneeverett@gmail.com";
@@ -17680,13 +18016,15 @@ file located in the root of the Nixpkgs repo.
     github = "rastertail";
     githubId = 8082305;
     name = "Maxwell Beck";
-    keys = [{fingerprint = "D260 79E3 C2BC 2E43 905B  D057 BB3E FA30 3760 A0DB";}];
+    keys =
+      [{ fingerprint = "D260 79E3 C2BC 2E43 905B  D057 BB3E FA30 3760 A0DB"; }];
   };
   ryze = {
     name = "Ryze";
     github = "ryze312";
     githubId = 50497128;
-    keys = [{fingerprint = "73D5 BFF5 0AD7 F3C1 AF1A  AC24 9B29 6C5C EAEA AAC1";}];
+    keys =
+      [{ fingerprint = "73D5 BFF5 0AD7 F3C1 AF1A  AC24 9B29 6C5C EAEA AAC1"; }];
   };
   rzetterberg = {
     email = "richard.zetterberg@gmail.com";
@@ -17707,7 +18045,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@mark.sagikazar:matrix.org";
     github = "sagikazarmark";
     githubId = 1226384;
-    keys = [{fingerprint = "E628 C811 6FB8 1657 F706  4EA4 F251 ADDC 9D04 1C7E";}];
+    keys =
+      [{ fingerprint = "E628 C811 6FB8 1657 F706  4EA4 F251 ADDC 9D04 1C7E"; }];
   };
   sailord = {
     name = "Sailord";
@@ -17768,7 +18107,8 @@ file located in the root of the Nixpkgs repo.
     github = "samlich";
     githubId = 1349989;
     name = "samlich";
-    keys = [{fingerprint = "AE8C 0836 FDF6 3FFC 9580  C588 B156 8953 B193 9F1C";}];
+    keys =
+      [{ fingerprint = "AE8C 0836 FDF6 3FFC 9580  C588 B156 8953 B193 9F1C"; }];
   };
   samlukeyes123 = {
     email = "samlukeyes123@gmail.com";
@@ -17793,14 +18133,16 @@ file located in the root of the Nixpkgs repo.
     email = "samuele.facenda@gmail.com";
     github = "SamueleFacenda";
     githubId = 92163673;
-    keys = [{fingerprint = "3BA5 A3DB 3239 E2AC 1F3B  68A0 0DB8 3F58 B259 6271";}];
+    keys =
+      [{ fingerprint = "3BA5 A3DB 3239 E2AC 1F3B  68A0 0DB8 3F58 B259 6271"; }];
   };
   samuel-martineau = {
     name = "Samuel Martineau";
     email = "samuel@smartineau.me";
     github = "Samuel-Martineau";
     githubId = 44237969;
-    keys = [{fingerprint = "79A1 CC17 67C7 32B6 A8A2  BF4F 71E0 8761 642D ACD2";}];
+    keys =
+      [{ fingerprint = "79A1 CC17 67C7 32B6 A8A2  BF4F 71E0 8761 642D ACD2"; }];
   };
   samuelrivas = {
     email = "samuelrivas@gmail.com";
@@ -17825,7 +18167,8 @@ file located in the root of the Nixpkgs repo.
     email = "samyak201@gmail.com";
     github = "Samyak2";
     githubId = 34161949;
-    keys = [{fingerprint = "155C F413 0129 C058 9A5F  5524 3658 73F2 F0C6 153B";}];
+    keys =
+      [{ fingerprint = "155C F413 0129 C058 9A5F  5524 3658 73F2 F0C6 153B"; }];
   };
   sander = {
     email = "s.vanderburg@tudelft.nl";
@@ -17862,7 +18205,8 @@ file located in the root of the Nixpkgs repo.
     github = "sascha8a";
     githubId = 6937965;
     name = "Alexander Lampalzer";
-    keys = [{fingerprint = "0350 3136 E22C C561 30E3 A4AE 2087 9CCA CD5C D670";}];
+    keys =
+      [{ fingerprint = "0350 3136 E22C C561 30E3 A4AE 2087 9CCA CD5C D670"; }];
   };
   saschagrunert = {
     email = "mail@saschagrunert.de";
@@ -17980,7 +18324,8 @@ file located in the root of the Nixpkgs repo.
     name = "Jamie Quigley";
     github = "Sciencentistguy";
     githubId = 4983935;
-    keys = [{fingerprint = "30BB FF3F AB0B BB3E 0435  F83C 8E8F F66E 2AE8 D970";}];
+    keys =
+      [{ fingerprint = "30BB FF3F AB0B BB3E 0435  F83C 8E8F F66E 2AE8 D970"; }];
   };
   scm2342 = {
     name = "Sven Mattsen";
@@ -18025,7 +18370,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@Scrumplex:duckhub.io";
     github = "Scrumplex";
     githubId = 11587657;
-    keys = [{fingerprint = "E173 237A C782 296D 98F5  ADAC E13D FD4B 4712 7951";}];
+    keys =
+      [{ fingerprint = "E173 237A C782 296D 98F5  ADAC E13D FD4B 4712 7951"; }];
   };
   sdht0 = {
     email = "nixpkgs@sdht.in";
@@ -18075,14 +18421,16 @@ file located in the root of the Nixpkgs repo.
     github = "seberm";
     githubId = 212597;
     name = "Otto Sabart";
-    keys = [{fingerprint = "0AF6 4C3B 1F12 14B3 8C8C  5786 1FA2 DBE6 7438 7CC3";}];
+    keys =
+      [{ fingerprint = "0AF6 4C3B 1F12 14B3 8C8C  5786 1FA2 DBE6 7438 7CC3"; }];
   };
   sebrut = {
     email = "kontakt@sebastian-rutofski.de";
     github = "sebrut";
     githubId = 3962409;
     name = "Sebastian Rutofski";
-    keys = [{fingerprint = "F1D4 8061 2830 3AF6 42DC  3867 C37F 3374 2A95 C547";}];
+    keys =
+      [{ fingerprint = "F1D4 8061 2830 3AF6 42DC  3867 C37F 3374 2A95 C547"; }];
   };
   sebtm = {
     email = "mail@sebastian-sellmeier.de";
@@ -18096,7 +18444,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@sef:exotic.sh";
     github = "sefidel";
     githubId = 71049646;
-    keys = [{fingerprint = "8BDF DFB5 6842 2393 82A0  441B 9238 BC70 9E05 516A";}];
+    keys =
+      [{ fingerprint = "8BDF DFB5 6842 2393 82A0  441B 9238 BC70 9E05 516A"; }];
   };
   sei40kr = {
     name = "Seong Yong-ju";
@@ -18158,7 +18507,8 @@ file located in the root of the Nixpkgs repo.
     email = "sephi@fhtagn.top";
     github = "sephii";
     githubId = 754333;
-    keys = [{fingerprint = "2A9D 8E76 5EE2 237D 7B6B  A2A5 4228 AB9E C061 2ADA";}];
+    keys =
+      [{ fingerprint = "2A9D 8E76 5EE2 237D 7B6B  A2A5 4228 AB9E C061 2ADA"; }];
   };
   sepi = {
     email = "raffael@mancini.lu";
@@ -18178,7 +18528,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@septem9er:fairydust.space";
     github = "septem9er";
     githubId = 33379902;
-    keys = [{fingerprint = "C408 07F9 8677 3D98 EFF3 0980 355A 9AFB FD8E AD33";}];
+    keys =
+      [{ fingerprint = "C408 07F9 8677 3D98 EFF3 0980 355A 9AFB FD8E AD33"; }];
   };
   seqizz = {
     email = "seqizz@gmail.com";
@@ -18214,7 +18565,8 @@ file located in the root of the Nixpkgs repo.
     github = "servalcatty";
     githubId = 51969817;
     name = "Serval";
-    keys = [{fingerprint = "A317 37B3 693C 921B 480C  C629 4A2A AAA3 82F8 294C";}];
+    keys =
+      [{ fingerprint = "A317 37B3 693C 921B 480C  C629 4A2A AAA3 82F8 294C"; }];
   };
   sestrella = {
     email = "sestrella.me@gmail.com";
@@ -18227,7 +18579,8 @@ file located in the root of the Nixpkgs repo.
     email = "sable@seyleri.us";
     github = "seylerius";
     githubId = 1145981;
-    keys = [{fingerprint = "7246 B6E1 ABB9 9A48 4395  FD11 DC26 B921 A9E9 DBDE";}];
+    keys =
+      [{ fingerprint = "7246 B6E1 ABB9 9A48 4395  FD11 DC26 B921 A9E9 DBDE"; }];
   };
   sfrijters = {
     email = "sfrijters@gmail.com";
@@ -18326,7 +18679,8 @@ file located in the root of the Nixpkgs repo.
     github = "shayne";
     githubId = 79330;
     name = "Shayne Sweeney";
-    keys = [{fingerprint = "AFCB 29A0 F12E F367 9575  DABE 69DA 13E8 6BF4 03B0";}];
+    keys =
+      [{ fingerprint = "AFCB 29A0 F12E F367 9575  DABE 69DA 13E8 6BF4 03B0"; }];
   };
   shazow = {
     email = "andrey.petrov@shazow.net";
@@ -18375,7 +18729,8 @@ file located in the root of the Nixpkgs repo.
     name = "Shiryel";
     github = "shiryel";
     githubId = 35617139;
-    keys = [{fingerprint = "AB63 4CD9 3322 BD42 6231  F764 C404 1EA6 B326 33DE";}];
+    keys =
+      [{ fingerprint = "AB63 4CD9 3322 BD42 6231  F764 C404 1EA6 B326 33DE"; }];
   };
   shivaraj-bh = {
     email = "sbh69840@gmail.com";
@@ -18430,7 +18785,8 @@ file located in the root of the Nixpkgs repo.
     email = "shreerammodi10@gmail.com";
     github = "shrimpram";
     githubId = 67710369;
-    keys = [{fingerprint = "EA88 EA07 26E9 6CBF 6365  3966 163B 16EE 76ED 24CE";}];
+    keys =
+      [{ fingerprint = "EA88 EA07 26E9 6CBF 6365  3966 163B 16EE 76ED 24CE"; }];
   };
   shyim = {
     email = "s.sayakci@gmail.com";
@@ -18498,7 +18854,8 @@ file located in the root of the Nixpkgs repo.
     github = "sikmir";
     githubId = 688044;
     name = "Nikolay Korotkiy";
-    keys = [{fingerprint = "ADF4 C13D 0E36 1240 BD01  9B51 D1DE 6D7F 6936 63A5";}];
+    keys =
+      [{ fingerprint = "ADF4 C13D 0E36 1240 BD01  9B51 D1DE 6D7F 6936 63A5"; }];
   };
   silky = {
     name = "Noon van der Silk";
@@ -18512,7 +18869,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@sils:vhack.eu";
     github = "s1ls";
     githubId = 91412114;
-    keys = [{fingerprint = "C1DA A551 B422 7A6F 3FD9  6B3A 467B 7D12 9EA7 3AC9";}];
+    keys =
+      [{ fingerprint = "C1DA A551 B422 7A6F 3FD9  6B3A 467B 7D12 9EA7 3AC9"; }];
   };
   Silver-Golden = {
     name = "Brendan Golden";
@@ -18590,7 +18948,8 @@ file located in the root of the Nixpkgs repo.
     github = "siriobalmelli";
     githubId = 23038812;
     name = "Sirio Balmelli";
-    keys = [{fingerprint = "B234 EFD4 2B42 FE81 EE4D  7627 F72C 4A88 7F9A 24CA";}];
+    keys =
+      [{ fingerprint = "B234 EFD4 2B42 FE81 EE4D  7627 F72C 4A88 7F9A 24CA"; }];
   };
   sironheart = {
     email = "git@beisenherz.dev";
@@ -18697,21 +19056,24 @@ file located in the root of the Nixpkgs repo.
     github = "slotThe";
     matrix = "@slot-:matrix.org";
     githubId = 50166980;
-    keys = [{fingerprint = "4896 FB6C 9528 46C3 414C 2475 C927 DE8C 7DFD 57B8";}];
+    keys =
+      [{ fingerprint = "4896 FB6C 9528 46C3 414C 2475 C927 DE8C 7DFD 57B8"; }];
   };
   slwst = {
     email = "email@slw.st";
     github = "slwst";
     githubId = 11047377;
     name = "slwst";
-    keys = [{fingerprint = "6CEB 4A2F E6DC C345 1B2B  4733 AD52 C5FB 3EFE CC7A";}];
+    keys =
+      [{ fingerprint = "6CEB 4A2F E6DC C345 1B2B  4733 AD52 C5FB 3EFE CC7A"; }];
   };
   smakarov = {
     email = "setser200018@gmail.com";
     github = "SeTSeR";
     githubId = 12733495;
     name = "Sergey Makarov";
-    keys = [{fingerprint = "6F8A 18AE 4101 103F 3C54  24B9 6AA2 3A11 93B7 064B";}];
+    keys =
+      [{ fingerprint = "6F8A 18AE 4101 103F 3C54  24B9 6AA2 3A11 93B7 064B"; }];
   };
   smancill = {
     email = "smancill@smancill.dev";
@@ -18724,7 +19086,8 @@ file located in the root of the Nixpkgs repo.
     github = "smaret";
     githubId = 95471;
     name = "Sébastien Maret";
-    keys = [{fingerprint = "4242 834C D401 86EF 8281  4093 86E3 0E5A 0F5F C59C";}];
+    keys =
+      [{ fingerprint = "4242 834C D401 86EF 8281  4093 86E3 0E5A 0F5F C59C"; }];
   };
   smasher164 = {
     email = "aindurti@gmail.com";
@@ -18750,7 +19113,8 @@ file located in the root of the Nixpkgs repo.
     email = "mason.bourgeois@gmail.com";
     github = "Smona";
     githubId = 7091399;
-    keys = [{fingerprint = "897E 6BE3 0345 B43D CADD  05B7 290F CF08 1AED B3EC";}];
+    keys =
+      [{ fingerprint = "897E 6BE3 0345 B43D CADD  05B7 290F CF08 1AED B3EC"; }];
   };
   smrehman = {
     name = "Syed Moiz Ur Rehman";
@@ -18799,7 +19163,8 @@ file located in the root of the Nixpkgs repo.
     github = "snf1k";
     githubId = 149651684;
     matrix = "@snowflake:mozilla.org";
-    keys = [{fingerprint = "8223 7B6F 2FF4 8F16 B652  6CA3 934F 9E5F 9701 2C0B";}];
+    keys =
+      [{ fingerprint = "8223 7B6F 2FF4 8F16 B652  6CA3 934F 9E5F 9701 2C0B"; }];
   };
   snpschaaf = {
     email = "philipe.schaaf@secunet.com";
@@ -18842,7 +19207,8 @@ file located in the root of the Nixpkgs repo.
     name = "Soham S Gumaste";
     github = "SohamG";
     githubId = 7116239;
-    keys = [{fingerprint = "E067 520F 5EF2 C175 3F60  50C0 BA46 725F 6A26 7442";}];
+    keys =
+      [{ fingerprint = "E067 520F 5EF2 C175 3F60  50C0 BA46 725F 6A26 7442"; }];
   };
   soispha = {
     name = "Soispha";
@@ -18850,7 +19216,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@soispha:vhack.eu";
     github = "soispha";
     githubId = 132207423;
-    keys = [{fingerprint = "9606 FC74 9FCE 1636 0723  D4AD A5E9 4010 C3A6 42AD";}];
+    keys =
+      [{ fingerprint = "9606 FC74 9FCE 1636 0723  D4AD A5E9 4010 C3A6 42AD"; }];
   };
   solson = {
     email = "scott@solson.me";
@@ -18921,7 +19288,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@soywod:matrix.org";
     github = "soywod";
     githubId = 10437171;
-    keys = [{fingerprint = "75F0 AB7C FE01 D077 AEE6  CAFD 353E 4A18 EE0F AB72";}];
+    keys =
+      [{ fingerprint = "75F0 AB7C FE01 D077 AEE6  CAFD 353E 4A18 EE0F AB72"; }];
   };
   spacefault = {
     github = "spacefault";
@@ -18982,7 +19350,8 @@ file located in the root of the Nixpkgs repo.
     email = "bintangadiputrapratama@gmail.com";
     github = "spitulax";
     githubId = 96517350;
-    keys = [{fingerprint = "652F FAAD 5CB8 AF1D 3F96  9521 929E D6C4 0414 D3F5";}];
+    keys =
+      [{ fingerprint = "652F FAAD 5CB8 AF1D 3F96  9521 929E D6C4 0414 D3F5"; }];
   };
   spk = {
     email = "laurent@spkdev.net";
@@ -19079,7 +19448,8 @@ file located in the root of the Nixpkgs repo.
     email = "starcraft66@gmail.com";
     github = "starcraft66";
     githubId = 1858154;
-    keys = [{fingerprint = "8597 4506 EC69 5392 0443  0805 9D98 CDAC FF04 FD78";}];
+    keys =
+      [{ fingerprint = "8597 4506 EC69 5392 0443  0805 9D98 CDAC FF04 FD78"; }];
   };
   stargate01 = {
     email = "christoph.honal@web.de";
@@ -19141,7 +19511,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@steinybot:matrix.org";
     github = "steinybot";
     githubId = 4659562;
-    keys = [{fingerprint = "2709 1DEC CC42 4635 4299  569C 21DE 1CAE 5976 2A0F";}];
+    keys =
+      [{ fingerprint = "2709 1DEC CC42 4635 4299  569C 21DE 1CAE 5976 2A0F"; }];
   };
   stelcodes = {
     email = "stel@stel.codes";
@@ -19154,7 +19525,8 @@ file located in the root of the Nixpkgs repo.
     email = "ysun@hey.com";
     github = "stepbrobd";
     githubId = 81826728;
-    keys = [{fingerprint = "AC7C 52E6 BA2F E8DE 8F0F  5D78 D973 170F 9B86 DB70";}];
+    keys =
+      [{ fingerprint = "AC7C 52E6 BA2F E8DE 8F0F  5D78 D973 170F 9B86 DB70"; }];
   };
   stephank = {
     email = "nix@stephank.nl";
@@ -19168,7 +19540,8 @@ file located in the root of the Nixpkgs repo.
     email = "stephen.huan@cgdct.moe";
     github = "stephen-huan";
     githubId = 20411956;
-    keys = [{fingerprint = "EA6E 2794 8C7D BF5D 0DF0  85A1 0FBC 2E3B A99D D60E";}];
+    keys =
+      [{ fingerprint = "EA6E 2794 8C7D BF5D 0DF0  85A1 0FBC 2E3B A99D D60E"; }];
   };
   stephenmw = {
     email = "stephen@q5comm.com";
@@ -19198,7 +19571,8 @@ file located in the root of the Nixpkgs repo.
     email = "steven@steshaw.org";
     github = "steshaw";
     githubId = 45735;
-    keys = [{fingerprint = "0AFE 77F7 474D 1596 EE55  7A29 1D9A 17DF D23D CB91";}];
+    keys =
+      [{ fingerprint = "0AFE 77F7 474D 1596 EE55  7A29 1D9A 17DF D23D CB91"; }];
   };
   stesie = {
     email = "stesie@brokenpipe.de";
@@ -19247,7 +19621,7 @@ file located in the root of the Nixpkgs repo.
     github = "StillerHarpo";
     githubId = 25526706;
     name = "Florian Engel";
-    keys = [{fingerprint = "4E2D9B26940E0DABF376B7AF76762421D45837DE";}];
+    keys = [{ fingerprint = "4E2D9B26940E0DABF376B7AF76762421D45837DE"; }];
     matrix = "@qe7ftcyrpg:matrix.org";
   };
   stites = {
@@ -19310,7 +19684,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@stv0ge:matrix.org";
     github = "stv0g";
     githubId = 285829;
-    keys = [{fingerprint = "09BE 3BAE 8D55 D4CD 8579  285A 9675 EAC3 4897 E6E2";}];
+    keys =
+      [{ fingerprint = "09BE 3BAE 8D55 D4CD 8579  285A 9675 EAC3 4897 E6E2"; }];
   };
   SubhrajyotiSen = {
     email = "subhrajyoti12@gmail.com";
@@ -19537,7 +19912,8 @@ file located in the root of the Nixpkgs repo.
     github = "t4ccer";
     githubId = 64430288;
     name = "Tomasz Maciosowski";
-    keys = [{fingerprint = "6866 981C 4992 4D64 D154  E1AC 19E5 A2D8 B1E4 3F19";}];
+    keys =
+      [{ fingerprint = "6866 981C 4992 4D64 D154  E1AC 19E5 A2D8 B1E4 3F19"; }];
   };
   t4sm5n = {
     email = "t4sm5n@gmail.com";
@@ -19550,7 +19926,8 @@ file located in the root of the Nixpkgs repo.
     github = "tadeokondrak";
     githubId = 4098453;
     name = "Tadeo Kondrak";
-    keys = [{fingerprint = "0F2B C0C7 E77C 5B42 AC5B  4C18 FBE6 07FC C495 16D3";}];
+    keys =
+      [{ fingerprint = "0F2B C0C7 E77C 5B42 AC5B  4C18 FBE6 07FC C495 16D3"; }];
   };
   tadfisher = {
     email = "tadfisher@gmail.com";
@@ -19571,11 +19948,13 @@ file located in the root of the Nixpkgs repo.
     name = "Taha Gharib";
   };
   taikx4 = {
-    email = "taikx4@taikx4szlaj2rsdupcwabg35inbny4jk322ngeb7qwbbhd5i55nf5yyd.onion";
+    email =
+      "taikx4@taikx4szlaj2rsdupcwabg35inbny4jk322ngeb7qwbbhd5i55nf5yyd.onion";
     github = "taikx4";
     githubId = 94917129;
     name = "taikx4";
-    keys = [{fingerprint = "6B02 8103 C4E5 F68C D77C  9E54 CCD5 2C7B 37BB 837E";}];
+    keys =
+      [{ fingerprint = "6B02 8103 C4E5 F68C D77C  9E54 CCD5 2C7B 37BB 837E"; }];
   };
   tailhook = {
     email = "paul@colomiets.name";
@@ -19716,7 +20095,8 @@ file located in the root of the Nixpkgs repo.
     email = "contact@tchekda.fr";
     github = "Tchekda";
     githubId = 23559888;
-    keys = [{fingerprint = "44CE A8DD 3B31 49CD 6246  9D8F D0A0 07ED A4EA DA0F";}];
+    keys =
+      [{ fingerprint = "44CE A8DD 3B31 49CD 6246  9D8F D0A0 07ED A4EA DA0F"; }];
     name = "David Tchekachev";
   };
   tcheronneau = {
@@ -19777,7 +20157,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@tejing:matrix.org";
     github = "tejing1";
     githubId = 5663576;
-    keys = [{fingerprint = "6F0F D43B 80E5 583E 60FC  51DC 4936 D067 EB12 AB32";}];
+    keys =
+      [{ fingerprint = "6F0F D43B 80E5 583E 60FC  51DC 4936 D067 EB12 AB32"; }];
   };
   telotortium = {
     email = "rirelan@gmail.com";
@@ -19846,7 +20227,8 @@ file located in the root of the Nixpkgs repo.
     github = "teutat3s";
     githubId = 10206665;
     name = "teutat3s";
-    keys = [{fingerprint = "81A1 1C61 F413 8C84 9139  A4FA 18DA E600 A6BB E705";}];
+    keys =
+      [{ fingerprint = "81A1 1C61 F413 8C84 9139  A4FA 18DA E600 A6BB E705"; }];
   };
   tex = {
     email = "milan.svoboda@centrum.cz";
@@ -19908,14 +20290,16 @@ file located in the root of the Nixpkgs repo.
     matrix = "@thbltp:matrix.org";
     github = "thblt";
     githubId = 2453136;
-    keys = [{fingerprint = "D2A2 F0A1 E7A8 5E6F B711  DEE5 63A4 4817 A52E AB7B";}];
+    keys =
+      [{ fingerprint = "D2A2 F0A1 E7A8 5E6F B711  DEE5 63A4 4817 A52E AB7B"; }];
   };
   theaninova = {
     name = "Thea Schöbl";
     email = "dev@theaninova.de";
     github = "Theaninova";
     githubId = 19289296;
-    keys = [{fingerprint = "6C9E EFC5 1AE0 0131 78DE  B9C8 68FF FB1E C187 88CA";}];
+    keys =
+      [{ fingerprint = "6C9E EFC5 1AE0 0131 78DE  B9C8 68FF FB1E C187 88CA"; }];
   };
   the-argus = {
     email = "i.mcfarlane2002@gmail.com";
@@ -19966,7 +20350,8 @@ file located in the root of the Nixpkgs repo.
     email = "anisimovkosta19@gmail.com";
     github = "TheKostins";
     githubId = 39405421;
-    keys = [{fingerprint = "B216 7B33 E248 097F D82A  991D C94D 589A 4D0D CDD2";}];
+    keys =
+      [{ fingerprint = "B216 7B33 E248 097F D82A  991D C94D 589A 4D0D CDD2"; }];
   };
   thelegy = {
     email = "mail+nixos@0jb.de";
@@ -19991,7 +20376,8 @@ file located in the root of the Nixpkgs repo.
     email = "theo1.bori@epitech.eu";
     github = "theobori";
     githubId = 71843723;
-    keys = [{fingerprint = "EEFB CC3A C529 CFD1 943D  A75C BDD5 7BE9 9D55 5965";}];
+    keys =
+      [{ fingerprint = "EEFB CC3A C529 CFD1 943D  A75C BDD5 7BE9 9D55 5965"; }];
   };
   therealansh = {
     email = "tyagiansh23@gmail.com";
@@ -20004,7 +20390,8 @@ file located in the root of the Nixpkgs repo.
     github = "therealr5";
     githubId = 72568063;
     name = "Rouven Seifert";
-    keys = [{fingerprint = "1169 87A8 DD3F 78FF 8601  BF4D B95E 8FE6 B11C 4D09";}];
+    keys =
+      [{ fingerprint = "1169 87A8 DD3F 78FF 8601  BF4D B95E 8FE6 B11C 4D09"; }];
   };
   therishidesai = {
     email = "desai.rishi1@gmail.com";
@@ -20016,7 +20403,8 @@ file located in the root of the Nixpkgs repo.
     email = "me@thesola.io";
     github = "Thesola10";
     githubId = 7287268;
-    keys = [{fingerprint = "1D05 13A6 1AC4 0D8D C6D6  5F2C 8924 5619 BEBB 95BA";}];
+    keys =
+      [{ fingerprint = "1D05 13A6 1AC4 0D8D C6D6  5F2C 8924 5619 BEBB 95BA"; }];
     name = "Karim Vergnes";
   };
   thetallestjj = {
@@ -20128,7 +20516,8 @@ file located in the root of the Nixpkgs repo.
     github = "Thunderbottom";
     githubId = 11243138;
     name = "Chinmay D. Pai";
-    keys = [{fingerprint = "7F3E EEAA EE66 93CC 8782  042A 7550 7BE2 56F4 0CED";}];
+    keys =
+      [{ fingerprint = "7F3E EEAA EE66 93CC 8782  042A 7550 7BE2 56F4 0CED"; }];
   };
   thyol = {
     name = "thyol";
@@ -20240,14 +20629,16 @@ file located in the root of the Nixpkgs repo.
     name = "Theodore Ni";
     github = "tjni";
     githubId = 3806110;
-    keys = [{fingerprint = "4384 B8E1 299F C028 1641  7B8F EC30 EFBE FA7E 84A4";}];
+    keys =
+      [{ fingerprint = "4384 B8E1 299F C028 1641  7B8F EC30 EFBE FA7E 84A4"; }];
   };
   tkerber = {
     email = "tk@drwx.org";
     github = "tkerber";
     githubId = 5722198;
     name = "Thomas Kerber";
-    keys = [{fingerprint = "556A 403F B0A2 D423 F656  3424 8489 B911 F9ED 617B";}];
+    keys =
+      [{ fingerprint = "556A 403F B0A2 D423 F656  3424 8489 B911 F9ED 617B"; }];
   };
   tljuniper = {
     email = "tljuniper1@gmail.com";
@@ -20303,7 +20694,8 @@ file located in the root of the Nixpkgs repo.
     github = "toastal";
     githubId = 561087;
     name = "toastal";
-    keys = [{fingerprint = "7944 74B7 D236 DAB9 C9EF  E7F9 5CCE 6F14 66D4 7C9E";}];
+    keys =
+      [{ fingerprint = "7944 74B7 D236 DAB9 C9EF  E7F9 5CCE 6F14 66D4 7C9E"; }];
   };
   toasteruwu = {
     email = "Aki@ToasterUwU.com";
@@ -20346,7 +20738,8 @@ file located in the root of the Nixpkgs repo.
     githubId = 62384384;
     matrix = "@tomasajt:matrix.org";
     name = "TomaSajt";
-    keys = [{fingerprint = "8CA9 8016 F44D B717 5B44  6032 F011 163C 0501 22A1";}];
+    keys =
+      [{ fingerprint = "8CA9 8016 F44D B717 5B44  6032 F011 163C 0501 22A1"; }];
   };
   tomaskala = {
     email = "public+nixpkgs@tomaskala.com";
@@ -20389,7 +20782,8 @@ file located in the root of the Nixpkgs repo.
     github = "tomodachi94";
     githubId = 68489118;
     name = "Tomodachi94";
-    keys = [{fingerprint = "B208 D6E5 B8ED F47D 5687  627B 2E27 5F21 C4D5 54A3";}];
+    keys =
+      [{ fingerprint = "B208 D6E5 B8ED F47D 5687  627B 2E27 5F21 C4D5 54A3"; }];
   };
   tomsiewert = {
     email = "tom@siewert.io";
@@ -20609,7 +21003,8 @@ file located in the root of the Nixpkgs repo.
     github = "tuxinaut";
     githubId = 722482;
     name = "Denny Schäfer";
-    keys = [{fingerprint = "C752 0E49 4D92 1740 D263  C467 B057 455D 1E56 7270";}];
+    keys =
+      [{ fingerprint = "C752 0E49 4D92 1740 D263  C467 B057 455D 1E56 7270"; }];
   };
   tv = {
     email = "tv@krebsco.de";
@@ -20658,7 +21053,8 @@ file located in the root of the Nixpkgs repo.
     email = "twhitehead@gmail.com";
     github = "twhitehead";
     githubId = 787843;
-    keys = [{fingerprint = "E631 8869 586F 99B4 F6E6  D785 5942 58F0 389D 2802";}];
+    keys =
+      [{ fingerprint = "E631 8869 586F 99B4 F6E6  D785 5942 58F0 389D 2802"; }];
   };
   twitchy0 = {
     email = "code@nitinpassa.com";
@@ -20671,7 +21067,8 @@ file located in the root of the Nixpkgs repo.
     email = "tom@bibbu.net";
     github = "twz123";
     githubId = 1215104;
-    keys = [{fingerprint = "B1FD 4E2A 84B2 2379 F4BF  2EF5 FE33 A228 2371 E831";}];
+    keys =
+      [{ fingerprint = "B1FD 4E2A 84B2 2379 F4BF  2EF5 FE33 A228 2371 E831"; }];
   };
   tylerjl = {
     email = "tyler+nixpkgs@langlois.to";
@@ -20751,28 +21148,32 @@ file located in the root of the Nixpkgs repo.
     matrix = "@unhidden0174:matrix.org";
     github = "unclamped";
     githubId = 104658278;
-    keys = [{fingerprint = "57A2 CC43 3068 CB62 89C1  F1DA 9137 BB2E 77AD DE7E";}];
+    keys =
+      [{ fingerprint = "57A2 CC43 3068 CB62 89C1  F1DA 9137 BB2E 77AD DE7E"; }];
   };
   unclechu = {
     name = "Viacheslav Lotsmanov";
     email = "lotsmanov89@gmail.com";
     github = "unclechu";
     githubId = 799353;
-    keys = [{fingerprint = "EE59 5E29 BB5B F2B3 5ED2  3F1C D276 FF74 6700 7335";}];
+    keys =
+      [{ fingerprint = "EE59 5E29 BB5B F2B3 5ED2  3F1C D276 FF74 6700 7335"; }];
   };
   undefined-moe = {
     name = "undefined";
     email = "i@undefined.moe";
     github = "undefined-moe";
     githubId = 29992205;
-    keys = [{fingerprint = "6684 4E7D D213 C75D 8828  6215 C714 A58B 6C1E 0F52";}];
+    keys =
+      [{ fingerprint = "6684 4E7D D213 C75D 8828  6215 C714 A58B 6C1E 0F52"; }];
   };
   unhammer = {
     email = "unhammer@fsfe.org";
     github = "unhammer";
     githubId = 56868;
     name = "Kevin Brubeck Unhammer";
-    keys = [{fingerprint = "50D4 8796 0B86 3F05 4B6A  12F9 7426 06DE 766A C60C";}];
+    keys =
+      [{ fingerprint = "50D4 8796 0B86 3F05 4B6A  12F9 7426 06DE 766A C60C"; }];
   };
   uniquepointer = {
     email = "uniquepointer@mailbox.org";
@@ -20810,7 +21211,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@urandom0:matrix.org";
     github = "urandom2";
     githubId = 2526260;
-    keys = [{fingerprint = "04A3 A2C6 0042 784A AEA7  D051 0447 A663 F7F3 E236";}];
+    keys =
+      [{ fingerprint = "04A3 A2C6 0042 784A AEA7  D051 0447 A663 F7F3 E236"; }];
     name = "Colin Arnott";
   };
   urbas = {
@@ -20940,7 +21342,8 @@ file located in the root of the Nixpkgs repo.
     github = "VergeDX";
     githubId = 25173827;
     name = "Vanilla";
-    keys = [{fingerprint = "2649 340C C909 F821 D251  6714 3750 028E D04F A42E";}];
+    keys =
+      [{ fingerprint = "2649 340C C909 F821 D251  6714 3750 028E D04F A42E"; }];
   };
   vanschelven = {
     email = "klaas@vanschelven.com";
@@ -20997,7 +21400,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@vcunat:matrix.org";
     github = "vcunat";
     githubId = 1785925;
-    keys = [{fingerprint = "B600 6460 B60A 80E7 8206  2449 E747 DF1F 9575 A3AA";}];
+    keys =
+      [{ fingerprint = "B600 6460 B60A 80E7 8206  2449 E747 DF1F 9575 A3AA"; }];
   };
   vdemeester = {
     email = "vincent@sbr.pm";
@@ -21022,7 +21426,8 @@ file located in the root of the Nixpkgs repo.
     email = "mail@vincent-haupert.de";
     github = "veehaitch";
     githubId = 15069839;
-    keys = [{fingerprint = "4D23 ECDF 880D CADF 5ECA  4458 874B D6F9 16FA A742";}];
+    keys =
+      [{ fingerprint = "4D23 ECDF 880D CADF 5ECA  4458 874B D6F9 16FA A742"; }];
   };
   vel = {
     email = "llathasa@outlook.com";
@@ -21047,7 +21452,8 @@ file located in the root of the Nixpkgs repo.
     email = "me@skye.vg";
     github = "vgskye";
     githubId = 116078858;
-    keys = [{fingerprint = "CDEA 7E04 69E3 0885 A754  4B05 0104 BC05 F41B 77B8";}];
+    keys =
+      [{ fingerprint = "CDEA 7E04 69E3 0885 A754  4B05 0104 BC05 F41B 77B8"; }];
   };
   victormeriqui = {
     name = "Victor Meriqui";
@@ -21060,7 +21466,8 @@ file located in the root of the Nixpkgs repo.
     github = "victormignot";
     githubId = 58660971;
     name = "Victor Mignot";
-    keys = [{fingerprint = "CA5D F91A D672 683A 1F65  BBC9 0317 096D 20E0 067B";}];
+    keys =
+      [{ fingerprint = "CA5D F91A D672 683A 1F65  BBC9 0317 096D 20E0 067B"; }];
   };
   vidbina = {
     email = "vid@bina.me";
@@ -21091,7 +21498,8 @@ file located in the root of the Nixpkgs repo.
     github = "vikanezrimaya";
     githubId = 7953163;
     name = "Vika Shleina";
-    keys = [{fingerprint = "5814 50EB 6E17 E715 7C63  E7F1 9879 8C3C 4D68 8D6D";}];
+    keys =
+      [{ fingerprint = "5814 50EB 6E17 E715 7C63  E7F1 9879 8C3C 4D68 8D6D"; }];
   };
   viktornordling = {
     email = "antique_paler_0i@icloud.com";
@@ -21116,7 +21524,8 @@ file located in the root of the Nixpkgs repo.
     github = "vincentbernat";
     githubId = 631446;
     name = "Vincent Bernat";
-    keys = [{fingerprint = "AEF2 3487 66F3 71C6 89A7  3600 95A4 2FE8 3535 25F9";}];
+    keys =
+      [{ fingerprint = "AEF2 3487 66F3 71C6 89A7  3600 95A4 2FE8 3535 25F9"; }];
   };
   vinetos = {
     name = "vinetos";
@@ -21219,7 +21628,8 @@ file located in the root of the Nixpkgs repo.
     github = "vncsb";
     githubId = 19562240;
     name = "Vinicius Bernardino";
-    keys = [{fingerprint = "F0D3 920C 722A 541F 0CCD  66E3 A7BA BA05 3D78 E7CA";}];
+    keys =
+      [{ fingerprint = "F0D3 920C 722A 541F 0CCD  66E3 A7BA BA05 3D78 E7CA"; }];
   };
   voidless = {
     email = "julius.schmitt@yahoo.de";
@@ -21334,7 +21744,8 @@ file located in the root of the Nixpkgs repo.
     email = "wackbyte@pm.me";
     github = "wackbyte";
     githubId = 29505620;
-    keys = [{fingerprint = "E595 7FE4 FEF6 714B 1AD3  1483 937F 2AE5 CCEF BF59";}];
+    keys =
+      [{ fingerprint = "E595 7FE4 FEF6 714B 1AD3  1483 937F 2AE5 CCEF BF59"; }];
   };
   waelwindows = {
     email = "waelwindows9922@gmail.com";
@@ -21347,7 +21758,8 @@ file located in the root of the Nixpkgs repo.
     email = "williamvphan@yahoo.fr";
     github = "wahtique";
     githubId = 55251330;
-    keys = [{fingerprint = "9262 E3A7 D129 C4DD A7C1  26CE 370D D9BE 9121 F0B3";}];
+    keys =
+      [{ fingerprint = "9262 E3A7 D129 C4DD A7C1  26CE 370D D9BE 9121 F0B3"; }];
   };
   waiting-for-dev = {
     email = "marc@lamarciana.com";
@@ -21360,7 +21772,8 @@ file located in the root of the Nixpkgs repo.
     email = "sheng@a64.work";
     github = "wakira";
     githubId = 2338339;
-    keys = [{fingerprint = "47F7 009E 3AE3 1DA7 988E  12E1 8C9B 0A8F C0C0 D862";}];
+    keys =
+      [{ fingerprint = "47F7 009E 3AE3 1DA7 988E  12E1 8C9B 0A8F C0C0 D862"; }];
   };
   wamirez = {
     email = "wamirez@protonmail.com";
@@ -21411,7 +21824,8 @@ file located in the root of the Nixpkgs repo.
     matrix = "@weathercold:matrix.org";
     github = "Weathercold";
     githubId = 49368953;
-    keys = [{fingerprint = "D20F C904 A145 8B28 53D8  FBA0 0422 0096 01E4 87FC";}];
+    keys =
+      [{ fingerprint = "D20F C904 A145 8B28 53D8  FBA0 0422 0096 01E4 87FC"; }];
   };
   wegank = {
     name = "Weijia Wang";
@@ -21430,7 +21844,8 @@ file located in the root of the Nixpkgs repo.
     github = "welteki";
     githubId = 16267532;
     name = "Han Verstraete";
-    keys = [{fingerprint = "2145 955E 3F5E 0C95 3458  41B5 11F7 BAEA 8567 43FF";}];
+    keys =
+      [{ fingerprint = "2145 955E 3F5E 0C95 3458  41B5 11F7 BAEA 8567 43FF"; }];
   };
   wenngle = {
     name = "Zeke Stephens";
@@ -21461,7 +21876,8 @@ file located in the root of the Nixpkgs repo.
     email = "wgn@wesnel.dev";
     github = "wesnel";
     githubId = 43357387;
-    keys = [{fingerprint = "F844 80B2 0CA9 D6CC C7F5  2479 A776 D2AD 099E 8BC0";}];
+    keys =
+      [{ fingerprint = "F844 80B2 0CA9 D6CC C7F5  2479 A776 D2AD 099E 8BC0"; }];
   };
   wexder = {
     email = "wexder19@gmail.com";
@@ -21480,7 +21896,8 @@ file located in the root of the Nixpkgs repo.
     github = "WhiteBlackGoose";
     githubId = 31178401;
     name = "WhiteBlackGoose";
-    keys = [{fingerprint = "640B EDDE 9734 310A BFA3  B257 52ED AE6A 3995 AFAB";}];
+    keys =
+      [{ fingerprint = "640B EDDE 9734 310A BFA3  B257 52ED AE6A 3995 AFAB"; }];
   };
   whiteley = {
     email = "mattwhiteley@gmail.com";
@@ -21511,19 +21928,18 @@ file located in the root of the Nixpkgs repo.
     email = "go.wigust@gmail.com";
     github = "wigust";
     githubId = 7709598;
-    keys = [
-      {
-        # primary: "C955 CC5D C048 7FB1 7966  40A9 199A F6A3 67E9 4ABB"
-        fingerprint = "7238 7123 8EAC EB63 4548  5857 167F 8EA5 001A FA9C";
-      }
-    ];
+    keys = [{
+      # primary: "C955 CC5D C048 7FB1 7966  40A9 199A F6A3 67E9 4ABB"
+      fingerprint = "7238 7123 8EAC EB63 4548  5857 167F 8EA5 001A FA9C";
+    }];
   };
   wildsebastian = {
     name = "Sebastian Wild";
     email = "sebastian@wild-siena.com";
     github = "wildsebastian";
     githubId = 1215623;
-    keys = [{fingerprint = "DA03 D6C6 3F58 E796 AD26  E99B 366A 2940 479A 06FC";}];
+    keys =
+      [{ fingerprint = "DA03 D6C6 3F58 E796 AD26  E99B 366A 2940 479A 06FC"; }];
   };
   willbush = {
     email = "git@willbush.dev";
@@ -21531,7 +21947,8 @@ file located in the root of the Nixpkgs repo.
     github = "willbush";
     githubId = 2023546;
     name = "Will Bush";
-    keys = [{fingerprint = "4441 422E 61E4 C8F3 EBFE  5E33 3823 864B 54B1 3BDA";}];
+    keys =
+      [{ fingerprint = "4441 422E 61E4 C8F3 EBFE  5E33 3823 864B 54B1 3BDA"; }];
   };
   willcohen = {
     github = "willcohen";
@@ -21543,7 +21960,8 @@ file located in the root of the Nixpkgs repo.
     github = "williamvds";
     githubId = 26379999;
     name = "William Vigolo";
-    keys = [{fingerprint = "9848 B216 BCBE 29BB 1C6A  E0D5 7A4D F5A8 CDBD 49C7";}];
+    keys =
+      [{ fingerprint = "9848 B216 BCBE 29BB 1C6A  E0D5 7A4D F5A8 CDBD 49C7"; }];
   };
   willibutz = {
     email = "willibutz@posteo.de";
@@ -21597,7 +22015,8 @@ file located in the root of the Nixpkgs repo.
     email = "jade@witchof.space";
     github = "witchof0x20";
     githubId = 36118348;
-    keys = [{fingerprint = "69C9 876B 5797 1B2E 11C5  7C39 80A1 F76F C9F9 54AE";}];
+    keys =
+      [{ fingerprint = "69C9 876B 5797 1B2E 11C5  7C39 80A1 F76F C9F9 54AE"; }];
   };
   wizeman = {
     email = "rcorreia@wizy.org";
@@ -21664,7 +22083,8 @@ file located in the root of the Nixpkgs repo.
     email = "walther@technowledgy.de";
     github = "wolfgangwalther";
     githubId = 9132420;
-    keys = [{fingerprint = "F943 A0BC 720C 5BEF 73CD E02D B398 93FA 5F65 CAE1";}];
+    keys =
+      [{ fingerprint = "F943 A0BC 720C 5BEF 73CD E02D B398 93FA 5F65 CAE1"; }];
   };
   womfoo = {
     email = "kranium@gikos.net";
@@ -21707,7 +22127,8 @@ file located in the root of the Nixpkgs repo.
     email = "Winston@Milli.ng";
     github = "wrmilling";
     githubId = 6162814;
-    keys = [{fingerprint = "21E1 6B8D 2EE8 7530 6A6C  9968 D830 77B9 9F8C 6643";}];
+    keys =
+      [{ fingerprint = "21E1 6B8D 2EE8 7530 6A6C  9968 D830 77B9 9F8C 6643"; }];
   };
   wscott = {
     email = "wsc9tt@gmail.com";
@@ -21810,8 +22231,8 @@ file located in the root of the Nixpkgs repo.
     github = "xddxdd";
     githubId = 5778879;
     keys = [
-      {fingerprint = "2306 7C13 B6AE BDD7 C0BB  5673 27F3 1700 E751 EC22";}
-      {fingerprint = "B195 E8FB 873E 6020 DCD1  C0C6 B50E C319 385F CB0D";}
+      { fingerprint = "2306 7C13 B6AE BDD7 C0BB  5673 27F3 1700 E751 EC22"; }
+      { fingerprint = "B195 E8FB 873E 6020 DCD1  C0C6 B50E C319 385F CB0D"; }
     ];
     name = "Yuhui Xu";
   };
@@ -21848,7 +22269,8 @@ file located in the root of the Nixpkgs repo.
   xgwq = {
     name = "XGWQ";
     email = "nixos.xgwq@xnee.net";
-    keys = [{fingerprint = "6489 9EF2 A256 5C04 7426  686C 8337 A748 74EB E129";}];
+    keys =
+      [{ fingerprint = "6489 9EF2 A256 5C04 7426  686C 8337 A748 74EB E129"; }];
     matrix = "@xgwq:nerdberg.de";
     github = "peterablehmann";
     githubId = 36541313;
@@ -21994,8 +22416,8 @@ file located in the root of the Nixpkgs repo.
     github = "yavko";
     githubId = 15178513;
     keys = [
-      {fingerprint = "DC05 7015 ECD7 E68A 6426  EFD8 F07D 19A3 2407 F857";}
-      {fingerprint = "2874 581F F832 C9E9 AEC6  8D84 E57B F27C 8BB0 80B0";}
+      { fingerprint = "DC05 7015 ECD7 E68A 6426  EFD8 F07D 19A3 2407 F857"; }
+      { fingerprint = "2874 581F F832 C9E9 AEC6  8D84 E57B F27C 8BB0 80B0"; }
     ];
   };
   yayayayaka = {
@@ -22016,7 +22438,8 @@ file located in the root of the Nixpkgs repo.
     email = "ydlr@ydlr.io";
     github = "ydlr";
     githubId = 58453832;
-    keys = [{fingerprint = "FD0A C425 9EF5 4084 F99F 9B47 2ACC 9749 7C68 FAD4";}];
+    keys =
+      [{ fingerprint = "FD0A C425 9EF5 4084 F99F 9B47 2ACC 9749 7C68 FAD4"; }];
   };
   YellowOnion = {
     name = "Daniel Hill";
@@ -22084,7 +22507,8 @@ file located in the root of the Nixpkgs repo.
     name = "Yurii Matsiuk";
     github = "ymatsiuk";
     githubId = 24990891;
-    keys = [{fingerprint = "7BB8 84B5 74DA FDB1 E194  ED21 6130 2290 2986 01AA";}];
+    keys =
+      [{ fingerprint = "7BB8 84B5 74DA FDB1 E194  ED21 6130 2290 2986 01AA"; }];
   };
   ymeister = {
     name = "Yuri Meister";
@@ -22176,7 +22600,8 @@ file located in the root of the Nixpkgs repo.
     github = "Yumasi";
     githubId = 24368641;
     name = "Guillaume Pagnoux";
-    keys = [{fingerprint = "85F8 E850 F8F2 F823 F934  535B EC50 6589 9AEA AF4C";}];
+    keys =
+      [{ fingerprint = "85F8 E850 F8F2 F823 F934  535B EC50 6589 9AEA AF4C"; }];
   };
   yunfachi = {
     email = "yunfachi@gmail.com";
@@ -22214,7 +22639,8 @@ file located in the root of the Nixpkgs repo.
     github = "yusdacra";
     githubId = 19897088;
     name = "Yusuf Bera Ertan";
-    keys = [{fingerprint = "9270 66BD 8125 A45B 4AC4 0326 6180 7181 F60E FCB2";}];
+    keys =
+      [{ fingerprint = "9270 66BD 8125 A45B 4AC4 0326 6180 7181 F60E FCB2"; }];
   };
   yuu = {
     email = "yuunix@grrlz.net";
@@ -22222,13 +22648,15 @@ file located in the root of the Nixpkgs repo.
     github = "yuuyins";
     githubId = 86538850;
     name = "Yuu Yin";
-    keys = [{fingerprint = "9F19 3AE8 AA25 647F FC31  46B5 416F 303B 43C2 0AC3";}];
+    keys =
+      [{ fingerprint = "9F19 3AE8 AA25 647F FC31  46B5 416F 303B 43C2 0AC3"; }];
   };
   yvan-sraka = {
     email = "yvan@sraka.xyz";
     github = "yvan-sraka";
     githubId = 705213;
-    keys = [{fingerprint = "FE9A 953C 97E4 54FE 6598  BFDD A4FB 3EAA 6F45 2379";}];
+    keys =
+      [{ fingerprint = "FE9A 953C 97E4 54FE 6598  BFDD A4FB 3EAA 6F45 2379"; }];
     matrix = "@/yvan:matrix.org";
     name = "Yvan Sraka";
   };
@@ -22255,7 +22683,8 @@ file located in the root of the Nixpkgs repo.
     github = "yzx9";
     githubId = 41458459;
     name = "Zexin Yuan";
-    keys = [{fingerprint = "FE16 B281 90EF 6C3F F661  6441 C2DD 1916 FE47 1BE2";}];
+    keys =
+      [{ fingerprint = "FE16 B281 90EF 6C3F F661  6441 C2DD 1916 FE47 1BE2"; }];
   };
   zachcoyle = {
     email = "zach.coyle@gmail.com";
@@ -22316,7 +22745,8 @@ file located in the root of the Nixpkgs repo.
     email = "zane@zanevaniperen.com";
     github = "vs49688";
     githubId = 4423262;
-    keys = [{fingerprint = "61AE D40F 368B 6F26 9DAE  3892 6861 6B2D 8AC4 DCC5";}];
+    keys =
+      [{ fingerprint = "61AE D40F 368B 6F26 9DAE  3892 6861 6B2D 8AC4 DCC5"; }];
   };
   zaninime = {
     email = "francesco@zanini.me";
@@ -22354,7 +22784,8 @@ file located in the root of the Nixpkgs repo.
     email = "zacc@ztdp.ca";
     github = "zedseven";
     githubId = 25164338;
-    keys = [{fingerprint = "065A 0A98 FE61 E1C1 41B0  AFE7 64FA BC62 F457 2875";}];
+    keys =
+      [{ fingerprint = "065A 0A98 FE61 E1C1 41B0  AFE7 64FA BC62 F457 2875"; }];
   };
   zelkourban = {
     name = "zelkourban";
@@ -22373,7 +22804,8 @@ file located in the root of the Nixpkgs repo.
     email = "i@zenithal.me";
     github = "ZenithalHourlyRate";
     githubId = 19512674;
-    keys = [{fingerprint = "1127 F188 280A E312 3619  3329 87E1 7EEF 9B18 B6C9";}];
+    keys =
+      [{ fingerprint = "1127 F188 280A E312 3619  3329 87E1 7EEF 9B18 B6C9"; }];
   };
   zeorin = {
     name = "Xandor Schiefer";
@@ -22381,14 +22813,16 @@ file located in the root of the Nixpkgs repo.
     matrix = "@zeorin:matrix.org";
     github = "zeorin";
     githubId = 1187078;
-    keys = [{fingerprint = "863F 093A CF82 D2C8 6FD7  FB74 5E1C 0971 FE4F 665A";}];
+    keys =
+      [{ fingerprint = "863F 093A CF82 D2C8 6FD7  FB74 5E1C 0971 FE4F 665A"; }];
   };
   zeratax = {
     email = "mail@zera.tax";
     github = "zeratax";
     githubId = 5024958;
     name = "Jona Abdinghoff";
-    keys = [{fingerprint = "44F7 B797 9D3A 27B1 89E0  841E 8333 735E 784D F9D4";}];
+    keys =
+      [{ fingerprint = "44F7 B797 9D3A 27B1 89E0  841E 8333 735E 784D F9D4"; }];
   };
   zeri = {
     name = "zeri";
@@ -22475,7 +22909,8 @@ file located in the root of the Nixpkgs repo.
     githubId = 44469426;
     name = "Zoey de Souza Pessanha";
     email = "zoey.spessanha@outlook.com";
-    keys = [{fingerprint = "EAA1 51DB 472B 0122 109A  CB17 1E1E 889C DBD6 A315";}];
+    keys =
+      [{ fingerprint = "EAA1 51DB 472B 0122 109A  CB17 1E1E 889C DBD6 A315"; }];
   };
   zohl = {
     email = "zohl@fmap.me";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index ae9a8cfe443d..8cbd9a058f1d 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -1,51 +1,51 @@
-/*
-List of maintainer teams.
-  name = {
-    # Required
-    members = [ maintainer1 maintainer2 ];
-    scope = "Maintain foo packages.";
-    shortName = "foo";
-    # Optional
-    enableFeatureFreezePing = true;
-    githubTeams = [ "my-subsystem" ];
-  };
-
-where
-
-- `members` is the list of maintainers belonging to the group,
-- `scope` describes the scope of the group.
-- `shortName` short human-readable name
-- `enableFeatureFreezePing` will ping this team during the Feature Freeze announcements on releases
-  - There is limited mention capacity in a single post, so this should be reserved for critical components
-    or larger ecosystems within nixpkgs.
-- `githubTeams` will ping specified GitHub teams as well
-
-More fields may be added in the future.
-
-When editing this file:
- * keep the list alphabetically sorted
- * test the validity of the format with:
-     nix-build lib/tests/teams.nix
+/* List of maintainer teams.
+     name = {
+       # Required
+       members = [ maintainer1 maintainer2 ];
+       scope = "Maintain foo packages.";
+       shortName = "foo";
+       # Optional
+       enableFeatureFreezePing = true;
+       githubTeams = [ "my-subsystem" ];
+     };
+
+   where
+
+   - `members` is the list of maintainers belonging to the group,
+   - `scope` describes the scope of the group.
+   - `shortName` short human-readable name
+   - `enableFeatureFreezePing` will ping this team during the Feature Freeze announcements on releases
+     - There is limited mention capacity in a single post, so this should be reserved for critical components
+       or larger ecosystems within nixpkgs.
+   - `githubTeams` will ping specified GitHub teams as well
+
+   More fields may be added in the future.
+
+   When editing this file:
+    * keep the list alphabetically sorted
+    * test the validity of the format with:
+        nix-build lib/tests/teams.nix
 */
-{lib}:
+{ lib }:
 with lib.maintainers; {
   acme = {
-    members = [aanderse arianvp emily flokli m1cr0man];
+    members = [ aanderse arianvp emily flokli m1cr0man ];
     scope = "Maintain ACME-related packages and modules.";
     shortName = "ACME";
     enableFeatureFreezePing = true;
   };
 
   bazel = {
-    members = [mboes uri-canva cbley olebedev groodt aherrmann ylecornec];
+    members = [ mboes uri-canva cbley olebedev groodt aherrmann ylecornec ];
     scope = "Bazel build tool & related tools https://bazel.build/";
     shortName = "Bazel";
     enableFeatureFreezePing = true;
   };
 
   beam = {
-    members = [ankhers Br1ght0ne DianaOlympos gleber happysalada minijackson yurrriq];
-    githubTeams = ["beam"];
+    members =
+      [ ankhers Br1ght0ne DianaOlympos gleber happysalada minijackson yurrriq ];
+    githubTeams = [ "beam" ];
     scope = "Maintain BEAM-related packages and modules.";
     shortName = "BEAM";
     enableFeatureFreezePing = true;
@@ -53,58 +53,59 @@ with lib.maintainers; {
 
   bitnomial = {
     # Verify additions to this team with at least one already existing member of the team.
-    members = [cdepillabout wraithm];
+    members = [ cdepillabout wraithm ];
     scope = "Group registration for packages maintained by Bitnomial.";
     shortName = "Bitnomial employees";
   };
 
   blockchains = {
-    members = [mmahut RaghavSood];
+    members = [ mmahut RaghavSood ];
     scope = "Maintain Blockchain packages and modules.";
     shortName = "Blockchains";
   };
 
   budgie = {
-    members = [bobby285271];
+    members = [ bobby285271 ];
     scope = "Maintain Budgie desktop environment";
     shortName = "Budgie";
   };
 
   buildbot = {
-    members = [lopsided98 mic92 zowoq];
+    members = [ lopsided98 mic92 zowoq ];
     scope = "Maintain Buildbot CI framework";
     shortName = "Buildbot";
   };
 
   c = {
-    members = [matthewbauer mic92];
+    members = [ matthewbauer mic92 ];
     scope = "Maintain C libraries and tooling.";
     shortName = "C";
     enableFeatureFreezePing = true;
   };
 
   c3d2 = {
-    members = [astro SuperSandro2000 revol-xut oxapentane];
+    members = [ astro SuperSandro2000 revol-xut oxapentane ];
     scope = "Maintain packages used in the C3D2 hackspace";
     shortName = "c3d2";
   };
 
   cinnamon = {
-    members = [bobby285271 mkg20001];
-    scope = "Maintain Cinnamon desktop environment and applications made by the Linux Mint team.";
+    members = [ bobby285271 mkg20001 ];
+    scope =
+      "Maintain Cinnamon desktop environment and applications made by the Linux Mint team.";
     shortName = "Cinnamon";
     enableFeatureFreezePing = true;
   };
 
   clevercloud = {
-    members = [floriansanderscc];
+    members = [ floriansanderscc ];
     scope = "Maintain Clever Cloud related packages.";
     shortName = "CleverCloud";
-    githubTeams = ["CleverCloud"];
+    githubTeams = [ "CleverCloud" ];
   };
 
   cloudposse = {
-    members = [dudymas];
+    members = [ dudymas ];
     scope = "Maintain atmos and applications made by the Cloud Posse team.";
     shortName = "CloudPosse";
     enableFeatureFreezePing = true;
@@ -125,34 +126,35 @@ with lib.maintainers; {
   };
 
   cuda = {
-    members = [connorbaker samuela SomeoneSerge];
+    members = [ connorbaker samuela SomeoneSerge ];
     scope = "Maintain CUDA-enabled packages";
     shortName = "Cuda";
-    githubTeams = ["cuda-maintainers"];
+    githubTeams = [ "cuda-maintainers" ];
   };
 
   darwin = {
-    members = [toonn];
-    githubTeams = ["darwin-maintainers"];
-    scope = "Maintain Darwin compatibility of packages and Darwin-only packages.";
+    members = [ toonn ];
+    githubTeams = [ "darwin-maintainers" ];
+    scope =
+      "Maintain Darwin compatibility of packages and Darwin-only packages.";
     shortName = "Darwin";
     enableFeatureFreezePing = true;
   };
 
   cosmopolitan = {
-    members = [bbjubjub tomberek];
+    members = [ bbjubjub tomberek ];
     scope = "Maintain the Cosmopolitan LibC and related programs.";
     shortName = "Cosmopolitan";
   };
 
   dotnet = {
-    members = [mdarocha corngood ggg raphaelr jamiemagee anpin];
+    members = [ mdarocha corngood ggg raphaelr jamiemagee anpin ];
     scope = "Maintainers of the .NET build tools and packages";
     shortName = "dotnet";
   };
 
   deepin = {
-    members = [rewine];
+    members = [ rewine ];
     scope = "Maintain deepin desktop environment and related packages.";
     shortName = "DDE";
     enableFeatureFreezePing = true;
@@ -160,48 +162,50 @@ with lib.maintainers; {
 
   deshaw = {
     # Verify additions to this team with at least one already existing member of the team.
-    members = [de11n invokes-su];
-    scope = "Group registration for D. E. Shaw employees who collectively maintain packages.";
+    members = [ de11n invokes-su ];
+    scope =
+      "Group registration for D. E. Shaw employees who collectively maintain packages.";
     shortName = "D. E. Shaw employees";
   };
 
   determinatesystems = {
     # Verify additions to this team with at least one already existing member of the team.
-    members = [cole-h grahamc];
-    scope = "Group registration for packages maintained by Determinate Systems.";
+    members = [ cole-h grahamc ];
+    scope =
+      "Group registration for packages maintained by Determinate Systems.";
     shortName = "Determinate Systems employees";
   };
 
   dhall = {
-    members = [Gabriella439 ehmry];
+    members = [ Gabriella439 ehmry ];
     scope = "Maintain Dhall and related packages.";
     shortName = "Dhall";
     enableFeatureFreezePing = true;
   };
 
   docker = {
-    members = [roberth utdemir];
+    members = [ roberth utdemir ];
     scope = "Maintain Docker and related tools.";
     shortName = "DockerTools";
   };
 
   docs = {
-    members = [];
-    githubTeams = ["documentation-team"];
+    members = [ ];
+    githubTeams = [ "documentation-team" ];
     scope = "Maintain nixpkgs/NixOS documentation and tools for building it.";
     shortName = "Docs";
     enableFeatureFreezePing = true;
   };
 
   emacs = {
-    members = [adisbladis];
+    members = [ adisbladis ];
     scope = "Maintain the Emacs editor and packages.";
     shortName = "Emacs";
   };
 
   enlightenment = {
-    members = [romildo];
-    githubTeams = ["enlightenment"];
+    members = [ romildo ];
+    githubTeams = [ "enlightenment" ];
     scope = "Maintain Enlightenment desktop environment and related packages.";
     shortName = "Enlightenment";
     enableFeatureFreezePing = true;
@@ -209,25 +213,27 @@ with lib.maintainers; {
 
   # Dummy group for the "everyone else" section
   feature-freeze-everyone-else = {
-    members = [];
-    githubTeams = ["nixpkgs-committers" "release-engineers"];
-    scope = "Dummy team for the #everyone else' section during feture freezes, not to be used as package maintainers!";
+    members = [ ];
+    githubTeams = [ "nixpkgs-committers" "release-engineers" ];
+    scope =
+      "Dummy team for the #everyone else' section during feture freezes, not to be used as package maintainers!";
     shortName = "Everyone else";
     enableFeatureFreezePing = true;
   };
 
   flutter = {
-    members = [mkg20001 RossComputerGuy FlafyDev hacker1024];
+    members = [ mkg20001 RossComputerGuy FlafyDev hacker1024 ];
     scope = "Maintain Flutter and Dart-related packages and build tools";
     shortName = "flutter";
     enableFeatureFreezePing = false;
-    githubTeams = ["flutter"];
+    githubTeams = [ "flutter" ];
   };
 
   flyingcircus = {
     # Verify additions by approval of an already existing member of the team.
-    members = [theuni dpausp frlan leona osnyx ma27];
-    scope = "Team for Flying Circus employees who collectively maintain packages.";
+    members = [ theuni dpausp frlan leona osnyx ma27 ];
+    scope =
+      "Team for Flying Circus employees who collectively maintain packages.";
     shortName = "Flying Circus employees";
   };
 
@@ -241,68 +247,70 @@ with lib.maintainers; {
       # Not in the maintainer list
       # Sereja313
     ];
-    scope = "Tentative Nix formatter team to be established in https://github.com/NixOS/rfcs/pull/166";
+    scope =
+      "Tentative Nix formatter team to be established in https://github.com/NixOS/rfcs/pull/166";
     shortName = "Nix formatter team";
   };
 
   freedesktop = {
-    members = [jtojnar];
+    members = [ jtojnar ];
     scope = "Maintain Freedesktop.org packages for graphical desktop.";
     shortName = "freedesktop.org packaging";
   };
 
   fslabs = {
     # Verify additions to this team with at least one already existing member of the team.
-    members = [greaka lpostula];
-    scope = "Group registration for packages maintained by Foresight Spatial Labs.";
+    members = [ greaka lpostula ];
+    scope =
+      "Group registration for packages maintained by Foresight Spatial Labs.";
     shortName = "Foresight Spatial Labs employees";
   };
 
   gcc = {
-    members = [synthetica vcunat ericson2314];
+    members = [ synthetica vcunat ericson2314 ];
     scope = "Maintain GCC (GNU Compiler Collection) compilers";
     shortName = "GCC";
   };
 
   geospatial = {
-    members = [imincik l0b0 nh2 nialov sikmir willcohen];
-    githubTeams = ["geospatial"];
+    members = [ imincik l0b0 nh2 nialov sikmir willcohen ];
+    githubTeams = [ "geospatial" ];
     scope = "Maintain geospatial packages.";
     shortName = "Geospatial";
     enableFeatureFreezePing = true;
   };
 
   gitlab = {
-    members = [globin krav talyz yayayayaka];
+    members = [ globin krav talyz yayayayaka ];
     scope = "Maintain gitlab packages.";
     shortName = "gitlab";
   };
 
   golang = {
-    members = [kalbasit katexochen mic92 zowoq qbit mfrw];
-    githubTeams = ["golang"];
+    members = [ kalbasit katexochen mic92 zowoq qbit mfrw ];
+    githubTeams = [ "golang" ];
     scope = "Maintain Golang compilers.";
     shortName = "Go";
     enableFeatureFreezePing = true;
   };
 
   gnome = {
-    members = [bobby285271 hedning jtojnar dasj19];
-    githubTeams = ["gnome"];
+    members = [ bobby285271 hedning jtojnar dasj19 ];
+    githubTeams = [ "gnome" ];
     scope = "Maintain GNOME desktop environment and platform.";
     shortName = "GNOME";
     enableFeatureFreezePing = true;
   };
 
   graalvm-ce = {
-    members = [bandresen hlolli glittershark ericdallo thiagokokada];
+    members = [ bandresen hlolli glittershark ericdallo thiagokokada ];
     scope = "Maintain GraalVM Community Edition packages.";
     shortName = "GraalVM-CE";
   };
 
   haskell = {
-    members = [cdepillabout expipiplus1 maralorn ncfavier sternenseemann];
-    githubTeams = ["haskell"];
+    members = [ cdepillabout expipiplus1 maralorn ncfavier sternenseemann ];
+    githubTeams = [ "haskell" ];
     scope = "Maintain Haskell packages and infrastructure.";
     shortName = "Haskell";
     enableFeatureFreezePing = true;
@@ -310,43 +318,43 @@ with lib.maintainers; {
 
   helsinki-systems = {
     # Verify additions to this team with at least one already existing member of the team.
-    members = [das_j conni2461];
+    members = [ das_j conni2461 ];
     scope = "Group registration for packages maintained by Helsinki Systems";
     shortName = "Helsinki Systems employees";
   };
 
   home-assistant = {
-    members = [fab hexa mic92];
+    members = [ fab hexa mic92 ];
     scope = "Maintain the Home Assistant ecosystem";
     shortName = "Home Assistant";
   };
 
   infisical = {
-    members = [akhilmhdh];
+    members = [ akhilmhdh ];
     scope = "Maintain Infisical";
     shortName = "Infisical";
   };
 
   iog = {
-    members = [cleverca22 disassembler manveru nrdxp];
+    members = [ cleverca22 disassembler manveru nrdxp ];
     scope = "Input-Output Global employees, which maintain critical software";
     shortName = "Input-Output Global employees";
   };
 
   jitsi = {
-    members = [cleeyv ryantm lassulus yayayayaka asymmetric];
+    members = [ cleeyv ryantm lassulus yayayayaka asymmetric ];
     scope = "Maintain Jitsi.";
     shortName = "Jitsi";
   };
 
   jupyter = {
-    members = [GaetanLepage natsukium thomasjm];
+    members = [ GaetanLepage natsukium thomasjm ];
     scope = "Maintain Jupyter and related packages.";
     shortName = "Jupyter";
   };
 
   kubernetes = {
-    members = [johanot offline saschagrunert srhb];
+    members = [ johanot offline saschagrunert srhb ];
     scope = "Maintain the Kubernetes package and module";
     shortName = "Kubernetes";
   };
@@ -367,20 +375,20 @@ with lib.maintainers; {
   };
 
   libretro = {
-    members = [aanderse edwtjo thiagokokada];
+    members = [ aanderse edwtjo thiagokokada ];
     scope = "Maintain Libretro, RetroArch and related packages.";
     shortName = "Libretro";
   };
 
   linux-kernel = {
-    members = [TredwellGit ma27 nequissimus qyliss];
+    members = [ TredwellGit ma27 nequissimus qyliss ];
     scope = "Maintain the Linux kernel.";
     shortName = "Linux Kernel";
   };
 
   lisp = {
-    members = [raskin lukego nagy uthar hraban];
-    githubTeams = ["lisp"];
+    members = [ raskin lukego nagy uthar hraban ];
+    githubTeams = [ "lisp" ];
     scope = "Maintain the Lisp ecosystem.";
     shortName = "lisp";
     enableFeatureFreezePing = true;
@@ -396,14 +404,14 @@ with lib.maintainers; {
       rrbutani
       sternenseemann
     ];
-    githubTeams = ["llvm"];
+    githubTeams = [ "llvm" ];
     scope = "Maintain LLVM package sets and related packages";
     shortName = "LLVM";
     enableFeatureFreezePing = true;
   };
 
   lomiri = {
-    members = [OPNA2608];
+    members = [ OPNA2608 ];
     scope = "Maintain Lomiri desktop environment and related packages.";
     shortName = "Lomiri";
     enableFeatureFreezePing = true;
@@ -411,110 +419,112 @@ with lib.maintainers; {
 
   lumiguide = {
     # Verify additions by approval of an already existing member of the team.
-    members = [roelvandijk lucus16];
-    scope = "Group registration for LumiGuide employees who collectively maintain packages.";
+    members = [ roelvandijk lucus16 ];
+    scope =
+      "Group registration for LumiGuide employees who collectively maintain packages.";
     shortName = "Lumiguide employees";
   };
 
   lua = {
-    githubTeams = ["lua"];
+    githubTeams = [ "lua" ];
     scope = "Maintain the lua ecosystem.";
     shortName = "lua";
     enableFeatureFreezePing = true;
   };
 
   lumina = {
-    members = [romildo];
-    githubTeams = ["lumina"];
+    members = [ romildo ];
+    githubTeams = [ "lumina" ];
     scope = "Maintain lumina desktop environment and related packages.";
     shortName = "Lumina";
     enableFeatureFreezePing = true;
   };
 
   lxc = {
-    members = [aanderse adamcstephens jnsgruk megheaiulian mkg20001];
+    members = [ aanderse adamcstephens jnsgruk megheaiulian mkg20001 ];
     scope = "All things linuxcontainers. LXC, Incus, LXD and related packages.";
     shortName = "lxc";
   };
 
   lxqt = {
-    members = [romildo];
-    githubTeams = ["lxqt"];
+    members = [ romildo ];
+    githubTeams = [ "lxqt" ];
     scope = "Maintain LXQt desktop environment and related packages.";
     shortName = "LXQt";
     enableFeatureFreezePing = true;
   };
 
   marketing = {
-    members = [garbas tomberek];
+    members = [ garbas tomberek ];
     scope = "Marketing of Nix/NixOS/nixpkgs.";
     shortName = "Marketing";
     enableFeatureFreezePing = true;
   };
 
   mate = {
-    members = [bobby285271 j03 romildo];
+    members = [ bobby285271 j03 romildo ];
     scope = "Maintain Mate desktop environment and related packages.";
     shortName = "MATE";
     enableFeatureFreezePing = true;
   };
 
   matrix = {
-    members = [ma27 fadenb mguentner ralith dandellion sumnerevans nickcao teutat3s];
+    members =
+      [ ma27 fadenb mguentner ralith dandellion sumnerevans nickcao teutat3s ];
     scope = "Maintain the ecosystem around Matrix, a decentralized messenger.";
     shortName = "Matrix";
   };
 
   minimal-bootstrap = {
-    members = [alejandrosame artturin emilytrau ericson2314 jk siraben];
+    members = [ alejandrosame artturin emilytrau ericson2314 jk siraben ];
     scope = "Maintain the minimal-bootstrap toolchain and related packages.";
     shortName = "Minimal Bootstrap";
   };
 
   mercury = {
-    members = [_9999years Gabriella439];
+    members = [ _9999years Gabriella439 ];
     scope = "Group registry for packages maintained by Mercury";
     shortName = "Mercury Employees";
   };
 
   nix = {
-    members = [eelco grahamc pierron];
+    members = [ eelco grahamc pierron ];
     scope = "Maintain the Nix package manager.";
     shortName = "Nix/nix-cli ecosystem";
     enableFeatureFreezePing = true;
   };
 
   lix = {
-    members = [raitobezarius qyriad];
+    members = [ raitobezarius qyriad ];
     scope = "Maintain the Lix package manager inside of Nixpkgs.";
     shortName = "Lix ecosystem";
     enableFeatureFreezePing = true;
   };
 
   module-system = {
-    members = [infinisil roberth];
+    members = [ infinisil roberth ];
     scope = "Maintain the Nixpkgs module system.";
     shortName = "Module system";
     enableFeatureFreezePing = true;
   };
 
   node = {
-    members = [lilyinstarlight winter];
+    members = [ lilyinstarlight winter ];
     scope = "Maintain Node.js runtimes and build tooling.";
     shortName = "Node.js";
     enableFeatureFreezePing = true;
   };
 
   ocaml = {
-    members = [alizter];
-    githubTeams = ["ocaml"];
+    members = [ alizter ];
+    githubTeams = [ "ocaml" ];
     scope = "Maintain the OCaml compiler and package set.";
     shortName = "OCaml";
     enableFeatureFreezePing = true;
   };
 
   openstack = {
-    members = [SuperSandro2000];
+    members = [ SuperSandro2000 ];
     scope = "Maintain the ecosystem around OpenStack";
     shortName = "OpenStack";
   };
@@ -524,175 +534,180 @@ with lib.maintainers; {
     shortName = "OroraTech GmbH. employees";
     scope = "Team for packages maintained by employees of OroraTech GmbH.";
     # Edits to this list should only be done by an already existing member.
-    members = [kip93 victormeriqui];
+    members = [ kip93 victormeriqui ];
   };
 
   pantheon = {
-    members = [davidak bobby285271];
-    githubTeams = ["pantheon"];
+    members = [ davidak bobby285271 ];
+    githubTeams = [ "pantheon" ];
     scope = "Maintain Pantheon desktop environment and platform.";
     shortName = "Pantheon";
     enableFeatureFreezePing = true;
   };
 
   perl = {
-    members = [sgo];
+    members = [ sgo ];
     scope = "Maintain the Perl interpreter and Perl packages.";
     shortName = "Perl";
     enableFeatureFreezePing = true;
   };
 
   php = {
-    members = [aanderse drupol ma27 patka talyz];
-    githubTeams = ["php"];
+    members = [ aanderse drupol ma27 patka talyz ];
+    githubTeams = [ "php" ];
     scope = "Maintain PHP related packages and extensions.";
     shortName = "PHP";
     enableFeatureFreezePing = true;
   };
 
   podman = {
-    members = [saschagrunert vdemeester];
-    githubTeams = ["podman"];
+    members = [ saschagrunert vdemeester ];
+    githubTeams = [ "podman" ];
     scope = "Maintain Podman and CRI-O related packages and modules.";
     shortName = "Podman";
   };
 
   postgres = {
-    members = [thoughtpolice];
-    scope = "Maintain the PostgreSQL package and plugins along with the NixOS module.";
+    members = [ thoughtpolice ];
+    scope =
+      "Maintain the PostgreSQL package and plugins along with the NixOS module.";
     shortName = "PostgreSQL";
   };
 
   python = {
-    members = [hexa natsukium];
+    members = [ hexa natsukium ];
     scope = "Maintain the Python interpreter and related packages.";
     shortName = "Python";
     enableFeatureFreezePing = true;
   };
 
   qt-kde = {
-    members = [ilya-fedin k900 LunNova mjm nickcao SuperSandro2000 ttuegel];
-    githubTeams = ["qt-kde"];
-    scope = "Maintain the Qt framework, KDE application suite, Plasma desktop environment and related projects.";
+    members = [ ilya-fedin k900 LunNova mjm nickcao SuperSandro2000 ttuegel ];
+    githubTeams = [ "qt-kde" ];
+    scope =
+      "Maintain the Qt framework, KDE application suite, Plasma desktop environment and related projects.";
     shortName = "Qt / KDE";
     enableFeatureFreezePing = true;
   };
 
   r = {
-    members = [b-rodrigues bcdarwin jbedo kupac];
+    members = [ b-rodrigues bcdarwin jbedo kupac ];
     scope = "Maintain the R programming language and related packages.";
     shortName = "R";
     enableFeatureFreezePing = true;
   };
 
   redcodelabs = {
-    members = [unrooted wr0belj wintrmvte];
+    members = [ unrooted wr0belj wintrmvte ];
     scope = "Maintain Red Code Labs related packages and modules.";
     shortName = "Red Code Labs";
   };
 
   release = {
-    members = [];
-    githubTeams = ["nixos-release-managers"];
+    members = [ ];
+    githubTeams = [ "nixos-release-managers" ];
     scope = "Manage the current nixpkgs/NixOS release.";
     shortName = "Release";
   };
 
   rocm = {
-    members = [Madouura Flakebi mschwaig];
-    githubTeams = ["rocm-maintainers"];
+    members = [ Madouura Flakebi mschwaig ];
+    githubTeams = [ "rocm-maintainers" ];
     scope = "Maintain ROCm and related packages.";
     shortName = "ROCm";
   };
 
   ruby = {
-    members = [];
+    members = [ ];
     scope = "Maintain the Ruby interpreter and related packages.";
     shortName = "Ruby";
     enableFeatureFreezePing = true;
   };
 
   rust = {
-    members = [figsoda mic92 tjni winter zowoq];
-    githubTeams = ["rust"];
+    members = [ figsoda mic92 tjni winter zowoq ];
+    githubTeams = [ "rust" ];
     scope = "Maintain the Rust compiler toolchain and nixpkgs integration.";
     shortName = "Rust";
     enableFeatureFreezePing = true;
   };
 
   sage = {
-    members = [timokau omasanori raskin collares];
-    scope = "Maintain SageMath and the dependencies that are likely to break it.";
+    members = [ timokau omasanori raskin collares ];
+    scope =
+      "Maintain SageMath and the dependencies that are likely to break it.";
     shortName = "SageMath";
   };
 
   sdl = {
-    members = [];
+    members = [ ];
     scope = "Maintain SDL libraries.";
     shortName = "SDL";
   };
 
   sphinx = {
-    members = [];
+    members = [ ];
     scope = "Maintain Sphinx related packages.";
     shortName = "Sphinx";
   };
 
   serokell = {
     # Verify additions by approval of an already existing member of the team.
-    members = [balsoft];
-    scope = "Group registration for Serokell employees who collectively maintain packages.";
+    members = [ balsoft ];
+    scope =
+      "Group registration for Serokell employees who collectively maintain packages.";
     shortName = "Serokell employees";
   };
 
   steam = {
-    members = [atemu eclairevoyant k900 mkg20001];
+    members = [ atemu eclairevoyant k900 mkg20001 ];
     scope = "Maintain steam module and packages";
     shortName = "Steam";
   };
 
   systemd = {
-    members = [];
-    githubTeams = ["systemd"];
+    members = [ ];
+    githubTeams = [ "systemd" ];
     scope = "Maintain systemd for NixOS.";
     shortName = "systemd";
     enableFeatureFreezePing = true;
   };
 
   tests = {
-    members = [tfc];
+    members = [ tfc ];
     scope = "Maintain the NixOS VM test runner.";
     shortName = "NixOS tests";
     enableFeatureFreezePing = true;
   };
 
   tts = {
-    members = [mic92];
+    members = [ mic92 ];
     scope = "coqui-ai TTS (formerly Mozilla TTS) and leaf packages";
     shortName = "coqui-ai TTS";
   };
 
   vim = {
-    members = [figsoda softinio teto];
+    members = [ figsoda softinio teto ];
     scope = "Maintain the vim and neovim text editors and related packages.";
     shortName = "Vim/Neovim";
   };
 
   wdz = {
-    members = [n0emis vidister johannwagner yuka];
-    scope = "Group registration for WDZ GmbH team members who collectively maintain packages.";
+    members = [ n0emis vidister johannwagner yuka ];
+    scope =
+      "Group registration for WDZ GmbH team members who collectively maintain packages.";
     shortName = "WDZ GmbH";
   };
 
   xfce = {
-    members = [bobby285271 romildo muscaln];
+    members = [ bobby285271 romildo muscaln ];
     scope = "Maintain Xfce desktop environment and related packages.";
     shortName = "Xfce";
     enableFeatureFreezePing = true;
   };
 
   zig = {
-    members = [AndersonTorres figsoda];
+    members = [ AndersonTorres figsoda ];
     scope = "Maintain the Zig compiler toolchain and nixpkgs integration.";
     shortName = "Zig";
     enableFeatureFreezePing = true;
