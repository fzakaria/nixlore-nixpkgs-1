From: "Tahlon Brahic" <104690672+tahlonbrahic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add tahlonbrahic
Date: Fri, 23 May 2025 02:08:26 +0000
Message-ID: <409990.patch.53c4a4e98427@nixpkgs.nixlore.dev>
In-Reply-To: <409990@nixpkgs.nixlore.dev>
References: <409990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409990/commits/53c4a4e98427ce9ede0e0b0c69fbb529df948d20
X-GitHub-Login: tahlonbrahic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Undo alejandra formatting and replace with nixpkgs formatting.
---
 maintainers/maintainer-list.nix | 1387 +++++++++++++++----------------
 1 file changed, 680 insertions(+), 707 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 14922796c3bf..ca82f7ac5af8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1,67 +1,67 @@
 /*
-List of NixOS maintainers.
- ```nix
- handle = {
-   # Required
-   name = "Your name";
+  List of NixOS maintainers.
+   ```nix
+   handle = {
+     # Required
+     name = "Your name";
 
-   # Optional, but at least one of email, matrix or githubId must be given
-   email = "address@example.org";
-   matrix = "@user:example.org";
-   github = "GithubUsername";
-   githubId = your-github-id;
+     # Optional, but at least one of email, matrix or githubId must be given
+     email = "address@example.org";
+     matrix = "@user:example.org";
+     github = "GithubUsername";
+     githubId = your-github-id;
 
-   keys = [{
-     fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";
-   }];
- };
- ```
+     keys = [{
+       fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";
+     }];
+   };
+   ```
 
- where
+   where
 
- - `handle` is the handle you are going to use in nixpkgs expressions,
- - `name` is a name that people would know and recognize you by,
- - `email` is your maintainer email address,
- - `matrix` is your Matrix user ID,
- - `github` is your GitHub handle (as it appears in the URL of your profile page, `https://github.com/<userhandle>`),
- - `githubId` is your GitHub user ID, which can be found at `https://api.github.com/users/<userhandle>`,
- - `keys` is a list of your PGP/GPG key fingerprints.
+   - `handle` is the handle you are going to use in nixpkgs expressions,
+   - `name` is a name that people would know and recognize you by,
+   - `email` is your maintainer email address,
+   - `matrix` is your Matrix user ID,
+   - `github` is your GitHub handle (as it appears in the URL of your profile page, `https://github.com/<userhandle>`),
+   - `githubId` is your GitHub user ID, which can be found at `https://api.github.com/users/<userhandle>`,
+   - `keys` is a list of your PGP/GPG key fingerprints.
 
- Specifying a GitHub account ensures that you automatically:
- - get invited to the @NixOS/nixpkgs-maintainers team ;
- - once you are part of the @NixOS org, OfBorg will request you review
-   pull requests that modify a package for which you are a maintainer.
+   Specifying a GitHub account ensures that you automatically:
+   - get invited to the @NixOS/nixpkgs-maintainers team ;
+   - once you are part of the @NixOS org, OfBorg will request you review
+     pull requests that modify a package for which you are a maintainer.
 
- `handle == github` is strongly preferred whenever `github` is an acceptable attribute name and is short and convenient.
+   `handle == github` is strongly preferred whenever `github` is an acceptable attribute name and is short and convenient.
 
- If `github` begins with a numeral, `handle` should be prefixed with an underscore.
- ```nix
- _1example = {
-   github = "1example";
- };
- ```
+   If `github` begins with a numeral, `handle` should be prefixed with an underscore.
+   ```nix
+   _1example = {
+     github = "1example";
+   };
+   ```
 
- Add PGP/GPG keys only if you actually use them to sign commits and/or mail.
+   Add PGP/GPG keys only if you actually use them to sign commits and/or mail.
 
- To get the required PGP/GPG values for a key run
- ```shell
- gpg --fingerprint <email> | head -n 2
- ```
+   To get the required PGP/GPG values for a key run
+   ```shell
+   gpg --fingerprint <email> | head -n 2
+   ```
 
- !!! Note that PGP/GPG values stored here are for informational purposes only, don't use this file as a source of truth.
+   !!! Note that PGP/GPG values stored here are for informational purposes only, don't use this file as a source of truth.
 
- More fields may be added in the future, however, in order to comply with GDPR this file should stay as minimal as possible.
+   More fields may be added in the future, however, in order to comply with GDPR this file should stay as minimal as possible.
 
- When editing this file:
-  * keep the list alphabetically sorted
-  * test the validity of the format with:
-      nix-build lib/tests/maintainers.nix
+   When editing this file:
+    * keep the list alphabetically sorted
+    * test the validity of the format with:
+        nix-build lib/tests/maintainers.nix
 
- See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
+   See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
 
- When adding a new maintainer, be aware of the current commit conventions
- documented at [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
- file located in the root of the Nixpkgs repo.
+   When adding a new maintainer, be aware of the current commit conventions
+   documented at [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
+   file located in the root of the Nixpkgs repo.
 */
 {
   # keep-sorted start case=no numeric=no block=yes
@@ -107,7 +107,7 @@ List of NixOS maintainers.
     name = "Joachim Ernst";
     github = "0x4A6F";
     githubId = 9675338;
-    keys = [{fingerprint = "F466 A548 AD3F C1F1 8C88  4576 8702 7528 B006 D66D";}];
+    keys = [ { fingerprint = "F466 A548 AD3F C1F1 8C88  4576 8702 7528 B006 D66D"; } ];
   };
   _0x5a4 = {
     email = "bej86nug@hhu.de";
@@ -126,7 +126,7 @@ List of NixOS maintainers.
     name = "Bela Stoyan";
     github = "0xbe7a";
     githubId = 6232980;
-    keys = [{fingerprint = "2536 9E86 1AA5 9EB7 4C47  B138 6510 870A 77F4 9A99";}];
+    keys = [ { fingerprint = "2536 9E86 1AA5 9EB7 4C47  B138 6510 870A 77F4 9A99"; } ];
   };
   _0xC45 = {
     email = "jason@0xc45.com";
@@ -247,7 +247,7 @@ List of NixOS maintainers.
     github = "4825764518";
     githubId = 100122841;
     name = "Kenzie";
-    keys = [{fingerprint = "D292 365E 3C46 A5AA 75EE  B30B 78DB 7EDE 3540 794B";}];
+    keys = [ { fingerprint = "D292 365E 3C46 A5AA 75EE  B30B 78DB 7EDE 3540 794B"; } ];
   };
   _4ever2 = {
     email = "eske@cs.au.dk";
@@ -261,14 +261,14 @@ List of NixOS maintainers.
     github = "4r7if3x";
     githubId = 8606282;
     name = "4r7if3x";
-    keys = [{fingerprint = "013C ED4B E769 745A CFC3  0F3C F23C 2613 2266 7A12";}];
+    keys = [ { fingerprint = "013C ED4B E769 745A CFC3  0F3C F23C 2613 2266 7A12"; } ];
   };
   _6543 = {
     email = "6543@obermui.de";
     github = "6543";
     githubId = 24977596;
     name = "6543";
-    keys = [{fingerprint = "8722 B61D 7234 1082 553B  201C B8BE 6D61 0E61 C862";}];
+    keys = [ { fingerprint = "8722 B61D 7234 1082 553B  201C B8BE 6D61 0E61 C862"; } ];
   };
   _6AA4FD = {
     email = "f6442954@gmail.com";
@@ -311,7 +311,7 @@ List of NixOS maintainers.
     github = "999eagle";
     githubId = 1221984;
     name = "Sophie Tauchert";
-    keys = [{fingerprint = "7B59 F09E 0FE5 BC34 F032  1FB4 5270 1DE5 F5F5 1125";}];
+    keys = [ { fingerprint = "7B59 F09E 0FE5 BC34 F032  1FB4 5270 1DE5 F5F5 1125"; } ];
   };
   _9glenda = {
     email = "plan9git@proton.me";
@@ -319,7 +319,7 @@ List of NixOS maintainers.
     github = "9glenda";
     githubId = 69043370;
     name = "9glenda";
-    keys = [{fingerprint = "DBF4 E6D0 90B8 BEA4 4BFE  1F1C 3442 4321 39B5 0691";}];
+    keys = [ { fingerprint = "DBF4 E6D0 90B8 BEA4 4BFE  1F1C 3442 4321 39B5 0691"; } ];
   };
   _9R = {
     email = "nix@9-r.net";
@@ -443,7 +443,7 @@ List of NixOS maintainers.
     github = "wahjava";
     githubId = 2255192;
     name = "Ashish SHUKLA";
-    keys = [{fingerprint = "F682 CDCC 39DC 0FEA E116  20B6 C746 CFA9 E74F A4B0";}];
+    keys = [ { fingerprint = "F682 CDCC 39DC 0FEA E116  20B6 C746 CFA9 E74F A4B0"; } ];
   };
   abbradar = {
     email = "ab@fmap.me";
@@ -571,14 +571,14 @@ List of NixOS maintainers.
     email = "zestypurple@protonmail.com";
     github = "acuteaangle";
     githubId = 79724236;
-    keys = [{fingerprint = "46C0 9BA8 A20E 5C50 1E1E  0597 0B6D 17F7 2BC4 7F61";}];
+    keys = [ { fingerprint = "46C0 9BA8 A20E 5C50 1E1E  0597 0B6D 17F7 2BC4 7F61"; } ];
   };
   acuteenvy = {
     matrix = "@acuteenvy:matrix.org";
     github = "acuteenvy";
     githubId = 126529524;
     name = "Lena";
-    keys = [{fingerprint = "CE85 54F7 B9BC AC0D D648  5661 AB5F C04C 3C94 443F";}];
+    keys = [ { fingerprint = "CE85 54F7 B9BC AC0D D648  5661 AB5F C04C 3C94 443F"; } ];
   };
   adam248 = {
     email = "adamjbutler091@gmail.com";
@@ -605,8 +605,8 @@ List of NixOS maintainers.
     github = "adamperkowski";
     githubId = 75480869;
     keys = [
-      {fingerprint = "00F6 1623 FB56 BC5B B709  4E63 4CE6 C117 2DF6 BE79";}
-      {fingerprint = "5A53 0832 DA91 20B0 CA57  DDB6 7CBD B58E CF1D 3478";}
+      { fingerprint = "00F6 1623 FB56 BC5B B709  4E63 4CE6 C117 2DF6 BE79"; }
+      { fingerprint = "5A53 0832 DA91 20B0 CA57  DDB6 7CBD B58E CF1D 3478"; }
     ];
   };
   adamt = {
@@ -709,14 +709,14 @@ List of NixOS maintainers.
     github = "adtya";
     githubId = 22346805;
     name = "Adithya Nair";
-    keys = [{fingerprint = "51E4 F5AB 1B82 BE45 B422  9CC2 43A5 E25A A5A2 7849";}];
+    keys = [ { fingerprint = "51E4 F5AB 1B82 BE45 B422  9CC2 43A5 E25A A5A2 7849"; } ];
   };
   aduh95 = {
     email = "duhamelantoine1995@gmail.com";
     github = "aduh95";
     githubId = 14309773;
     name = "Antoine du Hamel";
-    keys = [{fingerprint = "C0D6 2484 39F1 D560 4AAF  FB40 21D9 00FF DB23 3756";}];
+    keys = [ { fingerprint = "C0D6 2484 39F1 D560 4AAF  FB40 21D9 00FF DB23 3756"; } ];
   };
   aerialx = {
     email = "aaron+nixos@aaronlindsay.com";
@@ -845,7 +845,7 @@ List of NixOS maintainers.
     matrix = "@aikoo7:matrix.org";
     github = "aikooo7";
     githubId = 79667753;
-    keys = [{fingerprint = "B0D7 2955 235F 6AB5 ACFA  1619 8C7F F5BB 1ADE F191";}];
+    keys = [ { fingerprint = "B0D7 2955 235F 6AB5 ACFA  1619 8C7F F5BB 1ADE F191"; } ];
   };
   ailsa-sun = {
     name = "Ailsa Sun";
@@ -972,7 +972,7 @@ List of NixOS maintainers.
     email = "alessandro.barenghi@tuta.io";
     github = "akkesm";
     githubId = 56970006;
-    keys = [{fingerprint = "50E2 669C AB38 2F4A 5F72  1667 0D6B FC01 D45E DADD";}];
+    keys = [ { fingerprint = "50E2 669C AB38 2F4A 5F72  1667 0D6B FC01 D45E DADD"; } ];
   };
   akotro = {
     name = "Antonis Kotronakis";
@@ -1020,7 +1020,7 @@ List of NixOS maintainers.
     github = "al3xtjames";
     githubId = 5672538;
     name = "Alex James";
-    keys = [{fingerprint = "F354 FFAB EA89 A49D 33ED  2590 4729 B829 AC5F CC72";}];
+    keys = [ { fingerprint = "F354 FFAB EA89 A49D 33ED  2590 4729 B829 AC5F CC72"; } ];
   };
   ALameLlama = {
     email = "NicholasACiechanowski@gmail.com";
@@ -1182,7 +1182,7 @@ List of NixOS maintainers.
     email = "ashpilkin@gmail.com";
     github = "alexshpilkin";
     githubId = 1010468;
-    keys = [{fingerprint = "B595 D74D 6615 C010 469F  5A13 73E9 AA11 4B3A 894B";}];
+    keys = [ { fingerprint = "B595 D74D 6615 C010 469F  5A13 73E9 AA11 4B3A 894B"; } ];
     matrix = "@alexshpilkin:matrix.org";
     name = "Alexander Shpilkin";
   };
@@ -1288,7 +1288,7 @@ List of NixOS maintainers.
     matrix = "@aloisw:kde.org";
     github = "alois31";
     githubId = 36605164;
-    keys = [{fingerprint = "CA97 A822 FF24 25D4 74AF  3E4B E0F5 9EA5 E521 6914";}];
+    keys = [ { fingerprint = "CA97 A822 FF24 25D4 74AF  3E4B E0F5 9EA5 E521 6914"; } ];
   };
   Alper-Celik = {
     email = "alper@alper-celik.dev";
@@ -1296,8 +1296,8 @@ List of NixOS maintainers.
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
@@ -1336,7 +1336,7 @@ List of NixOS maintainers.
     github = "alyaeanyx";
     githubId = 74795488;
     name = "alyaeanyx";
-    keys = [{fingerprint = "1F73 8879 5E5A 3DFC E2B3 FA32 87D1 AADC D25B 8DEE";}];
+    keys = [ { fingerprint = "1F73 8879 5E5A 3DFC E2B3 FA32 87D1 AADC D25B 8DEE"; } ];
   };
   amadaluzia = {
     email = "amad@atl.tools";
@@ -1422,7 +1422,7 @@ List of NixOS maintainers.
     email = "matilde@diffyq.xyz";
     github = "matilde-ametrine";
     githubId = 90799677;
-    keys = [{fingerprint = "7931 EB4E 4712 D7BE 04F8  6D34 07EE 1FFC A58A 11C5";}];
+    keys = [ { fingerprint = "7931 EB4E 4712 D7BE 04F8  6D34 07EE 1FFC A58A 11C5"; } ];
   };
   amfl = {
     email = "amfl@none.none";
@@ -1470,7 +1470,7 @@ List of NixOS maintainers.
     github = "amyipdev";
     githubId = 46307646;
     name = "Amy Parker";
-    keys = [{fingerprint = "7786 034B D521 49F5 1B0A  2A14 B112 2F04 E962 DDC5";}];
+    keys = [ { fingerprint = "7786 034B D521 49F5 1B0A  2A14 B112 2F04 E962 DDC5"; } ];
   };
   amz-x = {
     email = "mail@amz-x.com";
@@ -1489,7 +1489,7 @@ List of NixOS maintainers.
     github = "0x61nas";
     githubId = 44965145;
     name = "Anas Elgarhy";
-    keys = [{fingerprint = "E10B D192 9231 08C7 3C35 7EC3 83E0 3DC6 F383 4086";}];
+    keys = [ { fingerprint = "E10B D192 9231 08C7 3C35 7EC3 83E0 3DC6 F383 4086"; } ];
   };
   AnatolyPopov = {
     email = "aipopov@live.ru";
@@ -1655,14 +1655,14 @@ List of NixOS maintainers.
     matrix = "@angryant:envs.net";
     github = "AngryAnt";
     githubId = 102513;
-    keys = [{fingerprint = "B7B7 582E 564E 789B FCB8  71AB 0C6D FE2F B234 534A";}];
+    keys = [ { fingerprint = "B7B7 582E 564E 789B FCB8  71AB 0C6D FE2F B234 534A"; } ];
   };
   anhdle14 = {
     name = "Le Anh Duc";
     email = "anhdle14@icloud.com";
     github = "anhdle14";
     githubId = 9645992;
-    keys = [{fingerprint = "AA4B 8EC3 F971 D350 482E  4E20 0299 AFF9 ECBB 5169";}];
+    keys = [ { fingerprint = "AA4B 8EC3 F971 D350 482E  4E20 0299 AFF9 ECBB 5169"; } ];
   };
   anhduy = {
     email = "vo@anhduy.io";
@@ -1675,7 +1675,7 @@ List of NixOS maintainers.
     email = "i@anillc.cn";
     github = "Anillc";
     githubId = 23411248;
-    keys = [{fingerprint = "6141 1E4F FE10 CE7B 2E14  CD76 0BE8 A88F 47B2 145C";}];
+    keys = [ { fingerprint = "6141 1E4F FE10 CE7B 2E14  CD76 0BE8 A88F 47B2 145C"; } ];
   };
   anirrudh = {
     email = "anik597@gmail.com";
@@ -1733,9 +1733,9 @@ List of NixOS maintainers.
     matrix = "@anpin:matrix.org";
     name = "Pavel Anpin";
     keys = [
-      {fingerprint = "06E8 4FF6 0CCF 7AFD 5101  76C9 0FBC D3EE 6310 7407";}
+      { fingerprint = "06E8 4FF6 0CCF 7AFD 5101  76C9 0FBC D3EE 6310 7407"; }
       # compare with https://keybase.io/anpin/pgp_keys.asc
-      {fingerprint = "DADF F3EA 06DC 8C1B 100A  24DB 312E 8F17 91C5 DA8C";}
+      { fingerprint = "DADF F3EA 06DC 8C1B 100A  24DB 312E 8F17 91C5 DA8C"; }
     ];
   };
   anpryl = {
@@ -1750,7 +1750,7 @@ List of NixOS maintainers.
     githubId = 48802534;
     name = "Anselm Schüler";
     matrix = "@schuelermine:matrix.org";
-    keys = [{fingerprint = "CDBF ECA8 36FE E340 1CEB  58FF BA34 EE1A BA3A 0955";}];
+    keys = [ { fingerprint = "CDBF ECA8 36FE E340 1CEB  58FF BA34 EE1A BA3A 0955"; } ];
   }; # currently on hiatus, please do not ping until this notice is removed (or if it’s been like two years)
   anthonyroussel = {
     email = "anthony@roussel.dev";
@@ -1758,7 +1758,7 @@ List of NixOS maintainers.
     githubId = 220084;
     name = "Anthony Roussel";
     matrix = "@anthonyrsl:matrix.org";
-    keys = [{fingerprint = "472D 368A F107 F443 F3A5  C712 9DC4 987B 1A55 E75E";}];
+    keys = [ { fingerprint = "472D 368A F107 F443 F3A5  C712 9DC4 987B 1A55 E75E"; } ];
   };
   antipatico = {
     email = "code@bootkit.dev";
@@ -1789,7 +1789,7 @@ List of NixOS maintainers.
     github = "antonmosich";
     githubId = 27223336;
     name = "Anton Mosich";
-    keys = [{fingerprint = "F401 287C 324F 0A1C B321  657B 9B96 97B8 FB18 7D14";}];
+    keys = [ { fingerprint = "F401 287C 324F 0A1C B321  657B 9B96 97B8 FB18 7D14"; } ];
   };
   antono = {
     email = "self@antono.info";
@@ -1857,7 +1857,7 @@ List of NixOS maintainers.
     github = "aplund";
     githubId = 1369436;
     name = "Austin Lund";
-    keys = [{fingerprint = "7083 E268 4BFD 845F 2B84  9E74 B695 8918 ED23 32CE";}];
+    keys = [ { fingerprint = "7083 E268 4BFD 845F 2B84  9E74 B695 8918 ED23 32CE"; } ];
   };
   appleboblin = {
     email = "github@appleboblin.com";
@@ -1871,8 +1871,8 @@ List of NixOS maintainers.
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
@@ -1880,7 +1880,7 @@ List of NixOS maintainers.
     github = "applePrincess";
     githubId = 17154507;
     name = "Lein Matsumaru";
-    keys = [{fingerprint = "BF8B F725 DA30 E53E 7F11  4ED8 AAA5 0652 F047 9205";}];
+    keys = [ { fingerprint = "BF8B F725 DA30 E53E 7F11  4ED8 AAA5 0652 F047 9205"; } ];
   };
   appsforartists = {
     github = "appsforartists";
@@ -2103,7 +2103,7 @@ List of NixOS maintainers.
     github = "artemist";
     githubId = 1226638;
     name = "Artemis Tosini";
-    keys = [{fingerprint = "3D2B B230 F9FA F0C5 1832  46DD 4FDC 96F1 61E7 BA8A";}];
+    keys = [ { fingerprint = "3D2B B230 F9FA F0C5 1832  46DD 4FDC 96F1 61E7 BA8A"; } ];
   };
   arthsmn = {
     name = "Arthur Cerqueira";
@@ -2195,14 +2195,14 @@ List of NixOS maintainers.
     email = "software@conlon.dev";
     github = "a1994sc";
     githubId = 1966320;
-    keys = [{fingerprint = "E1F3 9B80 47A5 1EB9 01F8 C385 7FE3 F668 49737 F37";}];
+    keys = [ { fingerprint = "E1F3 9B80 47A5 1EB9 01F8 C385 7FE3 F668 49737 F37"; } ];
   };
   asciimoth = {
     name = "Andrew";
     email = "ascii@moth.contact";
     github = "asciimoth";
     githubId = 91414737;
-    keys = [{fingerprint = "C5C8 4658 CCFD 7E8E 71DE  E933 AF3A E54F C3A3 5C9F";}];
+    keys = [ { fingerprint = "C5C8 4658 CCFD 7E8E 71DE  E933 AF3A E54F C3A3 5C9F"; } ];
   };
   ashalkhakov = {
     email = "artyom.shalkhakov@gmail.com";
@@ -2240,7 +2240,7 @@ List of NixOS maintainers.
     github = "ashuramaruzxc";
     githubId = 72100551;
     name = "Mariia Holovata";
-    keys = [{fingerprint = "409D 201E 9450 8732 A49E  D0FC 6BDA F874 0068 08DF";}];
+    keys = [ { fingerprint = "409D 201E 9450 8732 A49E  D0FC 6BDA F874 0068 08DF"; } ];
   };
   asininemonkey = {
     email = "nixpkgs@asininemonkey.com";
@@ -2271,7 +2271,7 @@ List of NixOS maintainers.
     github = "AsPulse";
     githubId = 84216737;
     name = "AsPulse / あすぱる";
-    keys = [{fingerprint = "C919 E69E A7C0 E147 9E0F  C26E 1EDA D0C6 70BD 062D";}];
+    keys = [ { fingerprint = "C919 E69E A7C0 E147 9E0F  C26E 1EDA D0C6 70BD 062D"; } ];
   };
   assistant = {
     email = "assistant.moetron@gmail.com";
@@ -2304,7 +2304,7 @@ List of NixOS maintainers.
     github = "astrobeastie";
     githubId = 26362368;
     name = "Vincent Fischer";
-    keys = [{fingerprint = "BF47 81E1 F304 1ADF 18CE  C401 DE16 C7D1 536D A72F";}];
+    keys = [ { fingerprint = "BF47 81E1 F304 1ADF 18CE  C401 DE16 C7D1 536D A72F"; } ];
   };
   astronaut0212 = {
     email = "goatastronaut0212@outlook.com";
@@ -2330,7 +2330,7 @@ List of NixOS maintainers.
     github = "aszlig";
     githubId = 192147;
     name = "aszlig";
-    keys = [{fingerprint = "DD52 6BC7 767D BA28 16C0 95E5 6840 89CE 67EB B691";}];
+    keys = [ { fingerprint = "DD52 6BC7 767D BA28 16C0 95E5 6840 89CE 67EB B691"; } ];
   };
   atagen = {
     name = "atagen";
@@ -2356,7 +2356,7 @@ List of NixOS maintainers.
     github = "AtaraxiaSjel";
     githubId = 5314145;
     name = "Dmitriy";
-    keys = [{fingerprint = "922D A6E7 58A0 FE4C FAB4 E4B2 FD26 6B81 0DF4 8DF2";}];
+    keys = [ { fingerprint = "922D A6E7 58A0 FE4C FAB4 E4B2 FD26 6B81 0DF4 8DF2"; } ];
   };
   atemu = {
     name = "Atemu";
@@ -2398,7 +2398,7 @@ List of NixOS maintainers.
     email = "m.abdolirad@gmail.com";
     github = "atkrad";
     githubId = 351364;
-    keys = [{fingerprint = "0380 F2F8 DF7A BA1A E7DB  D84A 1935 1496 62CA FDB8";}];
+    keys = [ { fingerprint = "0380 F2F8 DF7A BA1A E7DB  D84A 1935 1496 62CA FDB8"; } ];
   };
   atnnn = {
     email = "etienne@atnnn.com";
@@ -2417,7 +2417,7 @@ List of NixOS maintainers.
     email = "attila@dorn.haus";
     github = "attilaolah";
     githubId = 196617;
-    keys = [{fingerprint = "BF2E 4759 74D3 88E0 E30C  9604 07E6 C064 3FD1 42C3";}];
+    keys = [ { fingerprint = "BF2E 4759 74D3 88E0 E30C  9604 07E6 C064 3FD1 42C3"; } ];
   };
   auchter = {
     name = "Michael Auchter";
@@ -2478,7 +2478,7 @@ List of NixOS maintainers.
     email = "sven@autumnal.de";
     github = "sevenautumns";
     githubId = 20627275;
-    keys = [{fingerprint = "6A2E 7FDD 1037 11A8 B996  E28E B051 064E 2FCA B71B";}];
+    keys = [ { fingerprint = "6A2E 7FDD 1037 11A8 B996  E28E B051 064E 2FCA B71B"; } ];
   };
   av-gal = {
     email = "alex.v.galvin@gmail.com";
@@ -2533,7 +2533,7 @@ List of NixOS maintainers.
     email = "alex@averyan.ru";
     github = "averyanalex";
     githubId = 59499799;
-    keys = [{fingerprint = "A0FF 4F26 6B80 0B86 726D  EA5B 3C23 C7BD 9945 2036";}];
+    keys = [ { fingerprint = "A0FF 4F26 6B80 0B86 726D  EA5B 3C23 C7BD 9945 2036"; } ];
   };
   avh4 = {
     email = "gruen0aermel@gmail.com";
@@ -2546,14 +2546,14 @@ List of NixOS maintainers.
     github = "aviallon";
     githubId = 7479436;
     name = "Antoine Viallon";
-    keys = [{fingerprint = "4AC4 A28D 7208 FC6F 2B51  5EA9 D126 B13A B555 E16F";}];
+    keys = [ { fingerprint = "4AC4 A28D 7208 FC6F 2B51  5EA9 D126 B13A B555 E16F"; } ];
   };
   avitex = {
     email = "theavitex@gmail.com";
     github = "avitex";
     githubId = 5110816;
     name = "avitex";
-    keys = [{fingerprint = "271E 136C 178E 06FA EA4E  B854 8B36 6C44 3CAB E942";}];
+    keys = [ { fingerprint = "271E 136C 178E 06FA EA4E  B854 8B36 6C44 3CAB E942"; } ];
   };
   avnik = {
     email = "avn@avnik.info";
@@ -2620,7 +2620,7 @@ List of NixOS maintainers.
     matrix = "@azahi:azahi.cc";
     github = "azahi";
     githubId = 22211000;
-    keys = [{fingerprint = "2688 0377 C31D 9E81 9BDF  83A8 C8C6 BDDB 3847 F72B";}];
+    keys = [ { fingerprint = "2688 0377 C31D 9E81 9BDF  83A8 C8C6 BDDB 3847 F72B"; } ];
   };
   azazak123 = {
     email = "azazaka2002@gmail.com";
@@ -2652,14 +2652,14 @@ List of NixOS maintainers.
     github = "B4dM4n";
     githubId = 448169;
     name = "Fabian Möller";
-    keys = [{fingerprint = "6309 E212 29D4 DA30 AF24  BDED 754B 5C09 63C4 2C50";}];
+    keys = [ { fingerprint = "6309 E212 29D4 DA30 AF24  BDED 754B 5C09 63C4 2C50"; } ];
   };
   babbaj = {
     name = "babbaj";
     email = "babbaj45@gmail.com";
     github = "babbaj";
     githubId = 12820770;
-    keys = [{fingerprint = "6FBC A462 4EAF C69C A7C4  98C1 F044 3098 48A0 7CAC";}];
+    keys = [ { fingerprint = "6FBC A462 4EAF C69C A7C4  98C1 F044 3098 48A0 7CAC"; } ];
   };
   babeuh = {
     name = "Raphael Le Goaller";
@@ -2686,7 +2686,7 @@ List of NixOS maintainers.
     matrix = "@badele:matrix.org";
     github = "badele";
     githubId = 2806307;
-    keys = [{fingerprint = "00F4 21C4 C537 7BA3 9820 E13F 6B95 E13D E469 CC5D";}];
+    keys = [ { fingerprint = "00F4 21C4 C537 7BA3 9820 E13F 6B95 E13D E469 CC5D"; } ];
   };
   badmutex = {
     email = "github@badi.sh";
@@ -2812,7 +2812,7 @@ List of NixOS maintainers.
     github = "wandersoncferreira";
     githubId = 17708295;
     name = "Wanderson Ferreira";
-    keys = [{fingerprint = "A3E1 C409 B705 50B3 BF41  492B 5684 0A61 4DBE 37AE";}];
+    keys = [ { fingerprint = "A3E1 C409 B705 50B3 BF41  492B 5684 0A61 4DBE 37AE"; } ];
   };
   bashsu = {
     name = "Joeal Subash";
@@ -2826,14 +2826,14 @@ List of NixOS maintainers.
     matrix = "@bastaynav:matrix.org";
     github = "bastaynav";
     githubId = 6987136;
-    keys = [{fingerprint = "2C6D 37D4 6AA1 DCDA BE8D  F346 43E2 CF4C 01B9 4940";}];
+    keys = [ { fingerprint = "2C6D 37D4 6AA1 DCDA BE8D  F346 43E2 CF4C 01B9 4940"; } ];
   };
   BastianAsmussen = {
     name = "Bastian Asmussen";
     email = "bastian@asmussen.tech";
     github = "BastianAsmussen";
     githubId = 76102128;
-    keys = [{fingerprint = "3B11 7469 0893 85E7 16C2  7CD9 0FE5 A355 DBC9 2568";}];
+    keys = [ { fingerprint = "3B11 7469 0893 85E7 16C2  7CD9 0FE5 A355 DBC9 2568"; } ];
   };
   basvandijk = {
     email = "v.dijk.bas@gmail.com";
@@ -2865,7 +2865,7 @@ List of NixOS maintainers.
     matrix = "@baukexyz:matrix.org";
     github = "Bauke";
     githubId = 19501722;
-    keys = [{fingerprint = "C593 27B5 9D0F 2622 23F6  1D03 C1C0 F299 52BC F558";}];
+    keys = [ { fingerprint = "C593 27B5 9D0F 2622 23F6  1D03 C1C0 F299 52BC F558"; } ];
   };
   bb2020 = {
     github = "bb2020";
@@ -3000,21 +3000,21 @@ List of NixOS maintainers.
     email = "blcknc@pm.me";
     github = "bellackn";
     githubId = 32039602;
-    keys = [{fingerprint = "2B46 58FF 887A 8366 F88B  BE92 CF83 0BB3 B973 9A6A";}];
+    keys = [ { fingerprint = "2B46 58FF 887A 8366 F88B  BE92 CF83 0BB3 B973 9A6A"; } ];
   };
   ben9986 = {
     name = "Ben Carmichael";
     email = "ben9986.unvmn@passinbox.com";
     github = "Ben9986";
     githubId = 38633150;
-    keys = [{fingerprint = "03C7 A587 74B3 F0E8 CE1F  4F8E ABBC DD77 69BC D3B0";}];
+    keys = [ { fingerprint = "03C7 A587 74B3 F0E8 CE1F  4F8E ABBC DD77 69BC D3B0"; } ];
   };
   benaryorg = {
     name = "benaryorg";
     email = "binary@benary.org";
     github = "benaryorg";
     githubId = 6145260;
-    keys = [{fingerprint = "804B 6CB8 AED5 61D9 3DAD  4DC5 E2F2 2C5E DF20 119D";}];
+    keys = [ { fingerprint = "804B 6CB8 AED5 61D9 3DAD  4DC5 E2F2 2C5E DF20 119D"; } ];
   };
   benchand = {
     name = "Ben Chand";
@@ -3034,14 +3034,14 @@ List of NixOS maintainers.
     email = "b.broich@posteo.de";
     github = "BenediktBroich";
     githubId = 32903896;
-    keys = [{fingerprint = "CB5C 7B3C 3E6F 2A59 A583  A90A 8A60 0376 7BE9 5976";}];
+    keys = [ { fingerprint = "CB5C 7B3C 3E6F 2A59 A583  A90A 8A60 0376 7BE9 5976"; } ];
   };
   benesim = {
     name = "Benjamin Isbarn";
     email = "benjamin.isbarn@gmail.com";
     github = "BeneSim";
     githubId = 29384538;
-    keys = [{fingerprint = "D35E C9CE E631 638F F1D8  B401 6F0E 410D C3EE D02";}];
+    keys = [ { fingerprint = "D35E C9CE E631 638F F1D8  B401 6F0E 410D C3EE D02"; } ];
   };
   bengsparks = {
     email = "benjamin.sparks@protonmail.com";
@@ -3060,7 +3060,7 @@ List of NixOS maintainers.
     email = "benjaminedwardwebb@gmail.com";
     github = "benjaminedwardwebb";
     githubId = 7118777;
-    keys = [{fingerprint = "E9A3 7864 2165 28CE 507C  CA82 72EA BF75 C331 CD25";}];
+    keys = [ { fingerprint = "E9A3 7864 2165 28CE 507C  CA82 72EA BF75 C331 CD25"; } ];
   };
   benkuhn = {
     email = "ben@ben-kuhn.com";
@@ -3073,7 +3073,7 @@ List of NixOS maintainers.
     github = "benlemasurier";
     githubId = 47993;
     name = "Ben LeMasurier";
-    keys = [{fingerprint = "0FD4 7407 EFD4 8FD8 8BF5  87B3 248D 430A E8E7 4189";}];
+    keys = [ { fingerprint = "0FD4 7407 EFD4 8FD8 8BF5  87B3 248D 430A E8E7 4189"; } ];
   };
   benley = {
     email = "benley@gmail.com";
@@ -3123,7 +3123,7 @@ List of NixOS maintainers.
     email = "nicolas@normie.dev";
     github = "berbiche";
     githubId = 20448408;
-    keys = [{fingerprint = "D446 E58D 87A0 31C7 EC15  88D7 B461 2924 45C6 E696";}];
+    keys = [ { fingerprint = "D446 E58D 87A0 31C7 EC15  88D7 B461 2924 45C6 E696"; } ];
   };
   berce = {
     email = "bert.moens@gmail.com";
@@ -3154,7 +3154,7 @@ List of NixOS maintainers.
     email = "eric.berquist@gmail.com";
     github = "berquist";
     githubId = 727571;
-    keys = [{fingerprint = "AAD4 3B70 A504 9675 CFC8  B101 BAFD 205D 5FA2 B329";}];
+    keys = [ { fingerprint = "AAD4 3B70 A504 9675 CFC8  B101 BAFD 205D 5FA2 B329"; } ];
   };
   berrij = {
     email = "jonathan@berrisch.biz";
@@ -3162,7 +3162,7 @@ List of NixOS maintainers.
     name = "Jonathan Berrisch";
     github = "BerriJ";
     githubId = 37799358;
-    keys = [{fingerprint = "42 B6 CC90 6 A91 EA4F 8 A7E 315 B 30 DC 5398 152 C 5310";}];
+    keys = [ { fingerprint = "42 B6 CC90 6 A91 EA4F 8 A7E 315 B 30 DC 5398 152 C 5310"; } ];
   };
   berryp = {
     email = "berryphillips@gmail.com";
@@ -3175,7 +3175,7 @@ List of NixOS maintainers.
     email = "berto.f@protonmail.com";
     github = "bertof";
     githubId = 9915675;
-    keys = [{fingerprint = "17C5 1EF9 C0FE 2EB2 FE56  BB53 FE98 AE5E C52B 1056";}];
+    keys = [ { fingerprint = "17C5 1EF9 C0FE 2EB2 FE56  BB53 FE98 AE5E C52B 1056"; } ];
   };
   betaboon = {
     email = "betaboon@0x80.ninja";
@@ -3188,7 +3188,7 @@ List of NixOS maintainers.
     email = "nixpkgs@beviu.com";
     github = "beviu";
     githubId = 56923875;
-    keys = [{fingerprint = "30D6 A755 E3C3 5797 CBBB  05B6 CD20 2E66 5CAD 7D06";}];
+    keys = [ { fingerprint = "30D6 A755 E3C3 5797 CBBB  05B6 CD20 2E66 5CAD 7D06"; } ];
   };
   bew = {
     email = "benoit.dechezelles@gmail.com";
@@ -3267,7 +3267,7 @@ List of NixOS maintainers.
     github = "Binary-Eater";
     githubId = 10691440;
     name = "Rahul Rameshbabu";
-    keys = [{fingerprint = "678A 8DF1 D9F2 B51B 7110  BE53 FF24 7B3E 5411 387B";}];
+    keys = [ { fingerprint = "678A 8DF1 D9F2 B51B 7110  BE53 FF24 7B3E 5411 387B"; } ];
   };
   binarycat = {
     email = "binarycat@envs.net";
@@ -3339,7 +3339,7 @@ List of NixOS maintainers.
     email = "blankparticle@gmail.com";
     github = "BlankParticle";
     githubId = 130567419;
-    keys = [{fingerprint = "1757 64C3 7065 AA8D 614D  41C9 0ACE 126D 7B35 9261";}];
+    keys = [ { fingerprint = "1757 64C3 7065 AA8D 614D  41C9 0ACE 126D 7B35 9261"; } ];
   };
   blanky0230 = {
     email = "blanky0230@gmail.com";
@@ -3353,7 +3353,7 @@ List of NixOS maintainers.
     name = "Brian Lee";
     github = "bleetube";
     githubId = 77934086;
-    keys = [{fingerprint = "4CA3 48F6 8FE1 1777 8EDA 3860 B9A2 C1B0 25EC 2C55";}];
+    keys = [ { fingerprint = "4CA3 48F6 8FE1 1777 8EDA 3860 B9A2 C1B0 25EC 2C55"; } ];
   };
   blenderfreaky = {
     name = "blenderfreaky";
@@ -3500,7 +3500,7 @@ List of NixOS maintainers.
     matrix = "@bonus:bonusplay.pl";
     github = "BonusPlay";
     githubId = 8405359;
-    keys = [{fingerprint = "8279 6487 A4CA 2A28 E8B3  3CD6 C7F9 9743 6A20 4683";}];
+    keys = [ { fingerprint = "8279 6487 A4CA 2A28 E8B3  3CD6 C7F9 9743 6A20 4683"; } ];
   };
   booklearner = {
     name = "booklearner";
@@ -3508,7 +3508,7 @@ List of NixOS maintainers.
     matrix = "@booklearner:matrix.org";
     github = "booklearner";
     githubId = 103979114;
-    keys = [{fingerprint = "17C7 95D4 871C 2F87 83C8  053D 0C61 C4E5 907F 76C8";}];
+    keys = [ { fingerprint = "17C7 95D4 871C 2F87 83C8  053D 0C61 C4E5 907F 76C8"; } ];
   };
   booniepepper = {
     name = "J.R. Hill";
@@ -3577,14 +3577,14 @@ List of NixOS maintainers.
     matrix = "@soispha:vhack.eu";
     github = "bpeetz";
     githubId = 140968250;
-    keys = [{fingerprint = "8321 ED3A 8DB9 99A5 1F3B  F80F F268 2914 EA42 DE26";}];
+    keys = [ { fingerprint = "8321 ED3A 8DB9 99A5 1F3B  F80F F268 2914 EA42 DE26"; } ];
   };
   Br1ght0ne = {
     email = "brightone@protonmail.com";
     github = "Br1ght0ne";
     githubId = 12615679;
     name = "Oleksii Filonenko";
-    keys = [{fingerprint = "F549 3B7F 9372 5578 FDD3  D0B8 A1BC 8428 323E CFE8";}];
+    keys = [ { fingerprint = "F549 3B7F 9372 5578 FDD3  D0B8 A1BC 8428 323E CFE8"; } ];
   };
   br337 = {
     email = "brian.porumb@proton.me";
@@ -3645,7 +3645,7 @@ List of NixOS maintainers.
     github = "bretek";
     githubId = 79257746;
     name = "Joseph Madden";
-    keys = [{fingerprint = "3CF8 E983 2219 AB4B 0E19  158E 6112 1921 C9F8 117C";}];
+    keys = [ { fingerprint = "3CF8 E983 2219 AB4B 0E19  158E 6112 1921 C9F8 117C"; } ];
   };
   brettlyons = {
     email = "blyons@fastmail.com";
@@ -3670,7 +3670,7 @@ List of NixOS maintainers.
     email = "brian@linuxpenguins.xyz";
     github = "brianmay";
     githubId = 112729;
-    keys = [{fingerprint = "D636 5126 A92D B560 C627  ACED 1784 577F 811F 6EAC";}];
+    keys = [ { fingerprint = "D636 5126 A92D B560 C627  ACED 1784 577F 811F 6EAC"; } ];
   };
   brianmcgee = {
     name = "Brian McGee";
@@ -3689,7 +3689,7 @@ List of NixOS maintainers.
     email = "hello@bricked.dev";
     github = "brckd";
     githubId = 92804487;
-    keys = [{fingerprint = "58A2 81E6 2FBD 6E4E 664C  B603 7B4D 2A02 BB0E C28C";}];
+    keys = [ { fingerprint = "58A2 81E6 2FBD 6E4E 664C  B603 7B4D 2A02 BB0E C28C"; } ];
   };
   britter = {
     name = "Benedikt Ritter";
@@ -3702,7 +3702,7 @@ List of NixOS maintainers.
     github = "brhoades";
     githubId = 4763746;
     name = "Billy Rhoades";
-    keys = [{fingerprint = "BF4FCB85C69989B4ED95BF938AE74787A4B7C07E";}];
+    keys = [ { fingerprint = "BF4FCB85C69989B4ED95BF938AE74787A4B7C07E"; } ];
   };
   broke = {
     email = "broke@in-fucking.space";
@@ -3727,7 +3727,7 @@ List of NixOS maintainers.
     email = "bsc@brsvh.org";
     github = "brsvh";
     githubId = 63050399;
-    keys = [{fingerprint = "7B74 0DB9 F2AC 6D3B 226B  C530 78D7 4502 D92E 0218";}];
+    keys = [ { fingerprint = "7B74 0DB9 F2AC 6D3B 226B  C530 78D7 4502 D92E 0218"; } ];
     matrix = "@brsvh:mozilla.org";
     name = "Burgess Chang";
   };
@@ -3791,7 +3791,7 @@ List of NixOS maintainers.
     github = "Builditluc";
     githubId = 37375448;
     name = "Builditluc";
-    keys = [{fingerprint = "FF16E475723B8C1E57A6B2569374074AE2D6F20E";}];
+    keys = [ { fingerprint = "FF16E475723B8C1E57A6B2569374074AE2D6F20E"; } ];
   };
   buurro = {
     email = "marcoburro98@gmail.com";
@@ -3901,8 +3901,8 @@ List of NixOS maintainers.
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
@@ -3924,8 +3924,8 @@ List of NixOS maintainers.
     github = "cafkafk";
     githubId = 89321978;
     keys = [
-      {fingerprint = "7B9E E848 D074 AE03 7A0C  651A 8ED4 DEF7 375A 30C8";}
-      {fingerprint = "208A 2A66 8A2F CDE7 B5D3  8F64 CDDC 792F 6552 51ED";}
+      { fingerprint = "7B9E E848 D074 AE03 7A0C  651A 8ED4 DEF7 375A 30C8"; }
+      { fingerprint = "208A 2A66 8A2F CDE7 B5D3  8F64 CDDC 792F 6552 51ED"; }
     ];
   };
   cageyv = {
@@ -3934,7 +3934,7 @@ List of NixOS maintainers.
     githubId = 51059484;
     name = "Vladmir Samoylov";
     keys = [
-      {fingerprint = "8916 F727 734E 77AB 437F  A33A 19AB 76F5 CEE1 1392";}
+      { fingerprint = "8916 F727 734E 77AB 437F  A33A 19AB 76F5 CEE1 1392"; }
     ];
   };
   CaiqueFigueiredo = {
@@ -3974,8 +3974,8 @@ List of NixOS maintainers.
     githubId = 16057677;
     name = "Callum Leslie";
     keys = [
-      {fingerprint = "BC82 4BB5 1656 D144 285E  A0EC D382 C4AF EECE AA90";}
-      {fingerprint = "890B 06FB 209A 3E44 9491  C028 03B0 1F42 7831 BCFD";}
+      { fingerprint = "BC82 4BB5 1656 D144 285E  A0EC D382 C4AF EECE AA90"; }
+      { fingerprint = "890B 06FB 209A 3E44 9491  C028 03B0 1F42 7831 BCFD"; }
     ];
   };
   calvertvl = {
@@ -4020,7 +4020,7 @@ List of NixOS maintainers.
     github = "cameronraysmith";
     githubId = 420942;
     name = "Cameron Smith";
-    keys = [{fingerprint = "3F14 C258 856E 88AE E0F9  661E FF04 3B36 8811 DD1C";}];
+    keys = [ { fingerprint = "3F14 C258 856E 88AE E0F9  661E FF04 3B36 8811 DD1C"; } ];
   };
   camillemndn = {
     email = "camillemondon@free.fr";
@@ -4069,7 +4069,7 @@ List of NixOS maintainers.
     email = "kiran@ostrolenk.co.uk";
     github = "CardboardTurkey";
     githubId = 34030186;
-    keys = [{fingerprint = "8BC7 74E4 A2EC 7507 3B61  A647 0BBB 1C8B 1C36 39EE";}];
+    keys = [ { fingerprint = "8BC7 74E4 A2EC 7507 3B61  A647 0BBB 1C8B 1C36 39EE"; } ];
   };
   carloscraveiro = {
     email = "carlos.craveiro@usp.br";
@@ -4198,7 +4198,7 @@ List of NixOS maintainers.
     github = "cburstedde";
     githubId = 109908;
     name = "Carsten Burstedde";
-    keys = [{fingerprint = "1127 A432 6524 BF02 737B  544E 0704 CD9E 550A 6BCD";}];
+    keys = [ { fingerprint = "1127 A432 6524 BF02 737B  544E 0704 CD9E 550A 6BCD"; } ];
   };
   ccellado = {
     email = "annplague@gmail.com";
@@ -4304,7 +4304,7 @@ List of NixOS maintainers.
     github = "LostAttractor";
     githubId = 46527539;
     name = "ChaosAttractor";
-    keys = [{fingerprint = "A137 4415 DB7C 6439 10EA  5BF1 0FEE 4E47 5940 E125";}];
+    keys = [ { fingerprint = "A137 4415 DB7C 6439 10EA  5BF1 0FEE 4E47 5940 E125"; } ];
   };
   charain = {
     email = "charain_li@outlook.com";
@@ -4346,7 +4346,7 @@ List of NixOS maintainers.
     email = "chayleaf-nix@pavluk.org";
     github = "chayleaf";
     githubId = 9590981;
-    keys = [{fingerprint = "4314 3701 154D 9E5F 7051  7ECF 7817 1AD4 6227 E68E";}];
+    keys = [ { fingerprint = "4314 3701 154D 9E5F 7051  7ECF 7817 1AD4 6227 E68E"; } ];
     matrix = "@chayleaf:matrix.pavluk.org";
     name = "Anna Pavlyuk";
   };
@@ -4386,7 +4386,7 @@ List of NixOS maintainers.
     githubId = 20300586;
     matrix = "@sammy:cherrykitten.dev";
     name = "CherryKitten";
-    keys = [{fingerprint = "264C FA1A 194C 585D F822  F673 C01A 7CBB A617 BD5F";}];
+    keys = [ { fingerprint = "264C FA1A 194C 585D F822  F673 C01A 7CBB A617 BD5F"; } ];
   };
   cherrypiejam = {
     github = "cherrypiejam";
@@ -4409,14 +4409,14 @@ List of NixOS maintainers.
     name = "Diego Rodriguez";
     github = "Chili-Man";
     githubId = 631802;
-    keys = [{fingerprint = "099E 3F97 FA08 3D47 8C75  EBEC E0EB AD78 F019 0BD9";}];
+    keys = [ { fingerprint = "099E 3F97 FA08 3D47 8C75  EBEC E0EB AD78 F019 0BD9"; } ];
   };
   chillcicada = {
     email = "2210227279@qq.com";
     name = "chillcicada";
     github = "chillcicada";
     githubId = 116548943;
-    keys = [{fingerprint = "734C 20B3 33C4 FAB3 0BD0  743A 34C2 1231 0A99 754B";}];
+    keys = [ { fingerprint = "734C 20B3 33C4 FAB3 0BD0  743A 34C2 1231 0A99 754B"; } ];
   };
   chiroptical = {
     email = "chiroptical@gmail.com";
@@ -4534,7 +4534,7 @@ List of NixOS maintainers.
     github = "christoph-heiss";
     githubId = 7571069;
     name = "Christoph Heiss";
-    keys = [{fingerprint = "9C56 1D64 30B2 8D6B DCBC 9CEB 73D5 E7FD EE3D E49A";}];
+    keys = [ { fingerprint = "9C56 1D64 30B2 8D6B DCBC 9CEB 73D5 E7FD EE3D E49A"; } ];
   };
   christophcharles = {
     github = "christophcharles";
@@ -4563,7 +4563,7 @@ List of NixOS maintainers.
     email = "nixos@chuang.cz";
     github = "chuangzhu";
     githubId = 31200881;
-    keys = [{fingerprint = "5D03 A5E6 0754 A3E3 CA57 5037 E838 CED8 1CFF D3F9";}];
+    keys = [ { fingerprint = "5D03 A5E6 0754 A3E3 CA57 5037 E838 CED8 1CFF D3F9"; } ];
   };
   chvp = {
     email = "nixpkgs@cvpetegem.be";
@@ -4589,7 +4589,7 @@ List of NixOS maintainers.
     email = "cig0.github@gmail.com";
     github = "cig0";
     githubId = 394089;
-    keys = [{fingerprint = "1828 B459 DB9A 7EE2 03F4 7E6E AFBE ACC5 5D93 84A0";}];
+    keys = [ { fingerprint = "1828 B459 DB9A 7EE2 03F4 7E6E AFBE ACC5 5D93 84A0"; } ];
   };
   cigrainger = {
     name = "Christopher Grainger";
@@ -4625,7 +4625,7 @@ List of NixOS maintainers.
     github = "RealityAnomaly";
     githubId = 5567402;
     name = "Alex Zero";
-    keys = [{fingerprint = "A0AA 4646 B8F6 9D45 4553  5A88 A515 50ED B450 302C";}];
+    keys = [ { fingerprint = "A0AA 4646 B8F6 9D45 4553  5A88 A515 50ED B450 302C"; } ];
   };
   cizra = {
     email = "todurov+nix@gmail.com";
@@ -4686,7 +4686,7 @@ List of NixOS maintainers.
     github = "clebs";
     githubId = 1059661;
     name = "Borja Clemente";
-    keys = [{fingerprint = "C4E1 58BD FD33 3C77 B6C7  178E 2539 757E F64C 60DD";}];
+    keys = [ { fingerprint = "C4E1 58BD FD33 3C77 B6C7  178E 2539 757E F64C 60DD"; } ];
   };
   cleeyv = {
     email = "cleeyv@riseup.net";
@@ -4761,7 +4761,7 @@ List of NixOS maintainers.
     github = "cmars";
     githubId = 23741;
     name = "Casey Marshall";
-    keys = [{fingerprint = "6B78 7E5F B493 FA4F D009  5D10 6DEC 2758 ACD5 A973";}];
+    keys = [ { fingerprint = "6B78 7E5F B493 FA4F D009  5D10 6DEC 2758 ACD5 A973"; } ];
   };
   cmcdragonkai = {
     email = "roger.qiu@matrix.ai";
@@ -4816,7 +4816,7 @@ List of NixOS maintainers.
     github = "Coca162";
     githubId = 62479942;
     name = "Coca";
-    keys = [{fingerprint = "99CB 86FF 62BB 7DA4 8903  B16D 0328 2DF8 8179 AB19";}];
+    keys = [ { fingerprint = "99CB 86FF 62BB 7DA4 8903  B16D 0328 2DF8 8179 AB19"; } ];
   };
   cococolanosugar = {
     name = "George Xu";
@@ -4835,7 +4835,7 @@ List of NixOS maintainers.
     github = "code-asher";
     githubId = 45609798;
     name = "Asher";
-    keys = [{fingerprint = "6E3A FA6D 915C C2A4 D26F  C53E 7BB4 BA9C 783D 2BBC";}];
+    keys = [ { fingerprint = "6E3A FA6D 915C C2A4 D26F  C53E 7BB4 BA9C 783D 2BBC"; } ];
   };
   codebam = {
     name = "Sean Behan";
@@ -4843,7 +4843,7 @@ List of NixOS maintainers.
     matrix = "@codebam:fedora.im";
     github = "codebam";
     githubId = 6035884;
-    keys = [{fingerprint = "42CD E212 593C F2FD C723 48A8 0F6D 5021 A87F 92BA";}];
+    keys = [ { fingerprint = "42CD E212 593C F2FD C723 48A8 0F6D 5021 A87F 92BA"; } ];
   };
   codec = {
     email = "codec@fnord.cx";
@@ -4873,7 +4873,7 @@ List of NixOS maintainers.
     name = "Guy Boldon";
     github = "codifryed";
     githubId = 27779510;
-    keys = [{fingerprint = "FDF5 EF67 8CC1 FE22 1845  6A22 CF7B BB5B C756 1BD3";}];
+    keys = [ { fingerprint = "FDF5 EF67 8CC1 FE22 1845  6A22 CF7B BB5B C756 1BD3"; } ];
   };
   codsl = {
     email = "codsl@riseup.net";
@@ -4899,7 +4899,7 @@ List of NixOS maintainers.
     matrix = "@cofob:matrix.org";
     github = "cofob";
     githubId = 49928332;
-    keys = [{fingerprint = "5F3D 9D3D ECE0 8651 DE14  D29F ACAD 4265 E193 794D";}];
+    keys = [ { fingerprint = "5F3D 9D3D ECE0 8651 DE14  D29F ACAD 4265 E193 794D"; } ];
   };
   Cogitri = {
     email = "oss@cogitri.dev";
@@ -4933,7 +4933,7 @@ List of NixOS maintainers.
     matrix = "@cole-h:matrix.org";
     github = "cole-h";
     githubId = 28582702;
-    keys = [{fingerprint = "68B8 0D57 B2E5 4AC3 EC1F  49B0 B37E 0F23 7101 6A4C";}];
+    keys = [ { fingerprint = "68B8 0D57 B2E5 4AC3 EC1F  49B0 B37E 0F23 7101 6A4C"; } ];
   };
   colemickens = {
     email = "cole.mickens@gmail.com";
@@ -5065,8 +5065,8 @@ List of NixOS maintainers.
     matrix = "@corbansolo:matrix.org";
     name = "Corban Raun";
     keys = [
-      {fingerprint = "6607 0B24 8CE5 64ED 22CE  0950 A697 A56F 1F15 1189";}
-      {fingerprint = "D8CB 816A B678 A4E6 1EC7  5325 230F 4AC1 53F9 0F29";}
+      { fingerprint = "6607 0B24 8CE5 64ED 22CE  0950 A697 A56F 1F15 1189"; }
+      { fingerprint = "D8CB 816A B678 A4E6 1EC7  5325 230F 4AC1 53F9 0F29"; }
     ];
   };
   corbinwunderlich = {
@@ -5121,7 +5121,7 @@ List of NixOS maintainers.
     github = "cpu";
     githubId = 292650;
     name = "Daniel McCarney";
-    keys = [{fingerprint = "8026 D24A A966 BF9C D3CD  CB3C 08FB 2BFC 470E 75B4";}];
+    keys = [ { fingerprint = "8026 D24A A966 BF9C D3CD  CB3C 08FB 2BFC 470E 75B4"; } ];
   };
   cr0n = {
     name = "cr0n";
@@ -5182,7 +5182,7 @@ List of NixOS maintainers.
     name = "Robert Medeiros";
     github = "crimeminister";
     githubId = 29072;
-    keys = [{fingerprint = "E3BD A35E 590A 8D29 701A  9723 F448 7FA0 4BC6 44F2";}];
+    keys = [ { fingerprint = "E3BD A35E 590A 8D29 701A  9723 F448 7FA0 4BC6 44F2"; } ];
   };
   crinklywrappr = {
     email = "crinklywrappr@pm.me";
@@ -5207,7 +5207,7 @@ List of NixOS maintainers.
     name = "Jan Möller";
     github = "croissong";
     githubId = 4162215;
-    keys = [{fingerprint = "CE97 9DEE 904C 26AA 3716  78C2 96A4 38F9 EE72 572F";}];
+    keys = [ { fingerprint = "CE97 9DEE 904C 26AA 3716  78C2 96A4 38F9 EE72 572F"; } ];
   };
   crschnick = {
     email = "crschnick@xpipe.io";
@@ -5221,21 +5221,21 @@ List of NixOS maintainers.
     github = "CRTified";
     githubId = 2440581;
     name = "Carl Richard Theodor Schneider";
-    keys = [{fingerprint = "2017 E152 BB81 5C16 955C  E612 45BC C1E2 709B 1788";}];
+    keys = [ { fingerprint = "2017 E152 BB81 5C16 955C  E612 45BC C1E2 709B 1788"; } ];
   };
   cryo = {
     email = "cryo@disroot.org";
     github = "cry0ice";
     githubId = 176274027;
     name = "Cryo";
-    keys = [{fingerprint = "2CF7 F8E8 2258 5751 2591  F97F 4B12 E34A 25A9 AB35";}];
+    keys = [ { fingerprint = "2CF7 F8E8 2258 5751 2591  F97F 4B12 E34A 25A9 AB35"; } ];
   };
   Cryolitia = {
     name = "Cryolitia PukNgae";
     email = "Cryolitia@gmail.com";
     github = "Cryolitia";
     githubId = 23723294;
-    keys = [{fingerprint = "1C3C 6547 538D 7152 310C 0EEA 84DD 0C01 30A5 4DF7";}];
+    keys = [ { fingerprint = "1C3C 6547 538D 7152 310C 0EEA 84DD 0C01 30A5 4DF7"; } ];
   };
   cryptix = {
     email = "cryptix@riseup.net";
@@ -5295,7 +5295,7 @@ List of NixOS maintainers.
     github = "cust0dian";
     githubId = 119854490;
     name = "Serg Nesterov";
-    keys = [{fingerprint = "6E7D BA30 DB5D BA60 693C  3BE3 1512 F6EB 84AE CC8C";}];
+    keys = [ { fingerprint = "6E7D BA30 DB5D BA60 693C  3BE3 1512 F6EB 84AE CC8C"; } ];
   };
   cwoac = {
     email = "oliver@codersoffortune.net";
@@ -5316,7 +5316,7 @@ List of NixOS maintainers.
     github = "CyberShadow";
     githubId = 160894;
 
-    keys = [{fingerprint = "BBED 1B08 8CED 7F95 8917 FBE8 5004 F0FA D051 576D";}];
+    keys = [ { fingerprint = "BBED 1B08 8CED 7F95 8917 FBE8 5004 F0FA D051 576D"; } ];
   };
   cyewashish = {
     name = "Cyewashish";
@@ -5329,13 +5329,13 @@ List of NixOS maintainers.
     email = "cynerd@email.cz";
     github = "Cynerd";
     githubId = 3811900;
-    keys = [{fingerprint = "2B1F 70F9 5F1B 48DA 2265 A7FA A6BC 8B8C EB31 659B";}];
+    keys = [ { fingerprint = "2B1F 70F9 5F1B 48DA 2265 A7FA A6BC 8B8C EB31 659B"; } ];
   };
   cyntheticfox = {
     email = "cyntheticfox@gh0st.sh";
     github = "cyntheticfox";
     githubId = 17628961;
-    keys = [{fingerprint = "73C1 C5DF 51E7 BB92 85E9  A262 5960 278C E235 F821";}];
+    keys = [ { fingerprint = "73C1 C5DF 51E7 BB92 85E9  A262 5960 278C E235 F821"; } ];
     matrix = "@houstdav000:gh0st.ems.host";
     name = "Cynthia Fox";
   };
@@ -5351,8 +5351,8 @@ List of NixOS maintainers.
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
@@ -5378,7 +5378,7 @@ List of NixOS maintainers.
     github = "d-goldin";
     githubId = 43349662;
     name = "Dima";
-    keys = [{fingerprint = "1C4E F4FE 7F8E D8B7 1E88 CCDF BAB1 D15F B7B4 D4CE";}];
+    keys = [ { fingerprint = "1C4E F4FE 7F8E D8B7 1E88 CCDF BAB1 D15F B7B4 D4CE"; } ];
   };
   d-xo = {
     email = "hi@d-xo.org";
@@ -5427,7 +5427,7 @@ List of NixOS maintainers.
     email = "dadada@dadada.li";
     github = "dadada";
     githubId = 7216772;
-    keys = [{fingerprint = "D68C 8469 5C08 7E0F 733A  28D0 EEB8 D1CE 62C4 DFEA";}];
+    keys = [ { fingerprint = "D68C 8469 5C08 7E0F 733A  28D0 EEB8 D1CE 62C4 DFEA"; } ];
   };
   dalance = {
     email = "dalance@gmail.com";
@@ -5446,7 +5446,7 @@ List of NixOS maintainers.
     github = "DAlperin";
     githubId = 16063713;
     name = "Dov Alperin";
-    keys = [{fingerprint = "4EED 5096 B925 86FA 1101  6673 7F2C 07B9 1B52 BB61";}];
+    keys = [ { fingerprint = "4EED 5096 B925 86FA 1101  6673 7F2C 07B9 1B52 BB61"; } ];
   };
   damhiya = {
     name = "SoonWon Moon";
@@ -5496,7 +5496,7 @@ List of NixOS maintainers.
     email = "djc@djc.id.au";
     github = "danc86";
     githubId = 398575;
-    keys = [{fingerprint = "1C56 01F1 D70A B56F EABB  6BC0 26B5 AA2F DAF2 F30A";}];
+    keys = [ { fingerprint = "1C56 01F1 D70A B56F EABB  6BC0 26B5 AA2F DAF2 F30A"; } ];
   };
   dancek = {
     email = "hannu.hartikainen@gmail.com";
@@ -5613,7 +5613,7 @@ List of NixOS maintainers.
     matrix = "@danth:danth.me";
     github = "danth";
     githubId = 28959268;
-    keys = [{fingerprint = "4779 D1D5 3C97 2EAE 34A5  ED3D D8AF C4BF 0567 0F9D";}];
+    keys = [ { fingerprint = "4779 D1D5 3C97 2EAE 34A5  ED3D D8AF C4BF 0567 0F9D"; } ];
   };
   dariof4 = {
     name = "dariof4";
@@ -5651,7 +5651,7 @@ List of NixOS maintainers.
     email = "dasisdormax@mailbox.org";
     github = "dasisdormax";
     githubId = 3714905;
-    keys = [{fingerprint = "E59B A198 61B0 A9ED C1FA  3FB2 02BA 0D44 80CA 6C44";}];
+    keys = [ { fingerprint = "E59B A198 61B0 A9ED C1FA  3FB2 02BA 0D44 80CA 6C44"; } ];
     name = "Maximilian Wende";
   };
   dasj19 = {
@@ -5677,7 +5677,7 @@ List of NixOS maintainers.
     githubId = 28595242;
     name = "DataHearth";
     keys = [
-      {fingerprint = "E8F9 0B80 908E 723D 0EDF  0916 5803 CDA5 9C26 A96A";}
+      { fingerprint = "E8F9 0B80 908E 723D 0EDF  0916 5803 CDA5 9C26 A96A"; }
     ];
   };
   dav-wolff = {
@@ -5715,7 +5715,7 @@ List of NixOS maintainers.
     github = "david-r-cox";
     githubId = 4259949;
     name = "David Cox";
-    keys = [{fingerprint = "0056 A3F6 9918 1E0D 8FF0  BCDE 65BB 07FA A4D9 4634";}];
+    keys = [ { fingerprint = "0056 A3F6 9918 1E0D 8FF0  BCDE 65BB 07FA A4D9 4634"; } ];
   };
   david-sawatzke = {
     email = "d-nix@sawatzke.dev";
@@ -5759,7 +5759,7 @@ List of NixOS maintainers.
     github = "davidtwco";
     githubId = 1295100;
     name = "David Wood";
-    keys = [{fingerprint = "5B08 313C 6853 E5BF FA91  A817 0176 0B4F 9F53 F154";}];
+    keys = [ { fingerprint = "5B08 313C 6853 E5BF FA91  A817 0176 0B4F 9F53 F154"; } ];
   };
   davisrichard437 = {
     email = "davisrichard437@gmail.com";
@@ -5820,7 +5820,7 @@ List of NixOS maintainers.
     github = "dbirks";
     githubId = 7545665;
     name = "David Birks";
-    keys = [{fingerprint = "B26F 9AD8 DA20 3392 EF87  C61A BB99 9F83 D9A1 9A36";}];
+    keys = [ { fingerprint = "B26F 9AD8 DA20 3392 EF87  C61A BB99 9F83 D9A1 9A36"; } ];
   };
   dblsaiko = {
     email = "me@dblsaiko.net";
@@ -5845,7 +5845,7 @@ List of NixOS maintainers.
     github = "dbrgn";
     githubId = 105168;
     name = "Danilo B.";
-    keys = [{fingerprint = "20EE 002D 778A E197 EF7D  0D2C B993 FF98 A90C 9AB1";}];
+    keys = [ { fingerprint = "20EE 002D 778A E197 EF7D  0D2C B993 FF98 A90C 9AB1"; } ];
   };
   dbrock = {
     email = "daniel@brockman.se";
@@ -5892,7 +5892,7 @@ List of NixOS maintainers.
     email = "dearrude@tfwno.gf";
     github = "DearRude";
     githubId = 30749142;
-    keys = [{fingerprint = "4E35 F2E5 2132 D654 E815  A672 DB2C BC24 2868 6000";}];
+    keys = [ { fingerprint = "4E35 F2E5 2132 D654 E815  A672 DB2C BC24 2868 6000"; } ];
   };
   declan = {
     name = "Declan Rixon";
@@ -5904,14 +5904,14 @@ List of NixOS maintainers.
     github = "deeengan";
     githubId = 87693324;
     name = "Dee Engan";
-    keys = [{fingerprint = "9C24 79F5 F0CE 48F4 00EE  4A5B B8ED 46EB 468B F72D";}];
+    keys = [ { fingerprint = "9C24 79F5 F0CE 48F4 00EE  4A5B B8ED 46EB 468B F72D"; } ];
   };
   deejayem = {
     email = "nixpkgs.bu5hq@simplelogin.com";
     github = "deejayem";
     githubId = 2564003;
     name = "David Morgan";
-    keys = [{fingerprint = "9B43 6B14 77A8 79C2 6CDB  6604 C171 2510 02C2 00F2";}];
+    keys = [ { fingerprint = "9B43 6B14 77A8 79C2 6CDB  6604 C171 2510 02C2 00F2"; } ];
   };
   deekahy = {
     email = "Lennart.Diego.Kahn@gmail.com";
@@ -5942,7 +5942,7 @@ List of NixOS maintainers.
     matrix = "@defelo:matrix.defelo.de";
     github = "Defelo";
     githubId = 41747605;
-    keys = [{fingerprint = "6130 3BBA D7D1 BF74 EFA4  4E3B E7FE 2087 E438 0E64";}];
+    keys = [ { fingerprint = "6130 3BBA D7D1 BF74 EFA4  4E3B E7FE 2087 E438 0E64"; } ];
   };
   definfo = {
     name = "Adrien SUN";
@@ -6311,7 +6311,7 @@ List of NixOS maintainers.
     matrix = "@dtc:diogotc.com";
     github = "diogotcorreia";
     githubId = 7467891;
-    keys = [{fingerprint = "111F 91B7 5F61 99D8 985B  4C70 12CF 31FD FF17 2B77";}];
+    keys = [ { fingerprint = "111F 91B7 5F61 99D8 985B  4C70 12CF 31FD FF17 2B77"; } ];
   };
   diogox = {
     name = "Diogo Xavier";
@@ -6359,14 +6359,14 @@ List of NixOS maintainers.
     email = "hello@ditsuke.com";
     github = "ditsuke";
     githubId = 72784348;
-    keys = [{fingerprint = "8FD2 153F 4889 541A 54F1  E09E 71B6 C31C 8A5A 9D21";}];
+    keys = [ { fingerprint = "8FD2 153F 4889 541A 54F1  E09E 71B6 C31C 8A5A 9D21"; } ];
   };
   dixslyf = {
     name = "Dixon Sean Low Yan Feng";
     email = "dixonseanlow@protonmail.com";
     github = "dixslyf";
     githubId = 56017218;
-    keys = [{fingerprint = "E6F4 BFB4 8DE3 893F 68FC  A15F FF5F 4B30 A41B BAC8";}];
+    keys = [ { fingerprint = "E6F4 BFB4 8DE3 893F 68FC  A15F FF5F 4B30 A41B BAC8"; } ];
   };
   Djabx = {
     email = "alexandre@badez.eu";
@@ -6503,7 +6503,7 @@ List of NixOS maintainers.
     email = "silkmoth@protonmail.com";
     github = "asciimoth";
     githubId = 91414737;
-    keys = [{fingerprint = "7D6B AE0A A98A FDE9 3396  E721 F87E 15B8 3AA7 3087";}];
+    keys = [ { fingerprint = "7D6B AE0A A98A FDE9 3396  E721 F87E 15B8 3AA7 3087"; } ];
   };
   dominikh = {
     email = "dominik@honnef.co";
@@ -6515,19 +6515,19 @@ List of NixOS maintainers.
     github = "donovanglover";
     githubId = 2374245;
     name = "Donovan Glover";
-    keys = [{fingerprint = "EE7D 158E F9E7 660E 0C33  86B2 8FC5 F7D9 0A5D 8F4D";}];
+    keys = [ { fingerprint = "EE7D 158E F9E7 660E 0C33  86B2 8FC5 F7D9 0A5D 8F4D"; } ];
   };
   donteatoreo = {
     name = "DontEatOreo";
     github = "DontEatOreo";
     githubId = 57304299;
-    keys = [{fingerprint = "33CD 5C0A 673C C54D 661E  5E4C 0DB5 361B EEE5 30AB";}];
+    keys = [ { fingerprint = "33CD 5C0A 673C C54D 661E  5E4C 0DB5 361B EEE5 30AB"; } ];
   };
   dopplerian = {
     name = "Dopplerian";
     github = "Dopplerian";
     githubId = 53937537;
-    keys = [{fingerprint = "BBC4 C071 516B A147 8D07  F9DC D2FD E6EC 2E8C 2BF4";}];
+    keys = [ { fingerprint = "BBC4 C071 516B A147 8D07  F9DC D2FD E6EC 2E8C 2BF4"; } ];
   };
   doriath = {
     email = "tomasz.zurkowski@gmail.com";
@@ -6565,7 +6565,7 @@ List of NixOS maintainers.
     github = "dottedmag";
     githubId = 16120;
     name = "Misha Gusarov";
-    keys = [{fingerprint = "A8DF 1326 9E5D 9A38 E57C  FAC2 9D20 F650 3E33 8888";}];
+    keys = [ { fingerprint = "A8DF 1326 9E5D 9A38 E57C  FAC2 9D20 F650 3E33 8888"; } ];
   };
   dottybot = {
     name = "Scala Organization (dottybot)";
@@ -6584,7 +6584,7 @@ List of NixOS maintainers.
     github = "dpausp";
     githubId = 1965950;
     name = "Tobias Stenzel";
-    keys = [{fingerprint = "4749 0887 CF3B 85A1 6355  C671 78C7 DD40 DF23 FB16";}];
+    keys = [ { fingerprint = "4749 0887 CF3B 85A1 6355  C671 78C7 DD40 DF23 FB16"; } ];
   };
   dpc = {
     email = "dpc@dpc.pw";
@@ -6592,7 +6592,7 @@ List of NixOS maintainers.
     githubId = 9209;
     matrix = "@dpc:matrix.org";
     name = "Dawid Ciężarkiewicz";
-    keys = [{fingerprint = "0402 11D2 0830 2D71 5792 8197 86BB 1D5B 5575 7D38";}];
+    keys = [ { fingerprint = "0402 11D2 0830 2D71 5792 8197 86BB 1D5B 5575 7D38"; } ];
   };
   DPDmancul = {
     name = "Davide Peressoni";
@@ -6618,7 +6618,7 @@ List of NixOS maintainers.
     github = "dr460nf1r3";
     githubId = 12834713;
     name = "Nico Jensch";
-    keys = [{fingerprint = "D245 D484 F357 8CB1 7FD6  DA6B 67DB 29BF F3C9 6757";}];
+    keys = [ { fingerprint = "D245 D484 F357 8CB1 7FD6  DA6B 67DB 29BF F3C9 6757"; } ];
   };
   dragonginger = {
     email = "dragonginger10@gmail.com";
@@ -6684,7 +6684,7 @@ List of NixOS maintainers.
     github = "drperceptron";
     githubId = 92106371;
     name = "Dr Perceptron";
-    keys = [{fingerprint = "7E38 89D9 B1A8 B381 C8DE  A15F 95EB 6DFF 26D1 CEB0";}];
+    keys = [ { fingerprint = "7E38 89D9 B1A8 B381 C8DE  A15F 95EB 6DFF 26D1 CEB0"; } ];
   };
   DrSensor = {
     name = "Fahmi Akbar Wildana";
@@ -6699,7 +6699,7 @@ List of NixOS maintainers.
     matrix = "@drupol:matrix.org";
     github = "drupol";
     githubId = 252042;
-    keys = [{fingerprint = "85F3 72DF 4AF3 EF13 ED34  72A3 0AAF 2901 E804 0715";}];
+    keys = [ { fingerprint = "85F3 72DF 4AF3 EF13 ED34  72A3 0AAF 2901 E804 0715"; } ];
   };
   DrymarchonShaun = {
     name = "Shaun";
@@ -6718,7 +6718,7 @@ List of NixOS maintainers.
     email = "dominik.schrempf@gmail.com";
     github = "dschrempf";
     githubId = 5596239;
-    keys = [{fingerprint = "62BC E2BD 49DF ECC7 35C7  E153 875F 2BCF 163F 1B29";}];
+    keys = [ { fingerprint = "62BC E2BD 49DF ECC7 35C7  E153 875F 2BCF 163F 1B29"; } ];
   };
   dseelp = {
     name = "dsee";
@@ -6750,7 +6750,7 @@ List of NixOS maintainers.
     matrix = "@dani0854:matrix.org";
     github = "dani0854";
     githubId = 32674935;
-    keys = [{fingerprint = "E033 FE26 0E62 224B B35C  75C9 DE8B 9CED 0696 C600";}];
+    keys = [ { fingerprint = "E033 FE26 0E62 224B B35C  75C9 DE8B 9CED 0696 C600"; } ];
   };
   dsymbol = {
     name = "dsymbol";
@@ -6762,14 +6762,14 @@ List of NixOS maintainers.
     github = "dtomvan";
     githubId = 51440893;
     name = "Tom van Dijk";
-    keys = [{fingerprint = "D044 F07B 8863 B681 26BD  79FE 7A98 4C82 07AD BA51";}];
+    keys = [ { fingerprint = "D044 F07B 8863 B681 26BD  79FE 7A98 4C82 07AD BA51"; } ];
   };
   dtzWill = {
     email = "w@wdtz.org";
     github = "dtzWill";
     githubId = 817330;
     name = "Will Dietz";
-    keys = [{fingerprint = "389A 78CB CD88 5E0C 4701  DEB9 FD42 C7D0 D414 94C8";}];
+    keys = [ { fingerprint = "389A 78CB CD88 5E0C 4701  DEB9 FD42 C7D0 D414 94C8"; } ];
   };
   dudymas = {
     email = "jeremy.white@cloudposse.com";
@@ -6789,8 +6789,8 @@ List of NixOS maintainers.
     githubId = 1749762;
     name = "Mikhail Klementev";
     keys = [
-      {fingerprint = "5AC8 C9A1 68C7 9451 1A91  2295 C990 5BA7 2B5E 02BB";}
-      {fingerprint = "5DD7 C6F6 0630 F08E DAE7  4711 1525 585D 1B43 C62A";}
+      { fingerprint = "5AC8 C9A1 68C7 9451 1A91  2295 C990 5BA7 2B5E 02BB"; }
+      { fingerprint = "5DD7 C6F6 0630 F08E DAE7  4711 1525 585D 1B43 C62A"; }
     ];
   };
   dunxen = {
@@ -6799,14 +6799,14 @@ List of NixOS maintainers.
     github = "dunxen";
     githubId = 3072149;
     name = "Duncan Dean";
-    keys = [{fingerprint = "9484 44FC E03B 05BA 5AB0  591E C37B 1C1D 44C7 86EE";}];
+    keys = [ { fingerprint = "9484 44FC E03B 05BA 5AB0  591E C37B 1C1D 44C7 86EE"; } ];
   };
   DutchGerman = {
     name = "Stefan Visser";
     email = "stefan.visser@apm-ecampus.de";
     github = "DutchGerman";
     githubId = 60694691;
-    keys = [{fingerprint = "A7C9 3DC7 E891 046A 980F  2063 F222 A13B 2053 27A5";}];
+    keys = [ { fingerprint = "A7C9 3DC7 E891 046A 980F  2063 F222 A13B 2053 27A5"; } ];
   };
   dvaerum = {
     email = "nixpkgs-maintainer@varum.dk";
@@ -6893,7 +6893,7 @@ List of NixOS maintainers.
     github = "e1mo";
     githubId = 61651268;
     name = "Nina Fromm";
-    keys = [{fingerprint = "67BE E563 43B6 420D 550E  DF2A 6D61 7FD0 A85B AADA";}];
+    keys = [ { fingerprint = "67BE E563 43B6 420D 550E  DF2A 6D61 7FD0 A85B AADA"; } ];
   };
   eadwu = {
     email = "edmund.wu@protonmail.com";
@@ -6936,7 +6936,7 @@ List of NixOS maintainers.
     github = "ebbertd";
     githubId = 20522234;
     name = "Daniel Ebbert";
-    keys = [{fingerprint = "E765 FCA3 D9BF 7FDB 856E  AD73 47BC 1559 27CB B9C7";}];
+    keys = [ { fingerprint = "E765 FCA3 D9BF 7FDB 856E  AD73 47BC 1559 27CB B9C7"; } ];
   };
   ebzzry = {
     email = "ebzzry@ebzzry.io";
@@ -6973,7 +6973,7 @@ List of NixOS maintainers.
     github = "eddsteel";
     githubId = 206872;
     name = "Edd Steel";
-    keys = [{fingerprint = "1BE8 48D7 6C7C 4C51 349D  DDCC 3362 0159 D403 85A0";}];
+    keys = [ { fingerprint = "1BE8 48D7 6C7C 4C51 349D  DDCC 3362 0159 D403 85A0"; } ];
   };
   edef = {
     email = "edef@edef.eu";
@@ -6999,7 +6999,7 @@ List of NixOS maintainers.
     matrix = "@edgar.vincent:matrix.org";
     github = "edgar-vincent";
     githubId = 63352906;
-    keys = [{fingerprint = "922F CA48 5FDB 20B1 ED1B  A61F 284D 11D3 33C4 D21B";}];
+    keys = [ { fingerprint = "922F CA48 5FDB 20B1 ED1B  A61F 284D 11D3 33C4 D21B"; } ];
   };
   edlimerkaj = {
     name = "Edli Merkaj";
@@ -7018,7 +7018,7 @@ List of NixOS maintainers.
     email = "ericdrex@gmail.com";
     github = "edrex";
     githubId = 14615;
-    keys = [{fingerprint = "AC47 2CCC 9867 4644 A9CF  EB28 1C5C 1ED0 9F66 6824";}];
+    keys = [ { fingerprint = "AC47 2CCC 9867 4644 A9CF  EB28 1C5C 1ED0 9F66 6824"; } ];
     matrix = "@edrex:matrix.org";
     name = "Eric Drechsel";
   };
@@ -7208,7 +7208,7 @@ List of NixOS maintainers.
     email = "fedi.jamoussi@protonmail.ch";
     github = "eljamm";
     githubId = 83901271;
-    keys = [{fingerprint = "FF59 E027 4EE2 E792 512B  BDC8 7630 FDF7 C8FB 1F3F";}];
+    keys = [ { fingerprint = "FF59 E027 4EE2 E792 512B  BDC8 7630 FDF7 C8FB 1F3F"; } ];
   };
   elkowar = {
     email = "thereal.elkowar@gmail.com";
@@ -7316,7 +7316,7 @@ List of NixOS maintainers.
     github = "emiliaaah";
     githubId = 55017867;
     name = "Emilia";
-    keys = [{fingerprint = "F772 3569 4B43 B599 73C2  A931 1EFB E941 B89B B810";}];
+    keys = [ { fingerprint = "F772 3569 4B43 B599 73C2  A931 1EFB E941 B89B B810"; } ];
   };
   emilioziniades = {
     email = "emilioziniades@protonmail.com";
@@ -7428,7 +7428,7 @@ List of NixOS maintainers.
     email = "eownerdead@disroot.org";
     github = "eownerdead";
     githubId = 141208772;
-    keys = [{fingerprint = "4715 17D6 2495 A273 4DDB  5661 009E 5630 5CA5 4D63";}];
+    keys = [ { fingerprint = "4715 17D6 2495 A273 4DDB  5661 009E 5630 5CA5 4D63"; } ];
   };
   eperuffo = {
     email = "info@emanueleperuffo.com";
@@ -7459,14 +7459,14 @@ List of NixOS maintainers.
     github = "O8888";
     githubId = 51725284;
     name = "ercao";
-    keys = [{fingerprint = "F3B0 36F7 B0CB 0964 3C12  D3C7 FFAB D125 7ECF 0889";}];
+    keys = [ { fingerprint = "F3B0 36F7 B0CB 0964 3C12  D3C7 FFAB D125 7ECF 0889"; } ];
   };
   erdnaxe = {
     email = "erdnaxe@crans.org";
     github = "erdnaxe";
     githubId = 2663216;
     name = "Alexandre Iooss";
-    keys = [{fingerprint = "2D37 1AD2 7E2B BC77 97E1  B759 6C79 278F 3FCD CC02";}];
+    keys = [ { fingerprint = "2D37 1AD2 7E2B BC77 97E1  B759 6C79 278F 3FCD CC02"; } ];
   };
   ereslibre = {
     email = "ereslibre@ereslibre.es";
@@ -7506,7 +7506,7 @@ List of NixOS maintainers.
     github = "erictapen";
     githubId = 11532355;
     name = "Kerstin Humm";
-    keys = [{fingerprint = "F178 B4B4 6165 6D1B 7C15  B55D 4029 3358 C7B9 326B";}];
+    keys = [ { fingerprint = "F178 B4B4 6165 6D1B 7C15  B55D 4029 3358 C7B9 326B"; } ];
   };
   ericthemagician = {
     email = "eric@ericyen.com";
@@ -7539,7 +7539,7 @@ List of NixOS maintainers.
     email = "erikeah@protonmail.com";
     github = "erikeah";
     githubId = 11900869;
-    keys = [{fingerprint = "4142 0380 C7F8 BCDA CC9E  7ABA 0FF3 076B 71F2 5DEF";}];
+    keys = [ { fingerprint = "4142 0380 C7F8 BCDA CC9E  7ABA 0FF3 076B 71F2 5DEF"; } ];
     name = "Erik Alonso";
   };
   erikryb = {
@@ -7557,7 +7557,7 @@ List of NixOS maintainers.
   erooke = {
     email = "ethan@roo.ke";
     name = "Ethan Rooke";
-    keys = [{fingerprint = "B66B EB9F 6111 E44B 7588  8240 B287 4A77 049A 5923";}];
+    keys = [ { fingerprint = "B66B EB9F 6111 E44B 7588  8240 B287 4A77 049A 5923"; } ];
     github = "erooke";
     githubId = 46689793;
     matrix = "@ethan:roo.ke";
@@ -7606,7 +7606,7 @@ List of NixOS maintainers.
     email = "esrh@esrh.me";
     github = "eshrh";
     githubId = 16175276;
-    keys = [{fingerprint = "E4CE B0F0 B2EC 09A3 9678  F294 CC7A 7E3C 6CF3 1343";}];
+    keys = [ { fingerprint = "E4CE B0F0 B2EC 09A3 9678  F294 CC7A 7E3C 6CF3 1343"; } ];
   };
   EstebanMacanek = {
     name = "Esteban Macanek";
@@ -7620,8 +7620,8 @@ List of NixOS maintainers.
     githubId = 60861925;
     name = "Ethan Carter Edwards";
     keys = [
-      {fingerprint = "0E69 0F46 3457 D812 3387  C978 F93D DAFA 26EF 2458";}
-      {fingerprint = "2E51 F618 39D1 FA94 7A73  00C2 34C0 4305 D581 DBFE";}
+      { fingerprint = "0E69 0F46 3457 D812 3387  C978 F93D DAFA 26EF 2458"; }
+      { fingerprint = "2E51 F618 39D1 FA94 7A73  00C2 34C0 4305 D581 DBFE"; }
     ];
   };
   ethercrow = {
@@ -7661,7 +7661,7 @@ List of NixOS maintainers.
     github = "etu";
     githubId = 461970;
     name = "Elis Hirwing";
-    keys = [{fingerprint = "67FE 98F2 8C44 CF22 1828  E12F D57E FA62 5C9A 925F";}];
+    keys = [ { fingerprint = "67FE 98F2 8C44 CF22 1828  E12F D57E FA62 5C9A 925F"; } ];
   };
   euank = {
     email = "euank-nixpkg@euank.com";
@@ -7693,7 +7693,7 @@ List of NixOS maintainers.
     matrix = "@evalexpr:matrix.org";
     github = "evalexpr";
     githubId = 23485511;
-    keys = [{fingerprint = "8129 5B85 9C5A F703 C2F4  1E29 2D1D 402E 1776 3DD6";}];
+    keys = [ { fingerprint = "8129 5B85 9C5A F703 C2F4  1E29 2D1D 402E 1776 3DD6"; } ];
   };
   evan-goode = {
     email = "mail@evangoo.de";
@@ -7750,7 +7750,7 @@ List of NixOS maintainers.
     github = "evilbulgarian";
     githubId = 1960413;
     name = "Vladi Gergov";
-    keys = [{fingerprint = "50D5 67C5 D693 15A2 76F5  5634 3758 5F3C A9EC BFA4";}];
+    keys = [ { fingerprint = "50D5 67C5 D693 15A2 76F5  5634 3758 5F3C A9EC BFA4"; } ];
   };
   evilmav = {
     email = "elenskiy.ilya@gmail.com";
@@ -7868,7 +7868,7 @@ List of NixOS maintainers.
     name = "Fabian Affolter";
     github = "fabaff";
     githubId = 116184;
-    keys = [{fingerprint = "2F6C 930F D3C4 7E38 6AFA  4EB4 E23C D2DD 36A4 397F";}];
+    keys = [ { fingerprint = "2F6C 930F D3C4 7E38 6AFA  4EB4 E23C D2DD 36A4 397F"; } ];
   };
   fabiangd = {
     email = "fabian.g.droege@gmail.com";
@@ -7881,7 +7881,7 @@ List of NixOS maintainers.
     github = "fabianhauser";
     githubId = 368799;
     name = "Fabian Hauser";
-    keys = [{fingerprint = "50B7 11F4 3DFD 2018 DCE6  E8D0 8A52 A140 BEBF 7D2C";}];
+    keys = [ { fingerprint = "50B7 11F4 3DFD 2018 DCE6  E8D0 8A52 A140 BEBF 7D2C"; } ];
   };
   fabianhjr = {
     email = "fabianhjr@protonmail.com";
@@ -7913,7 +7913,7 @@ List of NixOS maintainers.
     github = "fangpenlin";
     githubId = 201615;
     name = "Fang-Pen Lin";
-    keys = [{fingerprint = "7130 3454 A7CD 0F0A 941A  F9A3 2A26 9964 AD29 2131";}];
+    keys = [ { fingerprint = "7130 3454 A7CD 0F0A 941A  F9A3 2A26 9964 AD29 2131"; } ];
   };
   farcaller = {
     name = "Vladimir Pouzanov";
@@ -7945,7 +7945,7 @@ List of NixOS maintainers.
     github = "fauxmight";
     githubId = 53975399;
     name = "A Frederick Christensen";
-    keys = [{fingerprint = "5A49 F4F9 3EDC 21E9 B7CC  4E94 9EEF 4142 5355 8AC4";}];
+    keys = [ { fingerprint = "5A49 F4F9 3EDC 21E9 B7CC  4E94 9EEF 4142 5355 8AC4"; } ];
   };
   fazzi = {
     email = "faaris.ansari@proton.me";
@@ -8026,14 +8026,14 @@ List of NixOS maintainers.
     matrix = "@nicof2000:matrix.org";
     github = "felbinger";
     githubId = 26925347;
-    keys = [{fingerprint = "0797 D238 9769 CA1E 57B7 2ED9 2BA7 8116 87C9 0DE4";}];
+    keys = [ { fingerprint = "0797 D238 9769 CA1E 57B7 2ED9 2BA7 8116 87C9 0DE4"; } ];
   };
   felipeqq2 = {
     name = "Felipe Silva";
     email = "nixpkgs@felipeqq2.rocks";
     github = "felipeqq2";
     githubId = 71830138;
-    keys = [{fingerprint = "7391 BF2D A2C3 B2C9 BE25  ACA9 C7A7 4616 F302 5DF4";}];
+    keys = [ { fingerprint = "7391 BF2D A2C3 B2C9 BE25  ACA9 C7A7 4616 F302 5DF4"; } ];
     matrix = "@felipeqq2:pub.solar";
   };
   felixalbrigtsen = {
@@ -8078,7 +8078,7 @@ List of NixOS maintainers.
         # historical
         fingerprint = "6AB3 7A28 5420 9A41 82D9  0068 910A CB9F 6BD2 6F58";
       }
-      {fingerprint = "7E08 6842 0934 AA1D 6821  1F2A 671E 39E6 744C 807D";}
+      { fingerprint = "7E08 6842 0934 AA1D 6821  1F2A 671E 39E6 744C 807D"; }
     ];
   };
   fernsehmuell = {
@@ -8126,9 +8126,9 @@ List of NixOS maintainers.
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
   figboy9 = {
@@ -8221,7 +8221,7 @@ List of NixOS maintainers.
     github = "Flakebi";
     githubId = 6499211;
     name = "Sebastian Neubauer";
-    keys = [{fingerprint = "2F93 661D AC17 EA98 A104  F780 ECC7 55EE 583C 1672";}];
+    keys = [ { fingerprint = "2F93 661D AC17 EA98 A104  F780 ECC7 55EE 583C 1672"; } ];
   };
   Flameopathic = {
     email = "flameopathic@gmail.com";
@@ -8337,7 +8337,7 @@ List of NixOS maintainers.
     github = "fnune";
     githubId = 16181067;
     name = "Fausto Núñez Alberro";
-    keys = [{fingerprint = "668E 01D1 B129 3F42 0A0F  933A C880 6451 94A2 D562";}];
+    keys = [ { fingerprint = "668E 01D1 B129 3F42 0A0F  933A C880 6451 94A2 D562"; } ];
   };
   foo-dogsquared = {
     email = "foodogsquared@foodogsquared.one";
@@ -8345,7 +8345,7 @@ List of NixOS maintainers.
     githubId = 34962634;
     matrix = "@foodogsquared:matrix.org";
     name = "Gabriel Arazas";
-    keys = [{fingerprint = "DDD7 D0BD 602E 564B AA04  FC35 1431 0D91 4115 2B92";}];
+    keys = [ { fingerprint = "DDD7 D0BD 602E 564B AA04  FC35 1431 0D91 4115 2B92"; } ];
   };
   fooker = {
     email = "fooker@lab.sh";
@@ -8358,7 +8358,7 @@ List of NixOS maintainers.
     github = "foolnotion";
     githubId = 844222;
     name = "Bogdan Burlacu";
-    keys = [{fingerprint = "B722 6464 838F 8BDB 2BEA  C8C8 5B0E FDDF BA81 6105";}];
+    keys = [ { fingerprint = "B722 6464 838F 8BDB 2BEA  C8C8 5B0E FDDF BA81 6105"; } ];
   };
   Forden = {
     email = "forden@zuku.tech";
@@ -8389,7 +8389,7 @@ List of NixOS maintainers.
     github = "fpletz";
     githubId = 114159;
     name = "Franz Pletz";
-    keys = [{fingerprint = "8A39 615D CE78 AF08 2E23  F303 846F DED7 7926 17B4";}];
+    keys = [ { fingerprint = "8A39 615D CE78 AF08 2E23  F303 846F DED7 7926 17B4"; } ];
   };
   fps = {
     email = "mista.tapas@gmx.net";
@@ -8524,7 +8524,7 @@ List of NixOS maintainers.
     githubId = 10263813;
     name = "Dominic Shelton";
     matrix = "@frogamic:beeper.com";
-    keys = [{fingerprint = "779A 7CA8 D51C C53A 9C51  43F7 AAE0 70F0 67EC 00A5";}];
+    keys = [ { fingerprint = "779A 7CA8 D51C C53A 9C51  43F7 AAE0 70F0 67EC 00A5"; } ];
   };
   frontear = {
     name = "Ali Rizvi";
@@ -8532,7 +8532,7 @@ List of NixOS maintainers.
     matrix = "@frontear:matrix.org";
     github = "Frontear";
     githubId = 31909298;
-    keys = [{fingerprint = "6A25 DEBE 41DB 0C15 3AB5  BB34 5290 E18B 8705 1A83";}];
+    keys = [ { fingerprint = "6A25 DEBE 41DB 0C15 3AB5  BB34 5290 E18B 8705 1A83"; } ];
   };
   frontsideair = {
     email = "photonia@gmail.com";
@@ -8551,7 +8551,7 @@ List of NixOS maintainers.
     email = "luiz@lferraz.com";
     github = "Fryuni";
     githubId = 11063910;
-    keys = [{fingerprint = "2109 4B0E 560B 031E F539  62C8 2B56 8731 DB24 47EC";}];
+    keys = [ { fingerprint = "2109 4B0E 560B 031E F539  62C8 2B56 8731 DB24 47EC"; } ];
   };
   fsagbuya = {
     email = "fa@m-labs.ph";
@@ -8613,7 +8613,7 @@ List of NixOS maintainers.
     github = "funkeleinhorn";
     githubId = 103313934;
     name = "Funkeleinhorn";
-    keys = [{fingerprint = "689D 1C81 DA0D 1EB2 F029  D24E C7BE A25A 0A33 5A72";}];
+    keys = [ { fingerprint = "689D 1C81 DA0D 1EB2 F029  D24E C7BE A25A 0A33 5A72"; } ];
   };
   fusion809 = {
     email = "brentonhorne77@gmail.com";
@@ -8655,7 +8655,7 @@ List of NixOS maintainers.
     github = "fx-chun";
     githubId = 40049608;
     name = "Faye Chun";
-    keys = [{fingerprint = "ACB8 DB1F E88D A908 6332  BDB1 5A71 B010 2FD7 3FC0";}];
+    keys = [ { fingerprint = "ACB8 DB1F E88D A908 6332  BDB1 5A71 B010 2FD7 3FC0"; } ];
   };
   fxfactorial = {
     email = "edgar.factorial@gmail.com";
@@ -8699,14 +8699,14 @@ List of NixOS maintainers.
     github = "gabyx";
     githubId = 647437;
     name = "Gabriel Nützi";
-    keys = [{fingerprint = "90AE CCB9 7AD3 4CE4 3AED  9402 E969 172A B075 7EB8";}];
+    keys = [ { fingerprint = "90AE CCB9 7AD3 4CE4 3AED  9402 E969 172A B075 7EB8"; } ];
   };
   gador = {
     email = "florian.brandes@posteo.de";
     github = "gador";
     githubId = 1883533;
     name = "Florian Brandes";
-    keys = [{fingerprint = "0200 3EF8 8D2B CF2D 8F00  FFDC BBB3 E40E 5379 7FD9";}];
+    keys = [ { fingerprint = "0200 3EF8 8D2B CF2D 8F00  FFDC BBB3 E40E 5379 7FD9"; } ];
   };
   gaelj = {
     name = "Gaël James";
@@ -8720,7 +8720,7 @@ List of NixOS maintainers.
     name = "Gaël Reyrol";
     github = "gaelreyrol";
     githubId = 498465;
-    keys = [{fingerprint = "3492 D8FA ACFF 4C5F A56E  50B7 DFB9 B69A 2C42 7F61";}];
+    keys = [ { fingerprint = "3492 D8FA ACFF 4C5F A56E  50B7 DFB9 B69A 2C42 7F61"; } ];
   };
   GaetanLepage = {
     email = "gaetan@glepage.com";
@@ -8746,14 +8746,14 @@ List of NixOS maintainers.
     name = "The Galaxy";
     github = "ga1aksy";
     githubId = 148551648;
-    keys = [{fingerprint = "48CA 3873 9E9F CA8E 76A0  835A E3DE CF85 4212 E1EA";}];
+    keys = [ { fingerprint = "48CA 3873 9E9F CA8E 76A0  835A E3DE CF85 4212 E1EA"; } ];
   };
   gale-username = {
     name = "gale";
     email = "git@galewebsite.com";
     github = "gale-username";
     githubId = 168143489;
-    keys = [{fingerprint = "1234 3726 9042 01F3 CE07  59BF A3B6 1E91 5508 F702";}];
+    keys = [ { fingerprint = "1234 3726 9042 01F3 CE07  59BF A3B6 1E91 5508 F702"; } ];
   };
   galen = {
     github = "galenhuntington";
@@ -8885,7 +8885,7 @@ List of NixOS maintainers.
     email = "genericnerdyusername@proton.me";
     github = "GenericNerdyUsername";
     githubId = 111183546;
-    keys = [{fingerprint = "58CE D4BE 6B10 149E DA80  A990 2F48 6356 A4CB 30F3";}];
+    keys = [ { fingerprint = "58CE D4BE 6B10 149E DA80  A990 2F48 6356 A4CB 30F3"; } ];
   };
   genga898 = {
     email = "genga898@gmail.com";
@@ -8898,7 +8898,7 @@ List of NixOS maintainers.
     email = "geno+dev@fireorbit.de";
     github = "genofire";
     githubId = 6905586;
-    keys = [{fingerprint = "386E D1BF 848A BB4A 6B4A  3C45 FC83 907C 125B C2BC";}];
+    keys = [ { fingerprint = "386E D1BF 848A BB4A 6B4A  3C45 FC83 907C 125B C2BC"; } ];
   };
   geoffreyfrogeye = {
     name = "Geoffrey Frogeye";
@@ -8906,14 +8906,14 @@ List of NixOS maintainers.
     matrix = "@geoffrey:frogeye.fr";
     github = "GeoffreyFrogeye";
     githubId = 1685403;
-    keys = [{fingerprint = "4FBA 930D 314A 0321 5E2C  DB0A 8312 C8CA C1BA C289";}];
+    keys = [ { fingerprint = "4FBA 930D 314A 0321 5E2C  DB0A 8312 C8CA C1BA C289"; } ];
   };
   georgesalkhouri = {
     name = "Georges Alkhouri";
     email = "incense.stitch_0w@icloud.com";
     github = "GeorgesAlkhouri";
     githubId = 6077574;
-    keys = [{fingerprint = "1608 9E8D 7C59 54F2 6A7A 7BD0 8BD2 09DC C54F D339";}];
+    keys = [ { fingerprint = "1608 9E8D 7C59 54F2 6A7A 7BD0 8BD2 09DC C54F D339"; } ];
   };
   georgewhewell = {
     email = "georgerw@gmail.com";
@@ -8926,7 +8926,7 @@ List of NixOS maintainers.
     github = "georgyo";
     githubId = 19374;
     name = "George Shammas";
-    keys = [{fingerprint = "D0CF 440A A703 E0F9 73CB  A078 82BB 70D5 41AE 2DB4";}];
+    keys = [ { fingerprint = "D0CF 440A A703 E0F9 73CB  A078 82BB 70D5 41AE 2DB4"; } ];
   };
   gepbird = {
     email = "gutyina.gergo.2@gmail.com";
@@ -8934,8 +8934,8 @@ List of NixOS maintainers.
     githubId = 29818440;
     name = "Gutyina Gergő";
     keys = [
-      {fingerprint = "RoAfvqa6w1l8Vdm3W60TDXurYwJ6h03VEGD+wDNGEwc";}
-      {fingerprint = "MP2UpIRtJpbFFqyucP431H/FPCfn58UhEUTro4lXtRs";}
+      { fingerprint = "RoAfvqa6w1l8Vdm3W60TDXurYwJ6h03VEGD+wDNGEwc"; }
+      { fingerprint = "MP2UpIRtJpbFFqyucP431H/FPCfn58UhEUTro4lXtRs"; }
     ];
   };
   geraldog = {
@@ -9018,7 +9018,7 @@ List of NixOS maintainers.
     github = "ghthor";
     githubId = 160298;
     name = "Will Owens";
-    keys = [{fingerprint = "8E98 BB01 BFF8 AEA4 E303  FC4C 8074 09C9 2CE2 3033";}];
+    keys = [ { fingerprint = "8E98 BB01 BFF8 AEA4 E303  FC4C 8074 09C9 2CE2 3033"; } ];
   };
   ghuntley = {
     email = "ghuntley@ghuntley.com";
@@ -9038,14 +9038,14 @@ List of NixOS maintainers.
     githubId = 334958;
     matrix = "@giggio:matrix.org";
     name = "Giovanni Bassi";
-    keys = [{fingerprint = "275F 6749 AFD2 379D 1033  548C 1237 AB12 2E6F 4761";}];
+    keys = [ { fingerprint = "275F 6749 AFD2 379D 1033  548C 1237 AB12 2E6F 4761"; } ];
   };
   gigglesquid = {
     email = "jack.connors@protonmail.com";
     github = "GiggleSquid";
     githubId = 3685154;
     name = "Jack connors";
-    keys = [{fingerprint = "21DF 8034 B212 EDFF 9F19  9C19 F65B 7583 7ABF D019";}];
+    keys = [ { fingerprint = "21DF 8034 B212 EDFF 9F19  9C19 F65B 7583 7ABF D019"; } ];
   };
   gila = {
     email = "jeffry.molanus@gmail.com";
@@ -9146,7 +9146,7 @@ List of NixOS maintainers.
     email = "root@gws.fyi";
     github = "glittershark";
     githubId = 1481027;
-    keys = [{fingerprint = "0F11 A989 879E 8BBB FDC1  E236 44EF 5B5E 861C 09A7";}];
+    keys = [ { fingerprint = "0F11 A989 879E 8BBB FDC1  E236 44EF 5B5E 861C 09A7"; } ];
   };
   gloaming = {
     email = "ch9871@gmail.com";
@@ -9187,7 +9187,7 @@ List of NixOS maintainers.
     github = "Gobidev";
     githubId = 50576978;
     name = "Adrian Groh";
-    keys = [{fingerprint = "62BD BF30 83E9 7076 9665 B60B 3AA3 153E 98B0 D771";}];
+    keys = [ { fingerprint = "62BD BF30 83E9 7076 9665 B60B 3AA3 153E 98B0 D771"; } ];
   };
   goertzenator = {
     email = "daniel.goertzen@gmail.com";
@@ -9200,7 +9200,7 @@ List of NixOS maintainers.
     github = "GoldsteinE";
     githubId = 12019211;
     name = "Maximilian Siling";
-    keys = [{fingerprint = "0BAF 2D87 CB43 746F 6237  2D78 DE60 31AB A0BB 269A";}];
+    keys = [ { fingerprint = "0BAF 2D87 CB43 746F 6237  2D78 DE60 31AB A0BB 269A"; } ];
   };
   Golo300 = {
     email = "lanzingertm@gmail.com";
@@ -9243,21 +9243,21 @@ List of NixOS maintainers.
     email = "gauvain@govanify.com";
     github = "GovanifY";
     githubId = 6375438;
-    keys = [{fingerprint = "5214 2D39 A7CE F8FA 872B  CA7F DE62 E1E2 A614 5556";}];
+    keys = [ { fingerprint = "5214 2D39 A7CE F8FA 872B  CA7F DE62 E1E2 A614 5556"; } ];
   };
   gp2112 = {
     email = "me@guip.dev";
     github = "gp2112";
     githubId = 26512375;
     name = "Guilherme Paixão";
-    keys = [{fingerprint = "4382 7E28 86E5 C34F 38D5  7753 8C81 4D62 5FBD 99D1";}];
+    keys = [ { fingerprint = "4382 7E28 86E5 C34F 38D5  7753 8C81 4D62 5FBD 99D1"; } ];
   };
   gpanders = {
     name = "Gregory Anders";
     email = "greg@gpanders.com";
     github = "gpanders";
     githubId = 8965202;
-    keys = [{fingerprint = "B9D5 0EDF E95E ECD0 C135  00A9 56E9 3C2F B6B0 8BDB";}];
+    keys = [ { fingerprint = "B9D5 0EDF E95E ECD0 C135  00A9 56E9 3C2F B6B0 8BDB"; } ];
   };
   gpl = {
     email = "nixos-6c64ce18-bbbc-414f-8dcb-f9b6b47fe2bc@isopleth.org";
@@ -9319,14 +9319,14 @@ List of NixOS maintainers.
     github = "GRBurst";
     githubId = 4647221;
     name = "GRBurst";
-    keys = [{fingerprint = "7FC7 98AB 390E 1646 ED4D  8F1F 797F 6238 68CD 00C2";}];
+    keys = [ { fingerprint = "7FC7 98AB 390E 1646 ED4D  8F1F 797F 6238 68CD 00C2"; } ];
   };
   greaka = {
     email = "git@greaka.de";
     github = "greaka";
     githubId = 2805834;
     name = "Greaka";
-    keys = [{fingerprint = "6275 FB5C C9AC 9D85 FF9E  44C5 EE92 A5CD C367 118C";}];
+    keys = [ { fingerprint = "6275 FB5C C9AC 9D85 FF9E  44C5 EE92 A5CD C367 118C"; } ];
   };
   greg = {
     email = "greg.hellings@gmail.com";
@@ -9352,7 +9352,7 @@ List of NixOS maintainers.
     matrix = "@gregor:giesen.net";
     github = "grgi";
     githubId = 6435815;
-    keys = [{fingerprint = "0F92 602B 1860 4476 77F4  8A67 C303 16AA C10F 3EA7";}];
+    keys = [ { fingerprint = "0F92 602B 1860 4476 77F4  8A67 C303 16AA C10F 3EA7"; } ];
   };
   gridaphobe = {
     email = "eric@seidel.io";
@@ -9421,7 +9421,7 @@ List of NixOS maintainers.
     github = "Guanran928";
     githubId = 68757440;
     name = "Guanran Wang";
-    keys = [{fingerprint = "7835 BC13 4560 0660 0448  5A2C 91F9 7D9E D126 39CF";}];
+    keys = [ { fingerprint = "7835 BC13 4560 0660 0448  5A2C 91F9 7D9E D126 39CF"; } ];
   };
   guekka = {
     github = "Guekka";
@@ -9524,7 +9524,7 @@ List of NixOS maintainers.
     matrix = "@h7x4:nani.wtf";
     github = "h7x4";
     githubId = 14929991;
-    keys = [{fingerprint = "F7D3 7890 228A 9074 40E1  FD48 46B9 228E 814A 2AAC";}];
+    keys = [ { fingerprint = "F7D3 7890 228A 9074 40E1  FD48 46B9 228E 814A 2AAC"; } ];
   };
   hacker1024 = {
     name = "hacker1024";
@@ -9537,7 +9537,7 @@ List of NixOS maintainers.
     email = "hadilq.dev@gmail.com";
     github = "hadilq";
     githubId = 5190539;
-    keys = [{fingerprint = "AD3D 53CB A68A FEC0 8065  BCBB 416A D9E8 E372 C075";}];
+    keys = [ { fingerprint = "AD3D 53CB A68A FEC0 8065  BCBB 416A D9E8 E372 C075"; } ];
   };
   hagl = {
     email = "harald@glie.be";
@@ -9610,7 +9610,7 @@ List of NixOS maintainers.
     github = "HaoZeke";
     githubId = 4336207;
     name = "Rohit Goswami";
-    keys = [{fingerprint = "74B1 F67D 8E43 A94A 7554  0768 9CCC E364 02CB 49A6";}];
+    keys = [ { fingerprint = "74B1 F67D 8E43 A94A 7554  0768 9CCC E364 02CB 49A6"; } ];
   };
   happy-river = {
     email = "happyriver93@runbox.com";
@@ -9643,7 +9643,7 @@ List of NixOS maintainers.
     github = "hardselius";
     githubId = 1422583;
     name = "Martin Hardselius";
-    keys = [{fingerprint = "3F35 E4CA CBF4 2DE1 2E90  53E5 03A6 E6F7 8693 6619";}];
+    keys = [ { fingerprint = "3F35 E4CA CBF4 2DE1 2E90  53E5 03A6 E6F7 8693 6619"; } ];
   };
   harryposner = {
     email = "nixpkgs@harryposner.com";
@@ -9668,7 +9668,7 @@ List of NixOS maintainers.
     email = "haskellisierer@proton.me";
     github = "HaskellHegemonie";
     githubId = 73712423;
-    keys = [{fingerprint = "A559 0A2A 5B06 1923 3917  5F13 5622 C205 6513 577B";}];
+    keys = [ { fingerprint = "A559 0A2A 5B06 1923 3917  5F13 5622 C205 6513 577B"; } ];
   };
   haslersn = {
     email = "haslersn@fius.informatik.uni-stuttgart.de";
@@ -9688,7 +9688,7 @@ List of NixOS maintainers.
     email = "hauskens-git@disp.lease>";
     github = "hauskens";
     githubId = 79340822;
-    keys = [{fingerprint = "3582 5B85 66C8 4F36 45C7  EC42 809F 7938 9CB1 8650";}];
+    keys = [ { fingerprint = "3582 5B85 66C8 4F36 45C7  EC42 809F 7938 9CB1 8650"; } ];
   };
   havvy = {
     email = "ryan.havvy@gmail.com";
@@ -9738,7 +9738,7 @@ List of NixOS maintainers.
     email = "hdhog@hdhog.ru";
     github = "hdhog";
     githubId = 386666;
-    keys = [{fingerprint = "A25F 6321 AAB4 4151 4085  9924 952E ACB7 6703 BA63";}];
+    keys = [ { fingerprint = "A25F 6321 AAB4 4151 4085  9924 952E ACB7 6703 BA63"; } ];
   };
   hectorj = {
     email = "hector.jusforgues+nixos@gmail.com";
@@ -9908,7 +9908,7 @@ List of NixOS maintainers.
     github = "heyimnova";
     githubId = 115728866;
     name = "Nova Witterick";
-    keys = [{fingerprint = "4304 6B43 8D83 078E 3DF7  10D6 DEB0 E15C 6D2A 5A7C";}];
+    keys = [ { fingerprint = "4304 6B43 8D83 078E 3DF7  10D6 DEB0 E15C 6D2A 5A7C"; } ];
   };
   heywoodlh = {
     email = "nixpkgs@heywoodlh.io";
@@ -9957,7 +9957,7 @@ List of NixOS maintainers.
     github = "vale981";
     githubId = 4025991;
     name = "Valentin Boettcher";
-    keys = [{fingerprint = "45A9 9917 578C D629 9F5F  B5B4 C22D 4DE4 D7B3 2D19";}];
+    keys = [ { fingerprint = "45A9 9917 578C D629 9F5F  B5B4 C22D 4DE4 D7B3 2D19"; } ];
   };
   hitsmaxft = {
     name = "Bhe Hongtyu";
@@ -9976,7 +9976,7 @@ List of NixOS maintainers.
     name = "Henrik Jonsson";
     github = "hkjn";
     githubId = 287215;
-    keys = [{fingerprint = "D618 7A03 A40A 3D56 62F5  4B46 03EF BF83 9A5F DC15";}];
+    keys = [ { fingerprint = "D618 7A03 A40A 3D56 62F5  4B46 03EF BF83 9A5F DC15"; } ];
   };
   hlad = {
     email = "hlad+nix@hlad.org";
@@ -10008,7 +10008,7 @@ List of NixOS maintainers.
     email = "hello@haseebmajid.dev";
     github = "hmajid2301";
     githubId = 998807;
-    keys = [{fingerprint = "A236 785D 59F1 9076 1E9C E8EC 7828 3DB3 D233 E1F9";}];
+    keys = [ { fingerprint = "A236 785D 59F1 9076 1E9C E8EC 7828 3DB3 D233 E1F9"; } ];
   };
   hmenke = {
     name = "Henri Menke";
@@ -10016,7 +10016,7 @@ List of NixOS maintainers.
     matrix = "@hmenke:matrix.org";
     github = "hmenke";
     githubId = 1903556;
-    keys = [{fingerprint = "F1C5 760E 45B9 9A44 72E9  6BFB D65C 9AFB 4C22 4DA3";}];
+    keys = [ { fingerprint = "F1C5 760E 45B9 9A44 72E9  6BFB D65C 9AFB 4C22 4DA3"; } ];
   };
   hodapp = {
     email = "hodapp87@gmail.com";
@@ -10066,7 +10066,7 @@ List of NixOS maintainers.
     matrix = "@honnip:matrix.org";
     github = "honnip";
     githubId = 108175486;
-    keys = [{fingerprint = "E4DD 51F7 FA3F DCF1 BAF6  A72C 576E 43EF 8482 E415";}];
+    keys = [ { fingerprint = "E4DD 51F7 FA3F DCF1 BAF6  A72C 576E 43EF 8482 E415"; } ];
   };
   hoppla20 = {
     email = "privat@vincentcui.de";
@@ -10141,7 +10141,7 @@ List of NixOS maintainers.
     matrix = "@huantian:huantian.dev";
     github = "huantianad";
     githubId = 20760920;
-    keys = [{fingerprint = "731A 7A05 AD8B 3AE5 956A  C227 4A03 18E0 4E55 5DE5";}];
+    keys = [ { fingerprint = "731A 7A05 AD8B 3AE5 956A  C227 4A03 18E0 4E55 5DE5"; } ];
   };
   hubble = {
     name = "Hubble the Wolverine";
@@ -10191,7 +10191,7 @@ List of NixOS maintainers.
     github = "HugoReeves";
     githubId = 20039091;
     name = "Hugo Reeves";
-    keys = [{fingerprint = "78C2 E81C 828A 420B 269A  EBC1 49FA 39F8 A7F7 35F9";}];
+    keys = [ { fingerprint = "78C2 E81C 828A 420B 269A  EBC1 49FA 39F8 A7F7 35F9"; } ];
   };
   hulr = {
     github = "hulr";
@@ -10221,7 +10221,7 @@ List of NixOS maintainers.
     github = "huskyistaken";
     githubId = 20684258;
     name = "Luna Perego";
-    keys = [{fingerprint = "09E4 B981 9B93 5B0C 0B91  1274 0578 7332 9217 08FF";}];
+    keys = [ { fingerprint = "09E4 B981 9B93 5B0C 0B91  1274 0578 7332 9217 08FF"; } ];
   };
   hustlerone = {
     email = "nine-ball@tutanota.com";
@@ -10235,7 +10235,7 @@ List of NixOS maintainers.
     github = "Huy-Ngo";
     name = "Ngô Ngọc Đức Huy";
     githubId = 19296926;
-    keys = [{fingerprint = "DF12 23B1 A9FD C5BE 3DA5  B6F7 904A F1C7 CDF6 95C3";}];
+    keys = [ { fingerprint = "DF12 23B1 A9FD C5BE 3DA5  B6F7 904A F1C7 CDF6 95C3"; } ];
   };
   hxtmdev = {
     email = "daniel@hxtm.dev";
@@ -10260,7 +10260,7 @@ List of NixOS maintainers.
     email = "bryan@hyshka.com";
     github = "hyshka";
     githubId = 2090758;
-    keys = [{fingerprint = "24F4 1925 28C4 8797 E539  F247 DB2D 93D1 BFAA A6EA";}];
+    keys = [ { fingerprint = "24F4 1925 28C4 8797 E539  F247 DB2D 93D1 BFAA A6EA"; } ];
   };
   hyzual = {
     email = "hyzual@gmail.com";
@@ -10295,7 +10295,7 @@ List of NixOS maintainers.
     github = "iagocq";
     githubId = 18238046;
     name = "Iago Manoel Brito";
-    keys = [{fingerprint = "DF90 9D58 BEE4 E73A 1B8C  5AF3 35D3 9F9A 9A1B C8DA";}];
+    keys = [ { fingerprint = "DF90 9D58 BEE4 E73A 1B8C  5AF3 35D3 9F9A 9A1B C8DA"; } ];
   };
   iamanaws = {
     email = "nixpkgs.yjzaw@slmail.me";
@@ -10333,7 +10333,7 @@ List of NixOS maintainers.
     github = "ibizaman";
     githubId = 1044950;
     name = "Pierre Penninckx";
-    keys = [{fingerprint = "A01F 10C6 7176 B2AE 2A34  1A56 D4C5 C37E 6031 A3FE";}];
+    keys = [ { fingerprint = "A01F 10C6 7176 B2AE 2A34  1A56 D4C5 C37E 6031 A3FE"; } ];
   };
   iblech = {
     email = "iblech@speicherleck.de";
@@ -10572,7 +10572,7 @@ List of NixOS maintainers.
     github = "impl";
     githubId = 41129;
     name = "Noah Fontes";
-    keys = [{fingerprint = "F5B2 BE1B 9AAD 98FE 2916  5597 3665 FFF7 9D38 7BAA";}];
+    keys = [ { fingerprint = "F5B2 BE1B 9AAD 98FE 2916  5597 3665 FFF7 9D38 7BAA"; } ];
   };
   imrying = {
     email = "philiprying@gmail.com";
@@ -10585,7 +10585,7 @@ List of NixOS maintainers.
     github = "ImSapphire";
     githubId = 48931512;
     name = "Sapphire";
-    keys = [{fingerprint = "D303 4473 1843 D27B 5D4E  2273 6429 11AA 4025 C8CC";}];
+    keys = [ { fingerprint = "D303 4473 1843 D27B 5D4E  2273 6429 11AA 4025 C8CC"; } ];
   };
   imsick = {
     email = "lent-lather-excuse@duck.com";
@@ -10654,7 +10654,7 @@ List of NixOS maintainers.
     github = "infinisil";
     githubId = 20525370;
     name = "Silvan Mosberger";
-    keys = [{fingerprint = "6C2B 55D4 4E04 8266 6B7D  DA1A 422E 9EDA E015 7170";}];
+    keys = [ { fingerprint = "6C2B 55D4 4E04 8266 6B7D  DA1A 422E 9EDA E015 7170"; } ];
   };
   infinitivewitch = {
     name = "Infinitive Witch";
@@ -10662,7 +10662,7 @@ List of NixOS maintainers.
     matrix = "@infinitivewitch:fedora.im";
     github = "infinitivewitch";
     githubId = 128256833;
-    keys = [{fingerprint = "CF3D F4AD C7BD 1FDB A88B  E4B3 CA2D 43DA 939D 94FB";}];
+    keys = [ { fingerprint = "CF3D F4AD C7BD 1FDB A88B  E4B3 CA2D 43DA 939D 94FB"; } ];
   };
   ingenieroariel = {
     email = "ariel@nunez.co";
@@ -10681,7 +10681,7 @@ List of NixOS maintainers.
     github = "Intuinewin";
     githubId = 13691729;
     name = "Antoine Labarussias";
-    keys = [{fingerprint = "5CB5 9AA0 D180 1997 2FB3  E0EC 943A 1DE9 372E BE4E";}];
+    keys = [ { fingerprint = "5CB5 9AA0 D180 1997 2FB3  E0EC 943A 1DE9 372E BE4E"; } ];
   };
   invokes-su = {
     email = "nixpkgs-commits@deshaw.com";
@@ -10729,7 +10729,7 @@ List of NixOS maintainers.
     matrix = "@irenes:matrix.org";
     github = "IreneKnapp";
     githubId = 157678;
-    keys = [{fingerprint = "E864 BDFA AB55 36FD C905  5195 DBF2 52AF FB26 19FD";}];
+    keys = [ { fingerprint = "E864 BDFA AB55 36FD C905  5195 DBF2 52AF FB26 19FD"; } ];
   };
   ironicbadger = {
     email = "alexktz@gmail.com";
@@ -10761,7 +10761,7 @@ List of NixOS maintainers.
     email = "isgy@teiyg.com";
     github = "tgys";
     githubId = 13622947;
-    keys = [{fingerprint = "1412 816B A9FA F62F D051 1975 D3E1 B013 B463 1293";}];
+    keys = [ { fingerprint = "1412 816B A9FA F62F D051 1975 D3E1 B013 B463 1293"; } ];
   };
   istoph = {
     email = "chr@istoph.de";
@@ -10779,14 +10779,14 @@ List of NixOS maintainers.
     github = "itepastra";
     githubId = 27058689;
     email = "itepastra@gmail.com";
-    keys = [{fingerprint = "E681 4CAF 06AE B076 D55D  3E32 A16C DCBF 1472 541F";}];
+    keys = [ { fingerprint = "E681 4CAF 06AE B076 D55D  3E32 A16C DCBF 1472 541F"; } ];
   };
   itsvic-dev = {
     email = "contact@itsvic.dev";
     name = "Victor B.";
     github = "itsvic-dev";
     githubId = 17727163;
-    keys = [{fingerprint = "FBAA B86A 101B 4C5F D4F1  25D2 E93D DAC1 7E5D 6CA1";}];
+    keys = [ { fingerprint = "FBAA B86A 101B 4C5F D4F1  25D2 E93D DAC1 7E5D 6CA1"; } ];
   };
   ius = {
     email = "j.de.gram@gmail.com";
@@ -10799,7 +10799,7 @@ List of NixOS maintainers.
     name = "iv-nn";
     github = "iv-nn";
     githubId = 49885246;
-    keys = [{fingerprint = "6358 EF87 86E0 EF2F 1628  103F BAB5 F165 1C71 C9C3";}];
+    keys = [ { fingerprint = "6358 EF87 86E0 EF2F 1628  103F BAB5 F165 1C71 C9C3"; } ];
   };
   ivalery111 = {
     name = "Valery";
@@ -10842,13 +10842,13 @@ List of NixOS maintainers.
     github = "ivanbrennan";
     githubId = 1672874;
     name = "Ivan Brennan";
-    keys = [{fingerprint = "7311 2700 AB4F 4CDF C68C  F6A5 79C3 C47D C652 EA54";}];
+    keys = [ { fingerprint = "7311 2700 AB4F 4CDF C68C  F6A5 79C3 C47D C652 EA54"; } ];
   };
   ivankovnatsky = {
     github = "ivankovnatsky";
     githubId = 75213;
     name = "Ivan Kovnatsky";
-    keys = [{fingerprint = "6BD3 7248 30BD 941E 9180  C1A3 3A33 FA4C 82ED 674F";}];
+    keys = [ { fingerprint = "6BD3 7248 30BD 941E 9180  C1A3 3A33 FA4C 82ED 674F"; } ];
   };
   ivanmoreau = {
     email = "Iván Molina Rebolledo";
@@ -10969,7 +10969,7 @@ List of NixOS maintainers.
     email = "contact@ja1den.me";
     github = "ja1den";
     githubId = 49811314;
-    keys = [{fingerprint = "CC36 4CF4 32DD 443F 27FC  033C 3475 AA20 D72F 6A93";}];
+    keys = [ { fingerprint = "CC36 4CF4 32DD 443F 27FC  033C 3475 AA20 D72F 6A93"; } ];
   };
   jab = {
     name = "Joshua Bronson";
@@ -11018,7 +11018,7 @@ List of NixOS maintainers.
     email = "jacobkoziej@gmail.com";
     github = "jacobkoziej";
     githubId = 45084216;
-    keys = [{fingerprint = "1BF9 8D10 E0D0 0B41 5723  5836 4C13 3A84 E646 9228";}];
+    keys = [ { fingerprint = "1BF9 8D10 E0D0 0B41 5723  5836 4C13 3A84 E646 9228"; } ];
   };
   jaculabilis = {
     name = "Tim Van Baak";
@@ -11043,7 +11043,7 @@ List of NixOS maintainers.
     github = "jakecleary";
     githubId = 4572429;
     name = "Jake Cleary";
-    keys = [{fingerprint = "6192 E5CC 28B8 FA7E F5F3  775F 3726 5B1E 496C 92A2";}];
+    keys = [ { fingerprint = "6192 E5CC 28B8 FA7E F5F3  775F 3726 5B1E 496C 92A2"; } ];
   };
   jakedevs = {
     email = "work@jakedevs.net";
@@ -11057,7 +11057,7 @@ List of NixOS maintainers.
     matrix = "@jakehamilton:matrix.org";
     github = "jakehamilton";
     githubId = 7005773;
-    keys = [{fingerprint = "B982 0250 1720 D540 6A18  2DA8 188E 4945 E85B 2D21";}];
+    keys = [ { fingerprint = "B982 0250 1720 D540 6A18  2DA8 188E 4945 E85B 2D21"; } ];
   };
   jakeisnt = {
     name = "Jacob Chvatal";
@@ -11106,7 +11106,7 @@ List of NixOS maintainers.
     name = "jamalam";
     github = "Jamalam360";
     githubId = 56727311;
-    keys = [{fingerprint = "B1B2 2BA0 FC39 D4B4 2240  5F55 D86C D68E 8DB2 E368";}];
+    keys = [ { fingerprint = "B1B2 2BA0 FC39 D4B4 2240  5F55 D86C D68E 8DB2 E368"; } ];
   };
   james-atkins = {
     name = "James Atkins";
@@ -11118,7 +11118,7 @@ List of NixOS maintainers.
     name = "James Ward";
     github = "jamesward";
     githubId = 65043;
-    keys = [{fingerprint = "82F9 4BBD F95C 247B BD21  396B 9A0B 94DE C0FF A7EE";}];
+    keys = [ { fingerprint = "82F9 4BBD F95C 247B BD21  396B 9A0B 94DE C0FF A7EE"; } ];
   };
   jamiemagee = {
     email = "jamie.magee@gmail.com";
@@ -11291,14 +11291,14 @@ List of NixOS maintainers.
     githubId = 740022;
     matrix = "@jeff:ocjtech.us";
     name = "Jeffrey C. Ollie";
-    keys = [{fingerprint = "A8CF 5B72 ABC3 9A17 3FEA  620E 6F86 035A 6D97 044E";}];
+    keys = [ { fingerprint = "A8CF 5B72 ABC3 9A17 3FEA  620E 6F86 035A 6D97 044E"; } ];
   };
   jcouyang = {
     email = "oyanglulu@gmail.com";
     github = "jcouyang";
     githubId = 1235045;
     name = "Jichao Ouyang";
-    keys = [{fingerprint = "A506 C38D 5CC8 47D0 DF01  134A DA8B 833B 5260 4E63";}];
+    keys = [ { fingerprint = "A506 C38D 5CC8 47D0 DF01  134A DA8B 833B 5260 4E63"; } ];
   };
   jcs090218 = {
     email = "jcs090218@gmail.com";
@@ -11334,7 +11334,7 @@ List of NixOS maintainers.
     email = "jdanek@redhat.com";
     github = "jirkadanek";
     githubId = 17877663;
-    keys = [{fingerprint = "D4A6 F051 AD58 2E7C BCED  5439 6927 5CAD F15D 872E";}];
+    keys = [ { fingerprint = "D4A6 F051 AD58 2E7C BCED  5439 6927 5CAD F15D 872E"; } ];
     name = "Jiri Daněk";
   };
   jdbaldry = {
@@ -11457,7 +11457,7 @@ List of NixOS maintainers.
     github = "jervw";
     githubId = 53620688;
     name = "Jere Vuola";
-    keys = [{fingerprint = "56C2 5B5B 2075 6352 B4B0  E17E F188 3717 47DA 5895";}];
+    keys = [ { fingerprint = "56C2 5B5B 2075 6352 B4B0  E17E F188 3717 47DA 5895"; } ];
   };
   jeschli = {
     email = "jeschli@gmail.com";
@@ -11482,12 +11482,6 @@ List of NixOS maintainers.
     githubId = 30251156;
     name = "Jesse Moore";
   };
-  jethair = {
-    email = "jethair@duck.com";
-    github = "JetHair";
-    githubId = 106916147;
-    name = "JetHair";
-  };
   jethro = {
     email = "jethrokuan95@gmail.com";
     github = "jethrokuan";
@@ -11511,7 +11505,7 @@ List of NixOS maintainers.
     github = "jfchevrette";
     githubId = 3001;
     name = "Jean-Francois Chevrette";
-    keys = [{fingerprint = "B612 96A9 498E EECD D5E9  C0F0 67A0 5858 0129 0DC6";}];
+    keys = [ { fingerprint = "B612 96A9 498E EECD D5E9  C0F0 67A0 5858 0129 0DC6"; } ];
   };
   jflanglois = {
     email = "yourstruly@julienlanglois.me";
@@ -11524,7 +11518,7 @@ List of NixOS maintainers.
     email = "jeremyfleischman@gmail.com";
     github = "jfly";
     githubId = 277474;
-    keys = [{fingerprint = "F1F1 3395 8E8E 9CC4 D9FC  9647 1931 9CD8 416A 642B";}];
+    keys = [ { fingerprint = "F1F1 3395 8E8E 9CC4 D9FC  9647 1931 9CD8 416A 642B"; } ];
   };
   jfroche = {
     name = "Jean-François Roche";
@@ -11532,7 +11526,7 @@ List of NixOS maintainers.
     matrix = "@jfroche:matrix.pyxel.cloud";
     github = "jfroche";
     githubId = 207369;
-    keys = [{fingerprint = "7EB1 C02A B62B B464 6D7C  E4AE D1D0 9DE1 69EA 19A0";}];
+    keys = [ { fingerprint = "7EB1 C02A B62B B464 6D7C  E4AE D1D0 9DE1 69EA 19A0"; } ];
   };
   jfvillablanca = {
     email = "jmfv.dev@gmail.com";
@@ -11600,7 +11594,7 @@ List of NixOS maintainers.
     email = "joel@airwebreathe.org.uk";
     github = "jhol";
     githubId = 1449493;
-    keys = [{fingerprint = "08F7 2546 95DE EAEF 03DE  B0E4 D874 562D DC99 D889";}];
+    keys = [ { fingerprint = "08F7 2546 95DE EAEF 03DE  B0E4 D874 562D DC99 D889"; } ];
   };
   jhollowe = {
     email = "jhollowe@johnhollowell.com";
@@ -11696,7 +11690,7 @@ List of NixOS maintainers.
     github = "jlamur";
     githubId = 7054317;
     name = "Jules Lamur";
-    keys = [{fingerprint = "B768 6CD7 451A 650D 9C54  4204 6710 CF0C 1CBD 7762";}];
+    keys = [ { fingerprint = "B768 6CD7 451A 650D 9C54  4204 6710 CF0C 1CBD 7762"; } ];
   };
   jlbribeiro = {
     email = "nix@jlbribeiro.com";
@@ -11771,9 +11765,9 @@ List of NixOS maintainers.
     name = "João Figueira";
     keys = [
       # GitHub signing key
-      {fingerprint = "EC08 7AA3 DEAD A972 F015  6371 DC7A E56A E98E 02D7";}
+      { fingerprint = "EC08 7AA3 DEAD A972 F015  6371 DC7A E56A E98E 02D7"; }
       # Email encryption
-      {fingerprint = "816D 23F5 E672 EC58 7674  4A73 197F 9A63 2D13 9E30";}
+      { fingerprint = "816D 23F5 E672 EC58 7674  4A73 197F 9A63 2D13 9E30"; }
     ];
   };
   jmendyk = {
@@ -11852,14 +11846,14 @@ List of NixOS maintainers.
     github = "joaoymoreira";
     githubId = 151087767;
     name = "João Moreira";
-    keys = [{fingerprint = "F457 0A3A 5F89 22F8 F572  E075 EF8B F2C8 C5F4 097D";}];
+    keys = [ { fingerprint = "F457 0A3A 5F89 22F8 F572  E075 EF8B F2C8 C5F4 097D"; } ];
   };
   joaquintrinanes = {
     email = "hi@joaquint.io";
     github = "JoaquinTrinanes";
     name = "Joaquín Triñanes";
     githubId = 1385934;
-    keys = [{fingerprint = "3A13 5C15 E1D5 850D 2F90  AB25 6E14 46DD 451C 6BAF";}];
+    keys = [ { fingerprint = "3A13 5C15 E1D5 850D 2F90  AB25 6E14 46DD 451C 6BAF"; } ];
   };
   joblade = {
     email = "bladeur13@free.fr";
@@ -12010,7 +12004,7 @@ List of NixOS maintainers.
     github = "joinemm";
     githubId = 26210439;
     name = "Joonas Rautiola";
-    keys = [{fingerprint = "87EC DD30 6614 E510 5299  F0D4 090E B48A 4669 AA54";}];
+    keys = [ { fingerprint = "87EC DD30 6614 E510 5299  F0D4 090E B48A 4669 AA54"; } ];
   };
   Jojo4GH = {
     name = "Jonas Broeckmann";
@@ -12023,7 +12017,7 @@ List of NixOS maintainers.
     matrix = "@jojosch:jswc.de";
     github = "jojosch";
     githubId = 327488;
-    keys = [{fingerprint = "7249 70E6 A661 D84E 8B47  678A 0590 93B1 A278 BCD0";}];
+    keys = [ { fingerprint = "7249 70E6 A661 D84E 8B47  678A 0590 93B1 A278 BCD0"; } ];
   };
   jokatzke = {
     email = "jokatzke@fastmail.com";
@@ -12049,7 +12043,7 @@ List of NixOS maintainers.
     github = "jolars";
     githubId = 13087841;
     name = "Johan Larsson";
-    keys = [{fingerprint = "F0D6 BDE7 C7D1 6B3F 7883  73E7 2A41 C0FE DD6F F540";}];
+    keys = [ { fingerprint = "F0D6 BDE7 C7D1 6B3F 7883  73E7 2A41 C0FE DD6F F540"; } ];
   };
   jolheiser = {
     email = "nixpkgs@jolheiser.com";
@@ -12063,7 +12057,7 @@ List of NixOS maintainers.
     matrix = "@jona:matrix.jonaenz.de";
     github = "JonaEnz";
     githubId = 57130301;
-    keys = [{fingerprint = "1CC5 B67C EB9A 13A5 EDF6 F10E 0B4A 3662 FC58 9202";}];
+    keys = [ { fingerprint = "1CC5 B67C EB9A 13A5 EDF6 F10E 0B4A 3662 FC58 9202"; } ];
   };
   jonas-w = {
     email = "nixpkgs@03j.de";
@@ -12287,7 +12281,7 @@ List of NixOS maintainers.
     matrix = "@6pak:matrix.org";
     github = "js6pak";
     githubId = 35262707;
-    keys = [{fingerprint = "66D1 1EA6 571D E4F9 16B3  B8EB 3E3C D91E B1AA FB06";}];
+    keys = [ { fingerprint = "66D1 1EA6 571D E4F9 16B3  B8EB 3E3C D91E B1AA FB06"; } ];
   };
   jshcmpbll = {
     email = "me@joshuadcampbell.com";
@@ -12343,7 +12337,7 @@ List of NixOS maintainers.
     name = "Julien Coolen";
     github = "jtcoolen";
     githubId = 54635632;
-    keys = [{fingerprint = "4C68 56EE DFDA 20FB 77E8  9169 1964 2151 C218 F6F5";}];
+    keys = [ { fingerprint = "4C68 56EE DFDA 20FB 77E8  9169 1964 2151 C218 F6F5"; } ];
   };
   jthulhu = {
     name = "Adrien Mathieu";
@@ -12382,7 +12376,7 @@ List of NixOS maintainers.
     github = "jcmuller";
     matrix = "@jcmuller@beeper.com";
     name = "Juan C. Müller";
-    keys = [{fingerprint = "D78D 25D8 A1B8 2596 267F  35B8 F44E A51A 28F9 B4A7";}];
+    keys = [ { fingerprint = "D78D 25D8 A1B8 2596 267F  35B8 F44E A51A 28F9 B4A7"; } ];
   };
   juaningan = {
     email = "juaningan@gmail.com";
@@ -12421,13 +12415,13 @@ List of NixOS maintainers.
     matrix = "@julian:matrix.epiccraft-mc.de";
     github = "juli0604";
     githubId = 62934740;
-    keys = [{fingerprint = "E9C6 44C7 F6AA A865 4CB9  2723 22C8 B0CE B9AC 4AFF";}];
+    keys = [ { fingerprint = "E9C6 44C7 F6AA A865 4CB9  2723 22C8 B0CE B9AC 4AFF"; } ];
   };
   JulianFP = {
     name = "Julian Partanen";
     github = "JulianFP";
     githubId = 70963316;
-    keys = [{fingerprint = "C61D 7747 43DE EF05 4E4A  3AC1 6FE2 79EB 5C9F 3466";}];
+    keys = [ { fingerprint = "C61D 7747 43DE EF05 4E4A  3AC1 6FE2 79EB 5C9F 3466"; } ];
   };
   juliendehos = {
     email = "dehos@lisic.univ-littoral.fr";
@@ -12529,7 +12523,7 @@ List of NixOS maintainers.
     github = "jvanbruegge";
     githubId = 1529052;
     name = "Jan van Brügge";
-    keys = [{fingerprint = "3513 5CE5 77AD 711F 3825  9A99 3665 72BE 7D6C 78A2";}];
+    keys = [ { fingerprint = "3513 5CE5 77AD 711F 3825  9A99 3665 72BE 7D6C 78A2"; } ];
   };
   jwatt = {
     email = "jwatt@broken.watch";
@@ -12554,7 +12548,7 @@ List of NixOS maintainers.
     github = "jwillikers";
     githubId = 19399197;
     name = "Jordan Williams";
-    keys = [{fingerprint = "A6AB 406A F5F1 DE02 CEA3 B6F0 9FB4 2B0E 7F65 7D8C";}];
+    keys = [ { fingerprint = "A6AB 406A F5F1 DE02 CEA3 B6F0 9FB4 2B0E 7F65 7D8C"; } ];
   };
   jwygoda = {
     email = "jaroslaw@wygoda.me";
@@ -12598,14 +12592,14 @@ List of NixOS maintainers.
     github = "kachick";
     githubId = 1180335;
     name = "Kenichi Kamiya";
-    keys = [{fingerprint = "9121 5D87 20CA B405 C63F  24D2 EF6E 574D 040A E2A5";}];
+    keys = [ { fingerprint = "9121 5D87 20CA B405 C63F  24D2 EF6E 574D 040A E2A5"; } ];
   };
   kaction = {
     name = "Dmitry Bogatov";
     email = "KAction@disroot.org";
     github = "KAction";
     githubId = 44864956;
-    keys = [{fingerprint = "3F87 0A7C A7B4 3731 2F13  6083 749F D4DF A2E9 4236";}];
+    keys = [ { fingerprint = "3F87 0A7C A7B4 3731 2F13  6083 749F D4DF A2E9 4236"; } ];
   };
   kaeeraa = {
     name = "kaeeraa";
@@ -12655,7 +12649,7 @@ List of NixOS maintainers.
     email = "kamadorueda@gmail.com";
     github = "kamadorueda";
     githubId = 47480384;
-    keys = [{fingerprint = "2BE3 BAFD 793E A349 ED1F  F00F 04D0 CEAF 916A 9A40";}];
+    keys = [ { fingerprint = "2BE3 BAFD 793E A349 ED1F  F00F 04D0 CEAF 916A 9A40"; } ];
   };
   kamilchm = {
     email = "kamil.chm@gmail.com";
@@ -12668,7 +12662,7 @@ List of NixOS maintainers.
     email = "me@kamillaova.dev";
     github = "Kamillaova";
     githubId = 54859825;
-    keys = [{fingerprint = "B2D0 AA53 8DBE 60B0 0811  3FC0 2D52 5F67 791E 5834";}];
+    keys = [ { fingerprint = "B2D0 AA53 8DBE 60B0 0811  3FC0 2D52 5F67 791E 5834"; } ];
   };
   kampfschlaefer = {
     email = "arnold@arnoldarts.de";
@@ -12783,7 +12777,7 @@ List of NixOS maintainers.
     email = "git@keksgesicht.de";
     github = "Keksgesicht";
     githubId = 32649612;
-    keys = [{fingerprint = "65DF D21C 22A9 E4CD FD1A  0804 C3D7 16E7 29B3 C86A";}];
+    keys = [ { fingerprint = "65DF D21C 22A9 E4CD FD1A  0804 C3D7 16E7 29B3 C86A"; } ];
   };
   keldu = {
     email = "mail@keldu.de";
@@ -12802,7 +12796,7 @@ List of NixOS maintainers.
     github = "kennyballou";
     githubId = 2186188;
     name = "Kenny Ballou";
-    keys = [{fingerprint = "932F 3E8E 1C0F 4A98 95D7  B8B8 B0CA A28A 0295 8308";}];
+    keys = [ { fingerprint = "932F 3E8E 1C0F 4A98 95D7  B8B8 B0CA A28A 0295 8308"; } ];
   };
   kenran = {
     email = "johannes.maier@mailbox.org";
@@ -12840,7 +12834,7 @@ List of NixOS maintainers.
     github = "kevincox";
     githubId = 494012;
     name = "Kevin Cox";
-    keys = [{fingerprint = "B66B 891D D83B 0E67 7D84 FC30 9BB9 2CC1 552E 99AA";}];
+    keys = [ { fingerprint = "B66B 891D D83B 0E67 7D84 FC30 9BB9 2CC1 552E 99AA"; } ];
   };
   kevingriffin = {
     email = "me@kevin.jp";
@@ -12871,7 +12865,7 @@ List of NixOS maintainers.
     github = "kgtkr";
     githubId = 17868838;
     name = "kgtkr";
-    keys = [{fingerprint = "B30D BE93 81E0 3D5D F301 88C8 1F6E B951 9F57 3241";}];
+    keys = [ { fingerprint = "B30D BE93 81E0 3D5D F301 88C8 1F6E B951 9F57 3241"; } ];
   };
   khaneliman = {
     email = "khaneliman12@gmail.com";
@@ -12902,7 +12896,7 @@ List of NixOS maintainers.
     github = "khrj";
     githubId = 44947946;
     name = "Khushraj Rathod";
-    keys = [{fingerprint = "1988 3FD8 EA2E B4EC 0A93  1E22 B77B 2A40 E770 2F19";}];
+    keys = [ { fingerprint = "1988 3FD8 EA2E B4EC 0A93  1E22 B77B 2A40 E770 2F19"; } ];
   };
   kiara = {
     name = "kiara";
@@ -13072,7 +13066,7 @@ List of NixOS maintainers.
     github = "kittywitch";
     githubId = 67870215;
     name = "Kat Inskip";
-    keys = [{fingerprint = "9CC6 44B5 69CD A59B C874  C4C9 E8DD E3ED 1C90 F3A0";}];
+    keys = [ { fingerprint = "9CC6 44B5 69CD A59B C874  C4C9 E8DD E3ED 1C90 F3A0"; } ];
   };
   kivikakk = {
     email = "ashe@kivikakk.ee";
@@ -13127,7 +13121,7 @@ List of NixOS maintainers.
     name = "Fiona Behrens";
     github = "kloenk";
     githubId = 12898828;
-    keys = [{fingerprint = "B44A DFDF F869 A66A 3FDF  DD8B 8609 A7B5 19E5 E342";}];
+    keys = [ { fingerprint = "B44A DFDF F869 A66A 3FDF  DD8B 8609 A7B5 19E5 E342"; } ];
   };
   kmatasfp = {
     email = "el-development@protonmail.com";
@@ -13470,14 +13464,14 @@ List of NixOS maintainers.
     github = "kugland";
     githubId = 1173932;
     name = "André Kugland";
-    keys = [{fingerprint = "6A62 5E60 E3FF FCAE B3AA  50DC 1DA9 3817 80CD D833";}];
+    keys = [ { fingerprint = "6A62 5E60 E3FF FCAE B3AA  50DC 1DA9 3817 80CD D833"; } ];
   };
   kuglimon = {
     name = "Tatu Argillander";
     email = "tatu.argillander@kouralabs.com";
     github = "kuglimon";
     githubId = 629430;
-    keys = [{fingerprint = "2843 750C B1AB E256 94BE  40E2 D843 D30B 42CA 0E2D";}];
+    keys = [ { fingerprint = "2843 750C B1AB E256 94BE  40E2 D843 D30B 42CA 0E2D"; } ];
   };
   kupac = {
     github = "Kupac";
@@ -13532,7 +13526,7 @@ List of NixOS maintainers.
     matrix = "@kwaa:matrix.org";
     github = "kwaa";
     githubId = 50108258;
-    keys = [{fingerprint = "ABCB A12F 1A8E 3CCC F10B  5109 4444 7777 3333 4444";}];
+    keys = [ { fingerprint = "ABCB A12F 1A8E 3CCC F10B  5109 4444 7777 3333 4444"; } ];
   };
   kwohlfahrt = {
     email = "kai.wohlfahrt@gmail.com";
@@ -13563,7 +13557,7 @@ List of NixOS maintainers.
     github = "KyleOndy";
     githubId = 1640900;
     name = "Kyle Ondy";
-    keys = [{fingerprint = "3C79 9D26 057B 64E6 D907  B0AC DB0E 3C33 491F 91C9";}];
+    keys = [ { fingerprint = "3C79 9D26 057B 64E6 D907  B0AC DB0E 3C33 491F 91C9"; } ];
   };
   kylerisse = {
     name = "Kyle Risse";
@@ -13578,14 +13572,14 @@ List of NixOS maintainers.
     github = "kylesferrazza";
     githubId = 6677292;
 
-    keys = [{fingerprint = "5A9A 1C9B 2369 8049 3B48  CF5B 81A1 5409 4816 2372";}];
+    keys = [ { fingerprint = "5A9A 1C9B 2369 8049 3B48  CF5B 81A1 5409 4816 2372"; } ];
   };
   l-as = {
     email = "las@protonmail.ch";
     matrix = "@Las:matrix.org";
     github = "L-as";
     githubId = 22075344;
-    keys = [{fingerprint = "A093 EA17 F450 D4D1 60A0  1194 AC45 8A7D 1087 D025";}];
+    keys = [ { fingerprint = "A093 EA17 F450 D4D1 60A0  1194 AC45 8A7D 1087 D025"; } ];
     name = "Las Safin";
   };
   l0b0 = {
@@ -13630,7 +13624,7 @@ List of NixOS maintainers.
     email = "iam@lach.pw";
     github = "CertainLach";
     githubId = 6235312;
-    keys = [{fingerprint = "323C 95B5 DBF7 2D74 8570  C0B7 40B5 D694 8143 175F";}];
+    keys = [ { fingerprint = "323C 95B5 DBF7 2D74 8570  C0B7 40B5 D694 8143 175F"; } ];
     name = "Yaroslav Bolyukin";
   };
   lachrymal = {
@@ -13649,7 +13643,7 @@ List of NixOS maintainers.
     email = "joseph@lafreniere.xyz";
     github = "lafrenierejm";
     githubId = 11155300;
-    keys = [{fingerprint = "0375 DD9A EDD1 68A3 ADA3  9EBA EE23 6AA0 141E FCA3";}];
+    keys = [ { fingerprint = "0375 DD9A EDD1 68A3 ADA3  9EBA EE23 6AA0 141E FCA3"; } ];
     name = "Joseph LaFreniere";
   };
   lagoja = {
@@ -13796,14 +13790,14 @@ List of NixOS maintainers.
     name = "Lucius Hu";
     github = "lebensterben";
     githubId = 1222865;
-    keys = [{fingerprint = "80C6 77F2 ED0B E732 3835 A8D3 7E47 4E82 E29B 5A7A";}];
+    keys = [ { fingerprint = "80C6 77F2 ED0B E732 3835 A8D3 7E47 4E82 E29B 5A7A"; } ];
   };
   lecoqjacob = {
     name = "Jacob LeCoq";
     email = "lecoqjacob@gmail.com";
     githubId = 9278174;
     github = "bayou-brogrammer";
-    keys = [{fingerprint = "C505 1E8B 06AC 1776 6875  1B60 93AF DAD0 10B3 CB8D";}];
+    keys = [ { fingerprint = "C505 1E8B 06AC 1776 6875  1B60 93AF DAD0 10B3 CB8D"; } ];
   };
   ledif = {
     email = "refuse@gmail.com";
@@ -13833,7 +13827,7 @@ List of NixOS maintainers.
     github = "leifhelm";
     githubId = 31693262;
     name = "Jakob Leifhelm";
-    keys = [{fingerprint = "4A82 F68D AC07 9FFD 8BF0  89C4 6817 AA02 3810 0822";}];
+    keys = [ { fingerprint = "4A82 F68D AC07 9FFD 8BF0  89C4 6817 AA02 3810 0822"; } ];
   };
   leiserfg = {
     email = "leiserfg@gmail.com";
@@ -13847,7 +13841,7 @@ List of NixOS maintainers.
     github = "Leixb";
     githubId = 17183803;
     name = "Aleix Boné";
-    keys = [{fingerprint = "63D3 F436 EDE8 7E1F 1292  24AF FC03 5BB2 BB28 E15D";}];
+    keys = [ { fingerprint = "63D3 F436 EDE8 7E1F 1292  24AF FC03 5BB2 BB28 E15D"; } ];
   };
   lejonet = {
     email = "daniel@kuehn.se";
@@ -13870,12 +13864,12 @@ List of NixOS maintainers.
   lenny = {
     name = "Lenny.";
     matrix = "@lenny:flipdot.org";
-    keys = [{fingerprint = "6D63 2D4D 0CFE 8D53 F5FD  C7ED 738F C800 6E9E A634";}];
+    keys = [ { fingerprint = "6D63 2D4D 0CFE 8D53 F5FD  C7ED 738F C800 6E9E A634"; } ];
   };
   leo248 = {
     github = "leo248";
     githubId = 95365184;
-    keys = [{fingerprint = "81E3 418D C1A2 9687 2C4D  96DC BB1A 818F F295 26D2";}];
+    keys = [ { fingerprint = "81E3 418D C1A2 9687 2C4D  96DC BB1A 818F F295 26D2"; } ];
     name = "leo248";
   };
   leo60228 = {
@@ -13884,7 +13878,7 @@ List of NixOS maintainers.
     github = "leo60228";
     githubId = 8355305;
     name = "leo60228";
-    keys = [{fingerprint = "5BE4 98D5 1C24 2CCD C21A  4604 AC6F 4BA0 78E6 7833";}];
+    keys = [ { fingerprint = "5BE4 98D5 1C24 2CCD C21A  4604 AC6F 4BA0 78E6 7833"; } ];
   };
   leona = {
     email = "nix@leona.is";
@@ -13907,7 +13901,7 @@ List of NixOS maintainers.
   leonm1 = {
     github = "leonm1";
     githubId = 32306579;
-    keys = [{fingerprint = "C12D F14B DC9D 64E1 44C3  4D8A 755C DA4E 5923 416A";}];
+    keys = [ { fingerprint = "C12D F14B DC9D 64E1 44C3  4D8A 755C DA4E 5923 416A"; } ];
     matrix = "@mattleon:matrix.org";
     name = "Matt Leon";
   };
@@ -13959,7 +13953,7 @@ List of NixOS maintainers.
     email = "lexugeyky@outlook.com";
     github = "LEXUGE";
     githubId = 13804737;
-    keys = [{fingerprint = "7FE2 113A A08B 695A C8B8  DDE6 AE53 B4C2 E58E DD45";}];
+    keys = [ { fingerprint = "7FE2 113A A08B 695A C8B8  DDE6 AE53 B4C2 E58E DD45"; } ];
   };
   lf- = {
     name = "Jade Lovelace";
@@ -13979,12 +13973,6 @@ List of NixOS maintainers.
     github = "LogicalOverflow";
     githubId = 5919957;
   };
-  lheintzmann1 = {
-    email = "lheintzmann1@disroot.org";
-    github = "lheintzmann1";
-    githubId = 141759313;
-    name = "Lucas Heintzmann";
-  };
   lhvwb = {
     email = "nathaniel.baxter@gmail.com";
     github = "nathanielbaxter";
@@ -14020,7 +14008,7 @@ List of NixOS maintainers.
     github = "Liassica";
     githubId = 115422798;
     name = "Liassica";
-    keys = [{fingerprint = "83BE 3033 6164 B971 FA82  7036 0D34 0E59 4980 7BDD";}];
+    keys = [ { fingerprint = "83BE 3033 6164 B971 FA82  7036 0D34 0E59 4980 7BDD"; } ];
   };
   liberatys = {
     email = "liberatys@hey.com";
@@ -14096,7 +14084,7 @@ List of NixOS maintainers.
     email = "olai@olai.dev";
     github = "LilleAila";
     githubId = 67327023;
-    keys = [{fingerprint = "8185 29F9 BB4C 33F0 69BB  9782 D1AC CDCF 2B9B 9799";}];
+    keys = [ { fingerprint = "8185 29F9 BB4C 33F0 69BB  9782 D1AC CDCF 2B9B 9799"; } ];
   };
   lillycham = {
     email = "lillycat332@gmail.com";
@@ -14128,7 +14116,7 @@ List of NixOS maintainers.
     matrix = "@me:linj.tech";
     github = "jian-lin";
     githubId = 75130626;
-    keys = [{fingerprint = "80EE AAD8 43F9 3097 24B5  3D7E 27E9 7B91 E63A 7FF8";}];
+    keys = [ { fingerprint = "80EE AAD8 43F9 3097 24B5  3D7E 27E9 7B91 E63A 7FF8"; } ];
   };
   link2xt = {
     email = "link2xt@testrun.org";
@@ -14186,7 +14174,7 @@ List of NixOS maintainers.
     github = "livnev";
     githubId = 3964494;
     name = "Lev Livnev";
-    keys = [{fingerprint = "74F5 E5CC 19D3 B5CB 608F  6124 68FF 81E6 A785 0F49";}];
+    keys = [ { fingerprint = "74F5 E5CC 19D3 B5CB 608F  6124 68FF 81E6 A785 0F49"; } ];
   };
   liyangau = {
     email = "d@aufomm.com";
@@ -14229,7 +14217,7 @@ List of NixOS maintainers.
     github = "LoCrealloc";
     githubId = 64095253;
     name = "LoC";
-    keys = [{fingerprint = "DCCE F73B 209A 6024 CAE7  F926 5563 EB4A 8634 4F15";}];
+    keys = [ { fingerprint = "DCCE F73B 209A 6024 CAE7  F926 5563 EB4A 8634 4F15"; } ];
   };
   locallycompact = {
     email = "dan.firth@homotopic.tech";
@@ -14243,7 +14231,7 @@ List of NixOS maintainers.
     github = "lockejan";
     githubId = 25434434;
     name = "Jan Schmitt";
-    keys = [{fingerprint = "1763 9903 2D7C 5B82 5D5A  0EAD A2BC 3C6F 1435 1991";}];
+    keys = [ { fingerprint = "1763 9903 2D7C 5B82 5D5A  0EAD A2BC 3C6F 1435 1991"; } ];
   };
   locochoco = {
     email = "contact@locochoco.dev";
@@ -14276,7 +14264,7 @@ List of NixOS maintainers.
     github = "legendofmiracles";
     githubId = 30902201;
     name = "legendofmiracles";
-    keys = [{fingerprint = "CC50 F82C 985D 2679 0703  AF15 19B0 82B3 DEFE 5451";}];
+    keys = [ { fingerprint = "CC50 F82C 985D 2679 0703  AF15 19B0 82B3 DEFE 5451"; } ];
   };
   longer = {
     email = "michal@mieszczak.com.pl";
@@ -14308,7 +14296,7 @@ List of NixOS maintainers.
     matrix = "@lordmzte:mzte.de";
     github = "LordMZTE";
     githubId = 28735087;
-    keys = [{fingerprint = "AB47 3D70 53D2 74CA DC2C  230C B648 02DC 33A6 4FF6";}];
+    keys = [ { fingerprint = "AB47 3D70 53D2 74CA DC2C  230C B648 02DC 33A6 4FF6"; } ];
   };
   lorenz = {
     name = "Lorenz Brun";
@@ -14364,7 +14352,7 @@ List of NixOS maintainers.
     github = "lovesegfault";
     githubId = 7243783;
     name = "Bernardo Meurer";
-    keys = [{fingerprint = "F193 7596 57D5 6DA4 CCD4  786B F4C0 D53B 8D14 C246";}];
+    keys = [ { fingerprint = "F193 7596 57D5 6DA4 CCD4  786B F4C0 D53B 8D14 C246"; } ];
   };
   lowfatcomputing = {
     email = "andreas.wagner@lowfatcomputing.org";
@@ -14384,7 +14372,7 @@ List of NixOS maintainers.
     github = "loispostula";
     githubId = 1423612;
     name = "Loïs Postula";
-    keys = [{fingerprint = "0B4A E7C7 D3B7 53F5 3B3D  774C 3819 3C6A 09C3 9ED1";}];
+    keys = [ { fingerprint = "0B4A E7C7 D3B7 53F5 3B3D  774C 3819 3C6A 09C3 9ED1"; } ];
   };
   lrewega = {
     email = "lrewega@c32.ca";
@@ -14434,7 +14422,7 @@ List of NixOS maintainers.
     githubId = 153414530;
     matrix = "@ltstf1re:converser.eu";
     name = "Little Starfire";
-    keys = [{fingerprint = "FE6C C3C9 2ACF 4367 2B56  5B22 8603 2ACC 051A 873D";}];
+    keys = [ { fingerprint = "FE6C C3C9 2ACF 4367 2B56  5B22 8603 2ACC 051A 873D"; } ];
   };
   lu15w1r7h = {
     email = "lwirth2000@gmail.com";
@@ -14459,7 +14447,7 @@ List of NixOS maintainers.
     github = "lucas-deangelis";
     githubId = 55180995;
     name = "Lucas De Angelis";
-    keys = [{fingerprint = "3C8B D3AD 93BB 1F36 B8FF  30BD 8627 E5ED F74B 5BF4";}];
+    keys = [ { fingerprint = "3C8B D3AD 93BB 1F36 B8FF  30BD 8627 E5ED F74B 5BF4"; } ];
   };
   lucasbergman = {
     email = "lucas@bergmans.us";
@@ -14514,7 +14502,7 @@ List of NixOS maintainers.
     github = "ludovicopiero";
     githubId = 44255157;
     name = "Ludovico Piero";
-    keys = [{fingerprint = "72CA 4F61 46C6 0DAB 6193  4D35 3911 DD27 6CFE 779C";}];
+    keys = [ { fingerprint = "72CA 4F61 46C6 0DAB 6193  4D35 3911 DD27 6CFE 779C"; } ];
   };
   lufia = {
     email = "lufia@lufia.org";
@@ -14527,7 +14515,7 @@ List of NixOS maintainers.
     email = "luflosi@luflosi.de";
     github = "Luflosi";
     githubId = 15217907;
-    keys = [{fingerprint = "66D1 3048 2B5F 2069 81A6  6B83 6F98 7CCF 224D 20B9";}];
+    keys = [ { fingerprint = "66D1 3048 2B5F 2069 81A6  6B83 6F98 7CCF 224D 20B9"; } ];
   };
   luftmensch-luftmensch = {
     email = "valentinobocchetti59@gmail.com";
@@ -14546,7 +14534,7 @@ List of NixOS maintainers.
     github = "propet";
     githubId = 8515861;
     name = "Luis D. Aranda Sánchez";
-    keys = [{fingerprint = "AB7C 81F4 9E07 CC64 F3E7  BC25 DCAC C6F4 AAFC C04E";}];
+    keys = [ { fingerprint = "AB7C 81F4 9E07 CC64 F3E7  BC25 DCAC C6F4 AAFC C04E"; } ];
   };
   luisnquin = {
     email = "lpaandres2020@gmail.com";
@@ -14573,7 +14561,7 @@ List of NixOS maintainers.
     name = "Luiz Ribeiro";
     github = "luizribeiro";
     githubId = 112069;
-    keys = [{fingerprint = "97A0 AE5E 03F3 499B 7D7A  65C6 76A4 1432 37EF 5817";}];
+    keys = [ { fingerprint = "97A0 AE5E 03F3 499B 7D7A  65C6 76A4 1432 37EF 5817"; } ];
   };
   lukas-heiligenbrunner = {
     email = "lukas.heiligenbrunner@gmail.com";
@@ -14757,7 +14745,7 @@ List of NixOS maintainers.
     email = "umutinanerdogan@proton.me";
     github = "lzcunt";
     githubId = 40492846;
-    keys = [{fingerprint = "B766 7717 1644 5ABC DE82  94AA 4679 BF7D CC04 4783";}];
+    keys = [ { fingerprint = "B766 7717 1644 5ABC DE82  94AA 4679 BF7D CC04 4783"; } ];
     matrix = "@sananatheskenana:matrix.org";
     name = "sanana the skenana";
   };
@@ -14803,7 +14791,7 @@ List of NixOS maintainers.
     email = "max@haland.org";
     github = "mabster314";
     githubId = 5741741;
-    keys = [{fingerprint = "71EF 8F1F 0C24 8B4D 5CDC 1B47 74B3 D790 77EE 37A8";}];
+    keys = [ { fingerprint = "71EF 8F1F 0C24 8B4D 5CDC 1B47 74B3 D790 77EE 37A8"; } ];
   };
   mac-chaffee = {
     name = "Mac Chaffee";
@@ -14815,7 +14803,7 @@ List of NixOS maintainers.
     name = "Ian Macalinao";
     github = "macalinao";
     githubId = 401263;
-    keys = [{fingerprint = "1147 43F1 E707 6F3E 6F4B  2C96 B9A8 B592 F126 F8E8";}];
+    keys = [ { fingerprint = "1147 43F1 E707 6F3E 6F4B  2C96 B9A8 B592 F126 F8E8"; } ];
   };
   macronova = {
     name = "Sicheng Pan";
@@ -14823,7 +14811,7 @@ List of NixOS maintainers.
     matrix = "@macronova:invariantspace.com";
     github = "Sicheng-Pan";
     githubId = 60079945;
-    keys = [{fingerprint = "7590 C9DD E19D 4497 9EE9  0B14 CE96 9670 FB4B 4A56";}];
+    keys = [ { fingerprint = "7590 C9DD E19D 4497 9EE9  0B14 CE96 9670 FB4B 4A56"; } ];
   };
   madeddie = {
     email = "edwin@madtech.cx";
@@ -14856,7 +14844,7 @@ List of NixOS maintainers.
     github = "m-rey";
     githubId = 42996147;
     name = "Mæve";
-    keys = [{fingerprint = "96C9 D086 CC9D 7BD7 EF24  80E2 9168 796A 1CC3 AEA2";}];
+    keys = [ { fingerprint = "96C9 D086 CC9D 7BD7 EF24  80E2 9168 796A 1CC3 AEA2"; } ];
   };
   mafo = {
     email = "Marc.Fontaine@gmx.de";
@@ -14882,8 +14870,8 @@ List of NixOS maintainers.
     github = "magistau";
     githubId = 43097806;
     keys = [
-      {fingerprint = "C7EA B182 2AB1 246C 0FB8  DD72 0514 0B67 902C D3AF";}
-      {fingerprint = "DA77 EDDB 4AF5 244C 665E  9176 A05E A86A 5834 1AA8";}
+      { fingerprint = "C7EA B182 2AB1 246C 0FB8  DD72 0514 0B67 902C D3AF"; }
+      { fingerprint = "DA77 EDDB 4AF5 244C 665E  9176 A05E A86A 5834 1AA8"; }
     ];
   };
   magneticflux- = {
@@ -14891,7 +14879,7 @@ List of NixOS maintainers.
     github = "magneticflux-";
     githubId = 9124288;
     name = "Mitchell Skaggs";
-    keys = [{fingerprint = "CA2A 3324 43A7 BD99 8FCE  DFC4 4EB0 FECB 84AE 8967";}];
+    keys = [ { fingerprint = "CA2A 3324 43A7 BD99 8FCE  DFC4 4EB0 FECB 84AE 8967"; } ];
   };
   magnetophon = {
     email = "bart@magnetophon.nl";
@@ -14968,7 +14956,7 @@ List of NixOS maintainers.
     github = "makuru-org";
     githubId = 58048293;
     name = "Makuru";
-    keys = [{fingerprint = "5B22 7123 362F DEF1 8F79  BF2B 4792 3A0F EEB5 51C7";}];
+    keys = [ { fingerprint = "5B22 7123 362F DEF1 8F79  BF2B 4792 3A0F EEB5 51C7"; } ];
   };
   malbarbo = {
     email = "malbarbo@gmail.com";
@@ -14981,7 +14969,7 @@ List of NixOS maintainers.
     email = "abdelmalik.najhi@stud.hs-kempten.de";
     github = "malikwirin";
     githubId = 117918464;
-    keys = [{fingerprint = "B5ED 595C 8C7E 133C 6B68  63C8 CFEF 1E35 0351 F72D";}];
+    keys = [ { fingerprint = "B5ED 595C 8C7E 133C 6B68  63C8 CFEF 1E35 0351 F72D"; } ];
   };
   malo = {
     email = "mbourgon@gmail.com";
@@ -15028,7 +15016,7 @@ List of NixOS maintainers.
     email = "me@mange.dev";
     github = "Mange";
     githubId = 1599;
-    keys = [{fingerprint = "2EA6 F4AA 110A 1BF2 2275  19A9 0443 C69F 6F02 2CDE";}];
+    keys = [ { fingerprint = "2EA6 F4AA 110A 1BF2 2275  19A9 0443 C69F 6F02 2CDE"; } ];
   };
   mangoiv = {
     email = "contact@mangoiv.com";
@@ -15097,7 +15085,7 @@ List of NixOS maintainers.
     github = "marcin-serwin";
     githubId = 12128106;
     email = "marcin@serwin.dev";
-    keys = [{fingerprint = "F311 FA15 1A66 1875 0C4D  A88D 82F5 C70C DC49 FD1D";}];
+    keys = [ { fingerprint = "F311 FA15 1A66 1875 0C4D  A88D 82F5 C70C DC49 FD1D"; } ];
   };
   marcovergueira = {
     email = "vergueira.marco@gmail.com";
@@ -15236,7 +15224,7 @@ List of NixOS maintainers.
     github = "marzipankaiser";
     githubId = 2551444;
     name = "Marcial Gaißert";
-    keys = [{fingerprint = "B573 5118 0375 A872 FBBF  7770 B629 036B E399 EEE9";}];
+    keys = [ { fingerprint = "B573 5118 0375 A872 FBBF  7770 B629 036B E399 EEE9"; } ];
   };
   masaeedu = {
     email = "masaeedu@gmail.com";
@@ -15434,7 +15422,7 @@ List of NixOS maintainers.
     name = "Matthieu Barthel";
     github = "MatthieuBarthel";
     githubId = 435534;
-    keys = [{fingerprint = "80EB 0F2B 484A BB80 7BEF  4145 BA23 F10E AADC 2E26";}];
+    keys = [ { fingerprint = "80EB 0F2B 484A BB80 7BEF  4145 BA23 F10E AADC 2E26"; } ];
   };
   matthuszagh = {
     email = "huszaghmatt@gmail.com";
@@ -15466,7 +15454,7 @@ List of NixOS maintainers.
     githubId = 5046562;
     matrix = "@mattsturg:matrix.org";
     name = "Matt Sturgeon";
-    keys = [{fingerprint = "7082 22EA 1808 E39A 83AC  8B18 4F91 844C ED1A 8299";}];
+    keys = [ { fingerprint = "7082 22EA 1808 E39A 83AC  8B18 4F91 844C ED1A 8299"; } ];
   };
   matusf = {
     email = "matus.ferech@gmail.com";
@@ -15491,7 +15479,7 @@ List of NixOS maintainers.
     github = "mawis";
     githubId = 2042030;
     name = "Matthias Wimmer";
-    keys = [{fingerprint = "CAEC A12D CE23 37A6 6DFD  17B0 7AC7 631D 70D6 C898";}];
+    keys = [ { fingerprint = "CAEC A12D CE23 37A6 6DFD  17B0 7AC7 631D 70D6 C898"; } ];
   };
   max = {
     email = "max+nixpkgs@privatevoid.net";
@@ -15511,14 +15499,14 @@ List of NixOS maintainers.
     github = "max-niederman";
     githubId = 19580458;
     name = "Max Niederman";
-    keys = [{fingerprint = "1DE4 424D BF77 1192 5DC4  CF5E 9AED 8814 81D8 444E";}];
+    keys = [ { fingerprint = "1DE4 424D BF77 1192 5DC4  CF5E 9AED 8814 81D8 444E"; } ];
   };
   maxbrunet = {
     email = "max@brnt.mx";
     github = "maxbrunet";
     githubId = 32458727;
     name = "Maxime Brunet";
-    keys = [{fingerprint = "E9A2 EE26 EAC6 B3ED 6C10  61F3 4379 62FF 87EC FE2B";}];
+    keys = [ { fingerprint = "E9A2 EE26 EAC6 B3ED 6C10  61F3 4379 62FF 87EC FE2B"; } ];
   };
   maxdamantus = {
     email = "maxdamantus@gmail.com";
@@ -15656,7 +15644,7 @@ List of NixOS maintainers.
     github = "mccurdyc";
     githubId = 5546264;
     name = "Colton J. McCurdy";
-    keys = [{fingerprint = "D709 03C8 0BE9 ACDC 14F0  3BFB 77BF E531 397E DE94";}];
+    keys = [ { fingerprint = "D709 03C8 0BE9 ACDC 14F0  3BFB 77BF E531 397E DE94"; } ];
   };
   mcmtroffaes = {
     email = "matthias.troffaes@gmail.com";
@@ -15669,7 +15657,7 @@ List of NixOS maintainers.
     github = "mcpar-land";
     githubId = 55669980;
     name = "John McParland";
-    keys = [{fingerprint = "39D2 171D D733 C718 DD21  285E B326 E14B 05D8 7A4E";}];
+    keys = [ { fingerprint = "39D2 171D D733 C718 DD21  285E B326 E14B 05D8 7A4E"; } ];
   };
   McSinyx = {
     email = "cnx@loang.net";
@@ -15678,8 +15666,8 @@ List of NixOS maintainers.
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
@@ -15711,7 +15699,7 @@ List of NixOS maintainers.
     github = "mdlayher";
     githubId = 1926905;
     name = "Matt Layher";
-    keys = [{fingerprint = "D709 03C8 0BE9 ACDC 14F0  3BFB 77BF E531 397E DE94";}];
+    keys = [ { fingerprint = "D709 03C8 0BE9 ACDC 14F0  3BFB 77BF E531 397E DE94"; } ];
   };
   mdorman = {
     email = "mdorman@jaunder.io";
@@ -15749,7 +15737,7 @@ List of NixOS maintainers.
     github = "meator";
     githubId = 67633081;
     name = "meator";
-    keys = [{fingerprint = "7B0F 58A5 E0F1 A2EA 1157  8A73 1A14 CB34 64CB E5BF";}];
+    keys = [ { fingerprint = "7B0F 58A5 E0F1 A2EA 1157  8A73 1A14 CB34 64CB E5BF"; } ];
   };
   meditans = {
     email = "meditans@gmail.com";
@@ -15787,7 +15775,7 @@ List of NixOS maintainers.
     githubId = 10659529;
     matrix = "@mel:rnrd.eu";
     name = "Mel G.";
-    keys = [{fingerprint = "D75A C286 ACA7 00B4 D8EC  377D 2082 F8EC 11CC 009B";}];
+    keys = [ { fingerprint = "D75A C286 ACA7 00B4 D8EC  377D 2082 F8EC 11CC 009B"; } ];
   };
   melchips = {
     email = "truphemus.francois@gmail.com";
@@ -15830,7 +15818,7 @@ List of NixOS maintainers.
     github = "melvyn2";
     githubId = 9157412;
     name = "melvyn";
-    keys = [{fingerprint = "232B 9F00 2153 CA86 849C  9224 25A2 B728 0CE3 AFF6";}];
+    keys = [ { fingerprint = "232B 9F00 2153 CA86 849C  9224 25A2 B728 0CE3 AFF6"; } ];
   };
   mephistophiles = {
     email = "mussitantesmortem@gmail.com";
@@ -15932,13 +15920,13 @@ List of NixOS maintainers.
     github = "miampf";
     githubId = 111570799;
     name = "Mia Motte Mallon";
-    keys = [{fingerprint = "7008 92AA 6F32 8CAC 8740  0070 EF03 9364 B5B6 886C";}];
+    keys = [ { fingerprint = "7008 92AA 6F32 8CAC 8740  0070 EF03 9364 B5B6 886C"; } ];
   };
   miangraham = {
     github = "miangraham";
     githubId = 704580;
     name = "M. Ian Graham";
-    keys = [{fingerprint = "8CE3 2906 516F C4D8 D373  308A E189 648A 55F5 9A9F";}];
+    keys = [ { fingerprint = "8CE3 2906 516F C4D8 D373  308A E189 648A 55F5 9A9F"; } ];
   };
   mib = {
     name = "mib";
@@ -15946,7 +15934,7 @@ List of NixOS maintainers.
     matrix = "@mib:kanp.ai";
     github = "mibmo";
     githubId = 87388017;
-    keys = [{fingerprint = "AB0D C647 B2F7 86EB 045C 7EFE CF6E 67DE D6DC 1E3F";}];
+    keys = [ { fingerprint = "AB0D C647 B2F7 86EB 045C 7EFE CF6E 67DE D6DC 1E3F"; } ];
   };
   mic92 = {
     email = "joerg@thalheim.io";
@@ -15996,7 +15984,7 @@ List of NixOS maintainers.
     name = "Michael Glass";
     github = "michaelglass";
     githubId = 60136;
-    keys = [{fingerprint = "46AF 8625 D92A 219B 8E6D  B7F8 9CDD 3769 1649 1385";}];
+    keys = [ { fingerprint = "46AF 8625 D92A 219B 8E6D  B7F8 9CDD 3769 1649 1385"; } ];
   };
   michaelgrahamevans = {
     email = "michaelgrahamevans@gmail.com";
@@ -16009,7 +15997,7 @@ List of NixOS maintainers.
     name = "Michael Pacheco";
     github = "MichaelPachec0";
     githubId = 48970112;
-    keys = [{fingerprint = "8D12 991F 5558 C501 70B2  779C 7811 46B0 B5F9 5F64";}];
+    keys = [ { fingerprint = "8D12 991F 5558 C501 70B2  779C 7811 46B0 B5F9 5F64"; } ];
   };
   michaelpj = {
     email = "me@michaelpj.com";
@@ -16065,7 +16053,7 @@ List of NixOS maintainers.
     github = "midchildan";
     githubId = 7343721;
     name = "midchildan";
-    keys = [{fingerprint = "FEF0 AE2D 5449 3482 5F06  40AA 186A 1EDA C5C6 3F83";}];
+    keys = [ { fingerprint = "FEF0 AE2D 5449 3482 5F06  40AA 186A 1EDA C5C6 3F83"; } ];
   };
   midirhee12 = {
     email = "midirhee@proton.me";
@@ -16138,14 +16126,14 @@ List of NixOS maintainers.
     github = "mikroskeem";
     githubId = 3490861;
     name = "Mark Vainomaa";
-    keys = [{fingerprint = "DB43 2895 CF68 F0CE D4B7  EF60 DA01 5B05 B5A1 1B22";}];
+    keys = [ { fingerprint = "DB43 2895 CF68 F0CE D4B7  EF60 DA01 5B05 B5A1 1B22"; } ];
   };
   mikut = {
     email = "mikut@mikut.dev";
     github = "Mikutut";
     githubId = 65046942;
     name = "Marcin Mikuła";
-    keys = [{fingerprint = "5547 2A56 AC30 69C9 15C8  B98D 997F 71FA 1D74 6E37";}];
+    keys = [ { fingerprint = "5547 2A56 AC30 69C9 15C8  B98D 997F 71FA 1D74 6E37"; } ];
   };
   milesbreslin = {
     email = "milesbreslin@gmail.com";
@@ -16212,7 +16200,7 @@ List of NixOS maintainers.
     github = "minijackson";
     githubId = 1200507;
     name = "Rémi Nicole";
-    keys = [{fingerprint = "3196 83D3 9A1B 4DE1 3DC2  51FD FEA8 88C9 F5D6 4F62";}];
+    keys = [ { fingerprint = "3196 83D3 9A1B 4DE1 3DC2  51FD FEA8 88C9 F5D6 4F62"; } ];
   };
   minion3665 = {
     name = "Skyler Grey";
@@ -16220,7 +16208,7 @@ List of NixOS maintainers.
     matrix = "@minion3665:matrix.org";
     github = "Minion3665";
     githubId = 34243578;
-    keys = [{fingerprint = "D520 AC8D 7C96 9212 5B2B  BD3A 1AFD 1025 6B3C 714D";}];
+    keys = [ { fingerprint = "D520 AC8D 7C96 9212 5B2B  BD3A 1AFD 1025 6B3C 714D"; } ];
   };
   minizilla = {
     email = "m.billyzaelani@gmail.com";
@@ -16258,7 +16246,7 @@ List of NixOS maintainers.
     github = "mirrorwitch";
     githubId = 146672255;
     name = "mirrorwitch";
-    keys = [{fingerprint = "C3E7 F8C4 9CBC 9320 D360  B117 8516 D0FA 7D8F 58FC";}];
+    keys = [ { fingerprint = "C3E7 F8C4 9CBC 9320 D360  B117 8516 D0FA 7D8F 58FC"; } ];
   };
   Misaka13514 = {
     name = "Misaka13514";
@@ -16266,7 +16254,7 @@ List of NixOS maintainers.
     matrix = "@misaka13514:matrix.org";
     github = "Misaka13514";
     githubId = 54669781;
-    keys = [{fingerprint = "293B 93D8 A471 059F 85D7  16A6 5BA9 2099 D9BE 2DAA";}];
+    keys = [ { fingerprint = "293B 93D8 A471 059F 85D7  16A6 5BA9 2099 D9BE 2DAA"; } ];
   };
   misilelab = {
     name = "misilelab";
@@ -16286,7 +16274,7 @@ List of NixOS maintainers.
     githubId = 5727578;
     matrix = "@misterio:matrix.org";
     name = "Gabriel Fontes";
-    keys = [{fingerprint = "7088 C742 1873 E0DB 97FF  17C2 245C AB70 B4C2 25E9";}];
+    keys = [ { fingerprint = "7088 C742 1873 E0DB 97FF  17C2 245C AB70 B4C2 25E9"; } ];
   };
   mistydemeo = {
     email = "misty@axo.dev";
@@ -16360,7 +16348,7 @@ List of NixOS maintainers.
     github = "mkf";
     githubId = 7753506;
     name = "Michał Krzysztof Feiler";
-    keys = [{fingerprint = "1E36 9940 CC7E 01C4 CFE8  F20A E35C 2D7C 2C6A C724";}];
+    keys = [ { fingerprint = "1E36 9940 CC7E 01C4 CFE8  F20A E35C 2D7C 2C6A C724"; } ];
   };
   mkg = {
     email = "mkg@vt.edu";
@@ -16374,7 +16362,7 @@ List of NixOS maintainers.
     github = "mkg20001";
     githubId = 7735145;
     name = "Maciej Krüger";
-    keys = [{fingerprint = "E90C BA34 55B3 6236 740C  038F 0D94 8CE1 9CF4 9C5F";}];
+    keys = [ { fingerprint = "E90C BA34 55B3 6236 740C  038F 0D94 8CE1 9CF4 9C5F"; } ];
   };
   mksafavi = {
     name = "MK Safavi";
@@ -16387,7 +16375,7 @@ List of NixOS maintainers.
     github = "mktip";
     githubId = 45905717;
     name = "Mohammad Issa";
-    keys = [{fingerprint = "64BE BF11 96C3 DD7A 443E  8314 1DC0 82FA DE5B A863";}];
+    keys = [ { fingerprint = "64BE BF11 96C3 DD7A 443E  8314 1DC0 82FA DE5B A863"; } ];
   };
   mlaradji = {
     name = "Mohamed Laradji";
@@ -16494,7 +16482,7 @@ List of NixOS maintainers.
     email = "me@momee.mt";
     github = "momeemt";
     githubId = 43488453;
-    keys = [{fingerprint = "D94F EA9F 5B08 F6A1 7B8F  EB8B ACB5 4F0C BC6A A7C6";}];
+    keys = [ { fingerprint = "D94F EA9F 5B08 F6A1 7B8F  EB8B ACB5 4F0C BC6A A7C6"; } ];
   };
   monaaraj = {
     name = "Mon Aaraj";
@@ -16532,7 +16520,7 @@ List of NixOS maintainers.
     email = "chris@cdom.io";
     github = "montchr";
     githubId = 1757914;
-    keys = [{fingerprint = "6460 4147 C434 F65E C306  A21F 135E EDD0 F719 34F3";}];
+    keys = [ { fingerprint = "6460 4147 C434 F65E C306  A21F 135E EDD0 F719 34F3"; } ];
   };
   moody = {
     email = "moody@posixcafe.org";
@@ -16557,7 +16545,7 @@ List of NixOS maintainers.
     github = "Moredread";
     githubId = 100848;
     name = "André-Patrick Bubel";
-    keys = [{fingerprint = "4412 38AD CAD3 228D 876C  5455 118C E7C4 24B4 5728";}];
+    keys = [ { fingerprint = "4412 38AD CAD3 228D 876C  5455 118C E7C4 24B4 5728"; } ];
   };
   moretea = {
     email = "maarten@moretea.nl";
@@ -16605,7 +16593,7 @@ List of NixOS maintainers.
     email = "motiejus@jakstys.lt";
     github = "motiejus";
     githubId = 107720;
-    keys = [{fingerprint = "5F6B 7A8A 92A2 60A4 3704  9BEB 6F13 3A0C 1C28 48D7";}];
+    keys = [ { fingerprint = "5F6B 7A8A 92A2 60A4 3704  9BEB 6F13 3A0C 1C28 48D7"; } ];
     matrix = "@motiejus:jakstys.lt";
     name = "Motiejus Jakštys";
   };
@@ -16711,7 +16699,7 @@ List of NixOS maintainers.
     name = "Egor Martynov";
     github = "mrtnvgr";
     githubId = 48406064;
-    keys = [{fingerprint = "6FAD DB43 D5A5 FE52 6835  0943 5B33 79E9 81EF 48B1";}];
+    keys = [ { fingerprint = "6FAD DB43 D5A5 FE52 6835  0943 5B33 79E9 81EF 48B1"; } ];
   };
   mrVanDalo = {
     email = "contact@ingolf-wagner.de";
@@ -16725,7 +16713,7 @@ List of NixOS maintainers.
     name = "Moritz Sanft";
     github = "msanft";
     githubId = 58110325;
-    keys = [{fingerprint = "3CAC 1D21 3D97 88FF 149A  E116 BB8B 30F5 A024 C31C";}];
+    keys = [ { fingerprint = "3CAC 1D21 3D97 88FF 149A  E116 BB8B 30F5 A024 C31C"; } ];
   };
   mschristiansen = {
     email = "mikkel@rheosystems.com";
@@ -16828,7 +16816,13 @@ List of NixOS maintainers.
     email = "mtpham.nixos@protonmail.com";
     github = "mtpham99";
     githubId = 72663763;
-    keys = [{fingerprint = "DB3E A12D B291 594A 79C5 F6B3 10AB 6868 37F6 FA3F";}];
+    keys = [ { fingerprint = "DB3E A12D B291 594A 79C5 F6B3 10AB 6868 37F6 FA3F"; } ];
+  };
+  mtreca = {
+    email = "maxime.treca@gmail.com";
+    github = "mtreca";
+    githubId = 16440823;
+    name = "Maxime Tréca";
   };
   mtreskin = {
     email = "zerthurd@gmail.com";
@@ -16884,7 +16878,7 @@ List of NixOS maintainers.
     github = "muni-corn";
     githubId = 33523827;
     matrix = "@municorn:matrix.org";
-    keys = [{fingerprint = "2686 7D83 CD74 CCEF 192F  052E 4B21 310A 52B1 5162";}];
+    keys = [ { fingerprint = "2686 7D83 CD74 CCEF 192F  052E 4B21 310A 52B1 5162"; } ];
   };
   munksgaard = {
     name = "Philip Munksgaard";
@@ -16892,7 +16886,7 @@ List of NixOS maintainers.
     github = "Munksgaard";
     githubId = 230613;
     matrix = "@philip:matrix.munksgaard.me";
-    keys = [{fingerprint = "5658 4D09 71AF E45F CC29 6BD7 4CE6 2A90 EFC0 B9B2";}];
+    keys = [ { fingerprint = "5658 4D09 71AF E45F CC29 6BD7 4CE6 2A90 EFC0 B9B2"; } ];
   };
   mupdt = {
     email = "nix@pdtpartners.com";
@@ -16917,7 +16911,7 @@ List of NixOS maintainers.
     matrix = "@maxime:visonneau.fr";
     github = "mvisonneau";
     githubId = 1761583;
-    keys = [{fingerprint = "EC63 0CEA E8BC 5EE5 5C58  F2E3 150D 6F0A E919 8D24";}];
+    keys = [ { fingerprint = "EC63 0CEA E8BC 5EE5 5C58  F2E3 150D 6F0A E919 8D24"; } ];
   };
   mvnetbiz = {
     email = "mvnetbiz@gmail.com";
@@ -16972,7 +16966,7 @@ List of NixOS maintainers.
     email = "mymindstorm@evermiss.net";
     github = "mymindstorm";
     githubId = 27789806;
-    keys = [{fingerprint = "52B9 A09F 788F 4D1F 0C94  9EBE EE39 A9F3 0C9D 72B5";}];
+    keys = [ { fingerprint = "52B9 A09F 788F 4D1F 0C94  9EBE EE39 A9F3 0C9D 72B5"; } ];
   };
   mynacol = {
     github = "Mynacol";
@@ -17008,7 +17002,7 @@ List of NixOS maintainers.
     github = "n-hass";
     githubId = 72363381;
     name = "n-hass";
-    keys = [{fingerprint = "FDEE 6116 DBA7 8840 7323  4466 A371 5973 2728 A6A6";}];
+    keys = [ { fingerprint = "FDEE 6116 DBA7 8840 7323  4466 A371 5973 2728 A6A6"; } ];
   };
   n00b0ss = {
     email = "nixpkgs@n00b0ss.de";
@@ -17028,14 +17022,14 @@ List of NixOS maintainers.
     github = "n3oney";
     githubId = 30625554;
     matrix = "@neoney:matrix.org";
-    keys = [{fingerprint = "9E6A 25F2 C1F2 9D76 ED00  1932 1261 173A 01E1 0298";}];
+    keys = [ { fingerprint = "9E6A 25F2 C1F2 9D76 ED00  1932 1261 173A 01E1 0298"; } ];
   };
   n8henrie = {
     name = "Nathan Henrie";
     email = "nate@n8henrie.com";
     github = "n8henrie";
     githubId = 1234956;
-    "keys" = [{"fingerprint" = "F21A 6194 C9DB 9899 CD09 E24E 434B 2C14 B8C3 3422";}];
+    "keys" = [ { "fingerprint" = "F21A 6194 C9DB 9899 CD09 E24E 434B 2C14 B8C3 3422"; } ];
   };
   nadiaholmquist = {
     name = "Nadia Holmquist Pedersen";
@@ -17072,7 +17066,7 @@ List of NixOS maintainers.
     github = "nagy";
     githubId = 692274;
     name = "Daniel Nagy";
-    keys = [{fingerprint = "F6AE 2C60 9196 A1BC ECD8  7108 1B8E 8DCB 576F B671";}];
+    keys = [ { fingerprint = "F6AE 2C60 9196 A1BC ECD8  7108 1B8E 8DCB 576F B671"; } ];
   };
   nagymathev = {
     name = "Viktor Nagymathe";
@@ -17084,7 +17078,7 @@ List of NixOS maintainers.
     github = "trueNAHO";
     githubId = 90870942;
     name = "Noah Pierre Biewesch";
-    keys = [{fingerprint = "5FC6 088A FB1A 609D 4532  F919 0C1C 177B 3B64 68E0";}];
+    keys = [ { fingerprint = "5FC6 088A FB1A 609D 4532  F919 0C1C 177B 3B64 68E0"; } ];
   };
   nalbyuites = {
     email = "ashijit007@gmail.com";
@@ -17120,7 +17114,7 @@ List of NixOS maintainers.
     email = "hanakretzer@gmail.com";
     github = "nanoyaki";
     githubId = 144328493;
-    keys = [{fingerprint = "D89F 440C 6CD7 4753 090F  EC7A 4682 C5CB 4D9D EA3C";}];
+    keys = [ { fingerprint = "D89F 440C 6CD7 4753 090F  EC7A 4682 C5CB 4D9D EA3C"; } ];
   };
   naphta = {
     github = "naphta";
@@ -17143,7 +17137,7 @@ List of NixOS maintainers.
     github = "nasirhm";
     githubId = 35005234;
     name = "Nasir Hussain";
-    keys = [{fingerprint = "7A10 AB8E 0BEC 566B 090C  9BE3 D812 6E55 9CE7 C35D";}];
+    keys = [ { fingerprint = "7A10 AB8E 0BEC 566B 090C  9BE3 D812 6E55 9CE7 C35D"; } ];
   };
   nat-418 = {
     github = "nat-418";
@@ -17191,14 +17185,14 @@ List of NixOS maintainers.
     matrix = "@nki:m.nkagami.me";
     github = "natsukagami";
     githubId = 9061737;
-    keys = [{fingerprint = "5581 26DC 886F E14D 501D  B0F2 D6AD 7B57 A992 460C";}];
+    keys = [ { fingerprint = "5581 26DC 886F E14D 501D  B0F2 D6AD 7B57 A992 460C"; } ];
   };
   natsukium = {
     email = "nixpkgs@natsukium.com";
     github = "natsukium";
     githubId = 25083790;
     name = "Tomoya Otabi";
-    keys = [{fingerprint = "3D14 6004 004C F882 D519  6CD4 9EA4 5A31 DB99 4C53";}];
+    keys = [ { fingerprint = "3D14 6004 004C F882 D519  6CD4 9EA4 5A31 DB99 4C53"; } ];
   };
   natto1784 = {
     email = "natto@weirdnatto.in";
@@ -17211,7 +17205,7 @@ List of NixOS maintainers.
     github = "naufik";
     githubId = 8577904;
     name = "Naufal Fikri";
-    keys = [{fingerprint = "1575 D651 E31EC 6117A CF0AA C1A3B 8BBC A515 8835";}];
+    keys = [ { fingerprint = "1575 D651 E31EC 6117A CF0AA C1A3B 8BBC A515 8835"; } ];
   };
   naxdy = {
     name = "Naxdy";
@@ -17219,7 +17213,7 @@ List of NixOS maintainers.
     matrix = "@naxdy:naxdy.org";
     github = "Naxdy";
     githubId = 4532582;
-    keys = [{fingerprint = "BDEA AB07 909D B96F 4106 85F1 CC15 0758 46BC E91B";}];
+    keys = [ { fingerprint = "BDEA AB07 909D B96F 4106 85F1 CC15 0758 46BC E91B"; } ];
   };
   nazarewk = {
     name = "Krzysztof Nazarewski";
@@ -17227,7 +17221,7 @@ List of NixOS maintainers.
     matrix = "@nazarewk:matrix.org";
     github = "nazarewk";
     githubId = 3494992;
-    keys = [{fingerprint = "4BFF 0614 03A2 47F0 AA0B 4BC4 916D 8B67 2418 92AE";}];
+    keys = [ { fingerprint = "4BFF 0614 03A2 47F0 AA0B 4BC4 916D 8B67 2418 92AE"; } ];
   };
   nbr = {
     github = "nbr";
@@ -17253,7 +17247,7 @@ List of NixOS maintainers.
     github = "ncfavier";
     githubId = 4323933;
     name = "Naïm Favier";
-    keys = [{fingerprint = "F3EB 4BBB 4E71 99BC 299C  D4E9 95AF CE82 1190 8325";}];
+    keys = [ { fingerprint = "F3EB 4BBB 4E71 99BC 299C  D4E9 95AF CE82 1190 8325"; } ];
   };
   nckx = {
     email = "github@tobias.gr";
@@ -17394,7 +17388,7 @@ List of NixOS maintainers.
     email = "me@netali.de";
     github = "NetaliDev";
     githubId = 15304894;
-    keys = [{fingerprint = "F729 2594 6F58 0B05 8FB3  F271 9C55 E636 426B 40A9";}];
+    keys = [ { fingerprint = "F729 2594 6F58 0B05 8FB3  F271 9C55 E636 426B 40A9"; } ];
   };
   netcrns = {
     email = "jason.wing@gmx.de";
@@ -17408,7 +17402,7 @@ List of NixOS maintainers.
     matrix = "@netfox:catgirl.cloud";
     github = "0xnetfox";
     githubId = 97521402;
-    keys = [{fingerprint = "E8E9 43D7 EB83 DB77 E41C  D87F 9C77 CB70 F2E6 3EF7";}];
+    keys = [ { fingerprint = "E8E9 43D7 EB83 DB77 E41C  D87F 9C77 CB70 F2E6 3EF7"; } ];
   };
   netixx = {
     email = "dev.espinetfrancois@gmail.com";
@@ -17428,7 +17422,7 @@ List of NixOS maintainers.
     matrix = "@networkexception:nwex.de";
     github = "networkException";
     githubId = 42888162;
-    keys = [{fingerprint = "A0B9 48C5 A263 55C2 035F  8567 FBB7 2A94 52D9 1A72";}];
+    keys = [ { fingerprint = "A0B9 48C5 A263 55C2 035F  8567 FBB7 2A94 52D9 1A72"; } ];
   };
   neverbehave = {
     email = "i@never.pet";
@@ -17496,7 +17490,7 @@ List of NixOS maintainers.
     github = "nicbk";
     githubId = 77309427;
     name = "Nicolás Kennedy";
-    keys = [{fingerprint = "7BC1 77D9 C222 B1DC FB2F  0484 C061 089E FEBF 7A35";}];
+    keys = [ { fingerprint = "7BC1 77D9 C222 B1DC FB2F  0484 C061 089E FEBF 7A35"; } ];
   };
   nicegamer7 = {
     name = "Kermina Awad";
@@ -17544,7 +17538,7 @@ List of NixOS maintainers.
     github = "nicolas-goudry";
     githubId = 8753998;
     name = "Nicolas Goudry";
-    keys = [{fingerprint = "21B6 A59A 4E89 0B1B 83E3 0CDB 01C8 8C03 5450 9AA9";}];
+    keys = [ { fingerprint = "21B6 A59A 4E89 0B1B 83E3 0CDB 01C8 8C03 5450 9AA9"; } ];
   };
   nicomem = {
     email = "nix@nicomem.com";
@@ -17557,7 +17551,7 @@ List of NixOS maintainers.
     github = "nbraud";
     githubId = 1155801;
     name = "nicoo";
-    keys = [{fingerprint = "E44E 9EA5 4B8E 256A FB73 49D3 EC9D 3708 72BC 7A8C";}];
+    keys = [ { fingerprint = "E44E 9EA5 4B8E 256A FB73 49D3 EC9D 3708 72BC 7A8C"; } ];
   };
   nidabdella = {
     name = "Mohamed Nidabdella";
@@ -17570,7 +17564,7 @@ List of NixOS maintainers.
     github = "meithecatte";
     githubId = 23580910;
     name = "Jakub Kądziołka";
-    keys = [{fingerprint = "E576 BFB2 CF6E B13D F571  33B9 E315 A758 4613 1564";}];
+    keys = [ { fingerprint = "E576 BFB2 CF6E B13D F571  33B9 E315 A758 4613 1564"; } ];
   };
   nielsegberts = {
     email = "nix@nielsegberts.nl";
@@ -17594,7 +17588,7 @@ List of NixOS maintainers.
     email = "niklas.2.halonen@aalto.fi";
     github = "xhalo32";
     githubId = 15152190;
-    keys = [{fingerprint = "AF3B 80CD A027 245B 51FC  6D9B E83A 373D A5AF 5068";}];
+    keys = [ { fingerprint = "AF3B 80CD A027 245B 51FC  6D9B E83A 373D A5AF 5068"; } ];
     name = "Niklas Halonen";
   };
   niklaskorz = {
@@ -17615,7 +17609,7 @@ List of NixOS maintainers.
     email = "mail@nikolaiser.com";
     githubId = 5569482;
     github = "nikolaiser";
-    keys = [{fingerprint = "FF23 8141 F4E9 1896 6162  F0CD 980B 9E9C 5686 F13A";}];
+    keys = [ { fingerprint = "FF23 8141 F4E9 1896 6162  F0CD 980B 9E9C 5686 F13A"; } ];
   };
   nikolaizombie1 = {
     name = "Fabio J. Matos Nieves";
@@ -17659,7 +17653,7 @@ List of NixOS maintainers.
     github = "nim65s";
     githubId = 131929;
     name = "Guilhem Saurel";
-    keys = [{fingerprint = "9B1A 7906 5D2F 2B80 6C8A  5A1C 7D2A CDAF 4653 CF28";}];
+    keys = [ { fingerprint = "9B1A 7906 5D2F 2B80 6C8A  5A1C 7D2A CDAF 4653 CF28"; } ];
   };
   ninjafb = {
     email = "oscar@oronberg.com";
@@ -17723,7 +17717,7 @@ List of NixOS maintainers.
     github = "nixbitcoin";
     githubId = 45737139;
     name = "nixbitcoindev";
-    keys = [{fingerprint = "577A 3452 7F3E 2A85 E80F  E164 DD11 F9AD 5308 B3BA";}];
+    keys = [ { fingerprint = "577A 3452 7F3E 2A85 E80F  E164 DD11 F9AD 5308 B3BA"; } ];
   };
   nixinator = {
     email = "33lockdown33@protonmail.com";
@@ -17749,7 +17743,7 @@ List of NixOS maintainers.
     email = "n@nk.je";
     github = "NKJe";
     githubId = 1102306;
-    keys = [{fingerprint = "B956 C6A4 22AF 86A0 8F77  A8CA DE3B ADFE CD31 A89D";}];
+    keys = [ { fingerprint = "B956 C6A4 22AF 86A0 8F77  A8CA DE3B ADFE CD31 A89D"; } ];
   };
   nkpvk = {
     email = "niko.pavlinek@gmail.com";
@@ -17896,7 +17890,7 @@ List of NixOS maintainers.
     email = "bandali@gnu.org";
     github = "bandali0";
     githubId = 1254858;
-    keys = [{fingerprint = "BE62 7373 8E61 6D6D 1B3A  08E8 A21A 0202 4881 6103";}];
+    keys = [ { fingerprint = "BE62 7373 8E61 6D6D 1B3A  08E8 A21A 0202 4881 6103"; } ];
   };
   notthebee = {
     email = "moe@notthebe.ee";
@@ -18034,9 +18028,9 @@ List of NixOS maintainers.
     githubId = 369111;
     keys = [
       # >=2025
-      {fingerprint = "FD28 F9C9 81C5 D78E 56E8  8311 5C3E B94D 198F 1491";}
+      { fingerprint = "FD28 F9C9 81C5 D78E 56E8  8311 5C3E B94D 198F 1491"; }
       # <=2024
-      {fingerprint = "190B DA97 F616 DE35 6899  ED17 F819 F1AF 2FC1 C1FF";}
+      { fingerprint = "190B DA97 F616 DE35 6899  ED17 F819 F1AF 2FC1 C1FF"; }
     ];
   };
   numkem = {
@@ -18076,7 +18070,7 @@ List of NixOS maintainers.
     github = "nyadiia";
     githubId = 43252360;
     name = "Nadia";
-    keys = [{fingerprint = "6B51 E324 238A F455 2381  313A 9254 1B0C D2A9 3AD8";}];
+    keys = [ { fingerprint = "6B51 E324 238A F455 2381  313A 9254 1B0C D2A9 3AD8"; } ];
   };
   nyanloutre = {
     email = "paul@nyanlout.re";
@@ -18107,7 +18101,7 @@ List of NixOS maintainers.
     github = "nydragon";
     email = "nix@ccnlc.eu";
     githubId = 56591727;
-    keys = [{fingerprint = "25FF 8464 F062 7EC0 0129 6A43 14AA 30A8 65EA 1209";}];
+    keys = [ { fingerprint = "25FF 8464 F062 7EC0 0129 6A43 14AA 30A8 65EA 1209"; } ];
   };
   nyukuru = {
     name = "nyukuru";
@@ -18121,7 +18115,7 @@ List of NixOS maintainers.
     githubId = 7851175;
     name = "nzbr";
     matrix = "@nzbr:nzbr.de";
-    keys = [{fingerprint = "BF3A 3EE6 3144 2C5F C9FB  39A7 6C78 B50B 97A4 2F8A";}];
+    keys = [ { fingerprint = "BF3A 3EE6 3144 2C5F C9FB  39A7 6C78 B50B 97A4 2F8A"; } ];
   };
   nzhang-zh = {
     email = "n.zhang.hp.au@gmail.com";
@@ -18152,7 +18146,7 @@ List of NixOS maintainers.
     email = "dev@ob7.us";
     github = "ob7";
     githubId = 6877929;
-    keys = [{fingerprint = "5C1C 0251 FA85 8C62 0E96  7AC5 2766 5625 0571 34E4";}];
+    keys = [ { fingerprint = "5C1C 0251 FA85 8C62 0E96  7AC5 2766 5625 0571 34E4"; } ];
   };
   obadz = {
     email = "obadz-nixos@obadz.com";
@@ -18178,7 +18172,7 @@ List of NixOS maintainers.
     github = "obfusk";
     githubId = 1260687;
     name = "FC Stegerman";
-    keys = [{fingerprint = "D5E4 A51D F8D2 55B9 FAC6  A9BB 2F96 07F0 9B36 0F2D";}];
+    keys = [ { fingerprint = "D5E4 A51D F8D2 55B9 FAC6  A9BB 2F96 07F0 9B36 0F2D"; } ];
   };
   obreitwi = {
     email = "oliver@breitwieser.eu";
@@ -18203,7 +18197,7 @@ List of NixOS maintainers.
     github = "ocfox";
     githubId = 47410251;
     name = "ocfox";
-    keys = [{fingerprint = "939E F8A5 CED8 7F50 5BB5  B2D0 24BC 2738 5F70 234F";}];
+    keys = [ { fingerprint = "939E F8A5 CED8 7F50 5BB5  B2D0 24BC 2738 5F70 234F"; } ];
   };
   octodi = {
     name = "octodi";
@@ -18224,7 +18218,7 @@ List of NixOS maintainers.
     github = "oddlama";
     githubId = 31919558;
     name = "oddlama";
-    keys = [{fingerprint = "680A A614 E988 DE3E 84E0  DEFA 503F 6C06 8410 4B0A";}];
+    keys = [ { fingerprint = "680A A614 E988 DE3E 84E0  DEFA 503F 6C06 8410 4B0A"; } ];
   };
   odi = {
     email = "oliver.dunkl@gmail.com";
@@ -18266,7 +18260,7 @@ List of NixOS maintainers.
     github = "ohheyrj";
     name = "ohheyrj";
     githubId = 5339261;
-    keys = [{fingerprint = "4258 3FE7 12E9 6071 E84D  53C7 6E1D A270 0B72 746D";}];
+    keys = [ { fingerprint = "4258 3FE7 12E9 6071 E84D  53C7 6E1D A270 0B72 746D"; } ];
   };
   oida = {
     email = "oida@posteo.de";
@@ -18402,7 +18396,7 @@ List of NixOS maintainers.
     email = "dev@onemoresuza.com";
     github = "onemoresuza";
     githubId = 106456302;
-    keys = [{fingerprint = "6FD3 7E64 11C5 C659 2F34  EDBC 4352 D15F B177 F2A8";}];
+    keys = [ { fingerprint = "6FD3 7E64 11C5 C659 2F34  EDBC 4352 D15F B177 F2A8"; } ];
   };
   onixie = {
     email = "onixie@gmail.com";
@@ -18451,7 +18445,7 @@ List of NixOS maintainers.
     email = "oliverwilkes2006@icloud.com";
     github = "ooliver1";
     githubId = 34910574;
-    keys = [{fingerprint = "D055 8A23 3947 B7A0 F966  B07F 0B41 0348 9833 7273";}];
+    keys = [ { fingerprint = "D055 8A23 3947 B7A0 F966  B07F 0B41 0348 9833 7273"; } ];
   };
   Oops418 = {
     email = "oooopsxxx@gmail.com";
@@ -18494,7 +18488,7 @@ List of NixOS maintainers.
     github = "orhun";
     githubId = 24392180;
     name = "Orhun Parmaksız";
-    keys = [{fingerprint = "165E 0FF7 C48C 226E 1EC3 63A7 F834 2482 4B3E 4B90";}];
+    keys = [ { fingerprint = "165E 0FF7 C48C 226E 1EC3 63A7 F834 2482 4B3E 4B90"; } ];
   };
   orichter = {
     email = "richter-oliver@gmx.net";
@@ -18530,7 +18524,7 @@ List of NixOS maintainers.
     github = "orzklv";
     githubId = 54666588;
     name = "Sokhibjon Orzikulov";
-    keys = [{fingerprint = "00D2 7BC6 8707 0683 FBB9  137C 3C35 D3AF 0DA1 D6A8";}];
+    keys = [ { fingerprint = "00D2 7BC6 8707 0683 FBB9  137C 3C35 D3AF 0DA1 D6A8"; } ];
   };
   osbm = {
     email = "osmanfbayram@gmail.com";
@@ -18568,7 +18562,7 @@ List of NixOS maintainers.
     github = "ostrolucky";
     githubId = 496233;
     name = "Gabriel Ostrolucký";
-    keys = [{fingerprint = "6611 22A7 B778 6E4A E99A  9D6E C79A D015 19EF B134";}];
+    keys = [ { fingerprint = "6611 22A7 B778 6E4A E99A  9D6E C79A D015 19EF B134"; } ];
   };
   otavio = {
     email = "otavio.salvador@ossystems.com.br";
@@ -18606,7 +18600,7 @@ List of NixOS maintainers.
     matrix = "@outfoxxed:outfoxxed.me";
     github = "outfoxxed";
     githubId = 83010835;
-    keys = [{fingerprint = "0181 FF89 4F34 7FCC EB06  5710 4C88 A185 FB89 301E";}];
+    keys = [ { fingerprint = "0181 FF89 4F34 7FCC EB06  5710 4C88 A185 FB89 301E"; } ];
   };
   ovlach = {
     email = "ondrej@vlach.xyz";
@@ -18625,28 +18619,28 @@ List of NixOS maintainers.
     github = "oxalica";
     githubId = 14816024;
     name = "oxalica";
-    keys = [{fingerprint = "F90F FD6D 585C 2BA1 F13D  E8A9 7571 654C F88E 31C2";}];
+    keys = [ { fingerprint = "F90F FD6D 585C 2BA1 F13D  E8A9 7571 654C F88E 31C2"; } ];
   };
   oxapentane = {
     email = "blame@oxapentane.com";
     github = "gshipunov";
     githubId = 1297357;
     name = "Grigory Shipunov";
-    keys = [{fingerprint = "DD09 98E6 CDF2 9453 7FC6  04F9 91FA 5E5B F9AA 901C";}];
+    keys = [ { fingerprint = "DD09 98E6 CDF2 9453 7FC6  04F9 91FA 5E5B F9AA 901C"; } ];
   };
   oxij = {
     email = "oxij@oxij.org";
     github = "oxij";
     githubId = 391919;
     name = "Jan Malakhovski";
-    keys = [{fingerprint = "514B B966 B46E 3565 0508  86E8 0E6C A66E 5C55 7AA8";}];
+    keys = [ { fingerprint = "514B B966 B46E 3565 0508  86E8 0E6C A66E 5C55 7AA8"; } ];
   };
   oxzi = {
     email = "post@0x21.biz";
     github = "oxzi";
     githubId = 8402811;
     name = "Alvar Penning";
-    keys = [{fingerprint = "EB14 4E67 E57D 27E2 B5A4  CD8C F32A 4563 7FA2 5E31";}];
+    keys = [ { fingerprint = "EB14 4E67 E57D 27E2 B5A4  CD8C F32A 4563 7FA2 5E31"; } ];
   };
   oynqr = {
     email = "pd-nixpkgs@3b.pm";
@@ -18721,7 +18715,7 @@ List of NixOS maintainers.
     github = "pagedMov";
     githubId = 19557376;
     name = "Kyler Clay";
-    keys = [{fingerprint = "784B 3623 94E7 8F11 0B9D AE0F 56FD CFA6 2A93 B51E";}];
+    keys = [ { fingerprint = "784B 3623 94E7 8F11 0B9D AE0F 56FD CFA6 2A93 B51E"; } ];
   };
   paholg = {
     email = "paho@paholg.com";
@@ -18771,7 +18765,7 @@ List of NixOS maintainers.
     matrix = "@panchoh:matrix.org";
     github = "panchoh";
     githubId = 471059;
-    keys = [{fingerprint = "4430 F502 8B19 FAF4 A40E  C4E8 11E0 447D 4ABB A7D0";}];
+    keys = [ { fingerprint = "4430 F502 8B19 FAF4 A40E  C4E8 11E0 447D 4ABB A7D0"; } ];
   };
   panda2134 = {
     email = "me+nixpkgs@panda2134.site";
@@ -18896,7 +18890,7 @@ List of NixOS maintainers.
     github = "PatrickDaG";
     githubId = 58092422;
     name = "Patrick";
-    keys = [{fingerprint = "5E4C 3D74 80C2 35FE 2F0B  D23F 7DD6 A72E C899 617D";}];
+    keys = [ { fingerprint = "5E4C 3D74 80C2 35FE 2F0B  D23F 7DD6 A72E C899 617D"; } ];
   };
   patricksjackson = {
     email = "patrick@jackson.dev";
@@ -18909,7 +18903,7 @@ List of NixOS maintainers.
     github = "Patryk27";
     githubId = 3395477;
     name = "Patryk Wychowaniec";
-    keys = [{fingerprint = "196A BFEC 6A1D D1EC 7594  F8D1 F625 47D0 75E0 9767";}];
+    keys = [ { fingerprint = "196A BFEC 6A1D D1EC 7594  F8D1 F625 47D0 75E0 9767"; } ];
   };
   patryk4815 = {
     email = "patryk.sondej@gmail.com";
@@ -18982,7 +18976,7 @@ List of NixOS maintainers.
     github = "pbek";
     githubId = 1798101;
     name = "Patrizio Bekerle";
-    keys = [{fingerprint = "E005 48D5 D6AC 812C AAD2  AFFA 9C42 B05E 5913 60DC";}];
+    keys = [ { fingerprint = "E005 48D5 D6AC 812C AAD2  AFFA 9C42 B05E 5913 60DC"; } ];
   };
   pbeucher = {
     email = "pierre@crafteo.io";
@@ -19157,7 +19151,7 @@ List of NixOS maintainers.
     github = "peterwilli";
     githubId = 1212814;
     name = "Peter Willemsen";
-    keys = [{fingerprint = "A37F D403 88E2 D026 B9F6  9617 5C9D D4BF B96A 28F0";}];
+    keys = [ { fingerprint = "A37F D403 88E2 D026 B9F6  9617 5C9D D4BF B96A 28F0"; } ];
   };
   peti = {
     email = "simons@cryp.to";
@@ -19170,7 +19164,7 @@ List of NixOS maintainers.
     github = "petrkozorezov";
     githubId = 645017;
     name = "Petr Kozorezov";
-    keys = [{fingerprint = "7F1A 353D 3D6D 9CEF 63A9  B5C6 699F 32D5 9999 7C90";}];
+    keys = [ { fingerprint = "7F1A 353D 3D6D 9CEF 63A9  B5C6 699F 32D5 9999 7C90"; } ];
   };
   petrosagg = {
     email = "petrosagg@gmail.com";
@@ -19196,7 +19190,7 @@ List of NixOS maintainers.
     matrix = "@phaer:matrix.org";
     github = "phaer";
     githubId = 101753;
-    keys = [{fingerprint = "5D69 CF04 B7BC 2BC1 A567  9267 00BC F29B 3208 0700";}];
+    keys = [ { fingerprint = "5D69 CF04 B7BC 2BC1 A567  9267 00BC F29B 3208 0700"; } ];
   };
   phanirithvij = {
     name = "Phani Rithvij";
@@ -19211,7 +19205,7 @@ List of NixOS maintainers.
 
     github = "leolavaur";
     githubId = 82591009;
-    keys = [{fingerprint = "7756 E88F 3C6A 47A5 C5F0  CDFB AB54 6777 F93E 20BF";}];
+    keys = [ { fingerprint = "7756 E88F 3C6A 47A5 C5F0  CDFB AB54 6777 F93E 20BF"; } ];
   };
   phdyellow = {
     name = "Phil Dyer";
@@ -19225,7 +19219,7 @@ List of NixOS maintainers.
 
     github = "phfroidmont";
     githubId = 8150907;
-    keys = [{fingerprint = "3AC6 F170 F011 33CE 393B  CD94 BE94 8AFD 7E78 73BE";}];
+    keys = [ { fingerprint = "3AC6 F170 F011 33CE 393B  CD94 BE94 8AFD 7E78 73BE"; } ];
   };
   phijor = {
     name = "Philipp Joram";
@@ -19244,7 +19238,7 @@ List of NixOS maintainers.
     matrix = "@phil8o:matrix.org";
     github = "philclifford";
     githubId = 8797027;
-    keys = [{fingerprint = "FC15 E59F 0CFA 9329 101B  71D9 92F7 A790 E9BA F1F7";}];
+    keys = [ { fingerprint = "FC15 E59F 0CFA 9329 101B  71D9 92F7 A790 E9BA F1F7"; } ];
     name = "Phil Clifford";
   };
   phile314 = {
@@ -19258,7 +19252,7 @@ List of NixOS maintainers.
     name = "Philip de Bruin";
     github = "PhiliPdB";
     githubId = 7051056;
-    keys = [{fingerprint = "01AE 5EC2 39D9 CE4B DDB0  166A 4EC5 5FB7 07DC 24C4";}];
+    keys = [ { fingerprint = "01AE 5EC2 39D9 CE4B DDB0  166A 4EC5 5FB7 07DC 24C4"; } ];
   };
   Philipp-M = {
     email = "philipp@mildenberger.me";
@@ -19416,14 +19410,14 @@ List of NixOS maintainers.
     github = "pingiun";
     githubId = 1576660;
     name = "Jelle Besseling";
-    keys = [{fingerprint = "A3A3 65AE 16ED A7A0 C29C  88F1 9712 452E 8BE3 372E";}];
+    keys = [ { fingerprint = "A3A3 65AE 16ED A7A0 C29C  88F1 9712 452E 8BE3 372E"; } ];
   };
   pinpox = {
     email = "mail@pablo.tools";
     github = "pinpox";
     githubId = 1719781;
     name = "Pablo Ovelleiro Corral";
-    keys = [{fingerprint = "D03B 218C AE77 1F77 D7F9  20D9 823A 6154 4264 08D3";}];
+    keys = [ { fingerprint = "D03B 218C AE77 1F77 D7F9  20D9 823A 6154 4264 08D3"; } ];
   };
   piotrkwiecinski = {
     email = "piokwiecinski+nixpkgs@gmail.com";
@@ -19526,7 +19520,7 @@ List of NixOS maintainers.
     email = "labadens.pierre+nixpkgs@gmail.com";
     github = "plabadens";
     githubId = 4303706;
-    keys = [{fingerprint = "B00F E582 FD3F 0732 EA48  3937 F558 14E4 D687 4375";}];
+    keys = [ { fingerprint = "B00F E582 FD3F 0732 EA48  3937 F558 14E4 D687 4375"; } ];
   };
   pladypus = {
     name = "Peter Loftus";
@@ -19600,7 +19594,7 @@ List of NixOS maintainers.
     github = "pmenke-de";
     githubId = 898922;
     name = "Philipp Menke";
-    keys = [{fingerprint = "ED54 5EFD 64B6 B5AA EC61 8C16 EB7F 2D4C CBE2 3B69";}];
+    keys = [ { fingerprint = "ED54 5EFD 64B6 B5AA EC61 8C16 EB7F 2D4C CBE2 3B69"; } ];
   };
   pmeunier = {
     email = "pierre-etienne.meunier@inria.fr";
@@ -19620,7 +19614,7 @@ List of NixOS maintainers.
     name = "Philip White";
     github = "philipmw";
     githubId = 1379645;
-    keys = [{fingerprint = "9AB0 6C94 C3D1 F9D0 B9D9  A832 BC54 6FB3 B16C 8B0B";}];
+    keys = [ { fingerprint = "9AB0 6C94 C3D1 F9D0 B9D9  A832 BC54 6FB3 B16C 8B0B"; } ];
   };
   pmy = {
     email = "pmy@xqzp.net";
@@ -19657,7 +19651,7 @@ List of NixOS maintainers.
     github = "pnotequalnp";
     githubId = 46154511;
     name = "Kevin Mullins";
-    keys = [{fingerprint = "2CD2 B030 BD22 32EF DF5A  008A 3618 20A4 5DB4 1E9A";}];
+    keys = [ { fingerprint = "2CD2 B030 BD22 32EF DF5A  008A 3618 20A4 5DB4 1E9A"; } ];
   };
   podocarp = {
     email = "xdjiaxd@gmail.com";
@@ -19753,7 +19747,7 @@ List of NixOS maintainers.
     github = "poscat0x04";
     githubId = 53291983;
     name = "Poscat Tarski";
-    keys = [{fingerprint = "48AD DE10 F27B AFB4 7BB0  CCAF 2D25 95A0 0D08 ACE0";}];
+    keys = [ { fingerprint = "48AD DE10 F27B AFB4 7BB0  CCAF 2D25 95A0 0D08 ACE0"; } ];
   };
   posch = {
     email = "tp@fonz.de";
@@ -19771,7 +19765,7 @@ List of NixOS maintainers.
     github = "pouya-abbassi";
     githubId = 8519318;
     name = "Pouya Abbasi";
-    keys = [{fingerprint = "8CC7 EB15 3563 4205 E9C2  AAD9 AF5A 5A4A D4FD 8797";}];
+    keys = [ { fingerprint = "8CC7 EB15 3563 4205 E9C2  AAD9 AF5A 5A4A D4FD 8797"; } ];
   };
   poweredbypie = {
     name = "poweredbypie";
@@ -19814,7 +19808,7 @@ List of NixOS maintainers.
     github = "pradyuman";
     githubId = 9904569;
     name = "Pradyuman Vig";
-    keys = [{fingerprint = "240B 57DE 4271 2480 7CE3  EAC8 4F74 D536 1C4C A31E";}];
+    keys = [ { fingerprint = "240B 57DE 4271 2480 7CE3  EAC8 4F74 D536 1C4C A31E"; } ];
   };
   preisschild = {
     email = "florian@florianstroeger.com";
@@ -19828,7 +19822,7 @@ List of NixOS maintainers.
     matrix = "@presto8:matrix.org";
     github = "presto8";
     githubId = 246631;
-    keys = [{fingerprint = "3E46 7EF1 54AA A1D0 C7DF  A694 E45C B17F 1940 CA52";}];
+    keys = [ { fingerprint = "3E46 7EF1 54AA A1D0 C7DF  A694 E45C B17F 1940 CA52"; } ];
   };
   priegger = {
     email = "philipp@riegger.name";
@@ -19877,7 +19871,7 @@ List of NixOS maintainers.
     matrix = "@princemachiavelli:matrix.org";
     github = "Princemachiavelli";
     githubId = 2730968;
-    keys = [{fingerprint = "DD54 130B ABEC B65C 1F6B  2A38 8312 4F97 A318 EA18";}];
+    keys = [ { fingerprint = "DD54 130B ABEC B65C 1F6B  2A38 8312 4F97 A318 EA18"; } ];
   };
   prit342 = {
     email = "prithak342@gmail.com";
@@ -19926,8 +19920,8 @@ List of NixOS maintainers.
     githubId = 7693005;
     name = "Petr Portnov";
     keys = [
-      {fingerprint = "884B 08D2 8DFF 6209 1857  C1C7 7E8F C8F7 D1BB 84A3";}
-      {fingerprint = "AA96 35AA F392 52BF 0E60  825E 1192 2217 F828 8484";}
+      { fingerprint = "884B 08D2 8DFF 6209 1857  C1C7 7E8F C8F7 D1BB 84A3"; }
+      { fingerprint = "AA96 35AA F392 52BF 0E60  825E 1192 2217 F828 8484"; }
     ];
   };
   progval = {
@@ -19940,7 +19934,7 @@ List of NixOS maintainers.
     name = "ProjectInitiative";
     github = "ProjectInitiative";
     githubId = 6314611;
-    keys = [{fingerprint = "EEC7 53FC EAAA FD9E 4DC0  9BB5 CAEB 4185 C226 D76B";}];
+    keys = [ { fingerprint = "EEC7 53FC EAAA FD9E 4DC0  9BB5 CAEB 4185 C226 D76B"; } ];
   };
   prominentretail = {
     email = "me@jakepark.me";
@@ -19982,7 +19976,7 @@ List of NixOS maintainers.
     github = "prrlvr";
     githubId = 33699501;
     name = "Pierre-Olivier Rey";
-    keys = [{fingerprint = "40A0 78FD 297B 0AC1 E6D8  A119 4D38 49D9 9555 1307";}];
+    keys = [ { fingerprint = "40A0 78FD 297B 0AC1 E6D8  A119 4D38 49D9 9555 1307"; } ];
   };
   prtzl = {
     email = "matej.blagsic@protonmail.com";
@@ -19995,7 +19989,7 @@ List of NixOS maintainers.
     github = "prusnak";
     githubId = 42201;
     name = "Pavol Rusnak";
-    keys = [{fingerprint = "86E6 792F C27B FD47 8860  C110 91F3 B339 B9A0 2A3D";}];
+    keys = [ { fingerprint = "86E6 792F C27B FD47 8860  C110 91F3 B339 B9A0 2A3D"; } ];
   };
   psanford = {
     email = "psanford@sanford.io";
@@ -20009,7 +20003,7 @@ List of NixOS maintainers.
     githubId = 37886;
     name = "Philipp Schmitt";
     matrix = "@pschmitt:one.ems.host";
-    keys = [{fingerprint = "9FBF 2ABF FB37 F7F3 F502  44E5 DC43 9C47 EACB 17F9";}];
+    keys = [ { fingerprint = "9FBF 2ABF FB37 F7F3 F502  44E5 DC43 9C47 EACB 17F9"; } ];
   };
   pshirshov = {
     email = "pshirshov@eml.cc";
@@ -20129,7 +20123,7 @@ List of NixOS maintainers.
   pwnwriter = {
     name = "Nabeen Tiwaree";
     email = "hi@pwnwriter.me";
-    keys = [{fingerprint = "C153 DE7C 0A0D 432E F033  2B0B A524 11EC 5582 DE3A";}];
+    keys = [ { fingerprint = "C153 DE7C 0A0D 432E F033  2B0B A524 11EC 5582 DE3A"; } ];
     github = "pwnwriter";
     githubId = 90331517;
   };
@@ -20150,7 +20144,7 @@ List of NixOS maintainers.
     email = "carter@isons.org";
     github = "pyrotelekinetic";
     githubId = 29682759;
-    keys = [{fingerprint = "5963 78DB 25AA 608D 2743  D466 5D6A D9AE 71B3 F983";}];
+    keys = [ { fingerprint = "5963 78DB 25AA 608D 2743  D466 5D6A D9AE 71B3 F983"; } ];
   };
   pyrox0 = {
     name = "Pyrox";
@@ -20158,7 +20152,7 @@ List of NixOS maintainers.
     matrix = "@pyrox:pyrox.dev";
     github = "pyrox0";
     githubId = 35778371;
-    keys = [{fingerprint = "4CA9 72FB ADC8 1416 0F10  3138 FE1D 8A7D 620C 611F";}];
+    keys = [ { fingerprint = "4CA9 72FB ADC8 1416 0F10  3138 FE1D 8A7D 620C 611F"; } ];
   };
   pyxels = {
     email = "pyxels.dev@gmail.com";
@@ -20190,7 +20184,7 @@ List of NixOS maintainers.
     github = "qbit";
     githubId = 68368;
     matrix = "@qbit:tapenet.org";
-    keys = [{fingerprint = "3586 3350 BFEA C101 DB1A 4AF0 1F81 112D 62A9 ADCE";}];
+    keys = [ { fingerprint = "3586 3350 BFEA C101 DB1A 4AF0 1F81 112D 62A9 ADCE"; } ];
   };
   qdlmcfresh = {
     name = "Philipp Urlbauer";
@@ -20203,7 +20197,7 @@ List of NixOS maintainers.
     email = "development@qf0xb.de";
     github = "QF0xB";
     githubId = 37348361;
-    keys = [{fingerprint = "9036 0B7D B6B7 8B75 E901  3D11 3FF8 C23C 46F2 CC90";}];
+    keys = [ { fingerprint = "9036 0B7D B6B7 8B75 E901  3D11 3FF8 C23C 46F2 CC90"; } ];
   };
   qjoly = {
     email = "github@une-pause-cafe.fr";
@@ -20271,7 +20265,7 @@ List of NixOS maintainers.
     github = "quentinmit";
     githubId = 115761;
     name = "Quentin Smith";
-    keys = [{fingerprint = "1C71 A066 5400 AACD 142E  B1A0 04EE 05A8 FCEF B697";}];
+    keys = [ { fingerprint = "1C71 A066 5400 AACD 142E  B1A0 04EE 05A8 FCEF B697"; } ];
   };
   quentin-m = {
     email = "me+nix@quentin-machu.fr";
@@ -20327,7 +20321,7 @@ List of NixOS maintainers.
     githubId = 2768870;
     name = "Alyssa Ross";
     matrix = "@qyliss:fairydust.space";
-    keys = [{fingerprint = "7573 56D7 79BB B888 773E  415E 736C CDF9 EF51 BD97";}];
+    keys = [ { fingerprint = "7573 56D7 79BB B888 773E  415E 736C CDF9 EF51 BD97"; } ];
   };
   qyriad = {
     email = "qyriad@qyriad.me";
@@ -20347,7 +20341,7 @@ List of NixOS maintainers.
     github = "r17x";
     githubId = 16365952;
     name = "Rin";
-    keys = [{fingerprint = "476A F55D 6378 F878 0709  848A 18F9 F516 1CC0 576C";}];
+    keys = [ { fingerprint = "476A F55D 6378 F878 0709  848A 18F9 F516 1CC0 576C"; } ];
   };
   r3dl3g = {
     email = "redleg@rothfuss-web.de";
@@ -20365,7 +20359,7 @@ List of NixOS maintainers.
     email = "raven6107@gmail.com";
     github = "r4v3n6101";
     githubId = 30029970;
-    keys = [{fingerprint = "FA05 8A29 B45E 06C0 8FE9  4907 05D2 BE42 F3EC D7CC";}];
+    keys = [ { fingerprint = "FA05 8A29 B45E 06C0 8FE9  4907 05D2 BE42 F3EC D7CC"; } ];
   };
   raboof = {
     email = "arnout@bzzt.net";
@@ -20391,7 +20385,7 @@ List of NixOS maintainers.
     email = "pr9@tuta.io";
     github = "rafa-dot-el";
     githubId = 104688305;
-    keys = [{fingerprint = "5F0B 3EAC F1F9 8155 0946 CDF5 469E 3255 A40D 2AD6";}];
+    keys = [ { fingerprint = "5F0B 3EAC F1F9 8155 0946 CDF5 469E 3255 A40D 2AD6"; } ];
   };
   rafaelgg = {
     email = "rafael.garcia.gallego@gmail.com";
@@ -20441,7 +20435,7 @@ List of NixOS maintainers.
     github = "rake5k";
     githubId = 13007345;
     name = "Christian Harke";
-    keys = [{fingerprint = "4EBB 30F1 E89A 541A A7F2 52BE 830A 9728 6309 66F4";}];
+    keys = [ { fingerprint = "4EBB 30F1 E89A 541A A7F2 52BE 830A 9728 6309 66F4"; } ];
   };
   rakesh4g = {
     email = "rakeshgupta4u@gmail.com";
@@ -20467,7 +20461,7 @@ List of NixOS maintainers.
     email = "nix@caseylink.com";
     github = "Ramblurr";
     githubId = 14830;
-    keys = [{fingerprint = "978C 4D08 058B A26E B97C  B518 2078 2DBC ACFA ACDA";}];
+    keys = [ { fingerprint = "978C 4D08 058B A26E B97C  B518 2078 2DBC ACFA ACDA"; } ];
   };
   ramkromberg = {
     email = "ramkromberg@mail.com";
@@ -20488,7 +20482,7 @@ List of NixOS maintainers.
     matrix = "@rane:junkyard.systems";
     github = "digitalrane";
     githubId = 1829286;
-    keys = [{fingerprint = "EBB6 0EE1 488F D04C D922  C039 AE96 1AF5 9D40 10B5";}];
+    keys = [ { fingerprint = "EBB6 0EE1 488F D04C D922  C039 AE96 1AF5 9D40 10B5"; } ];
   };
   ranfdev = {
     email = "ranfdev@gmail.com";
@@ -20552,7 +20546,7 @@ List of NixOS maintainers.
     githubId = 98173832;
     name = "Balthazar Patiachvili";
     matrix = "@ratcornu:skaven.org";
-    keys = [{fingerprint = "1B91 F087 3D06 1319 D3D0  7F91 FA47 BDA2 6048 9ADA";}];
+    keys = [ { fingerprint = "1B91 F087 3D06 1319 D3D0  7F91 FA47 BDA2 6048 9ADA"; } ];
   };
   ratsclub = {
     email = "victor@freire.dev.br";
@@ -20618,7 +20612,7 @@ List of NixOS maintainers.
     name = "Rocky Breslow";
     github = "rbreslow";
     githubId = 1774125;
-    keys = [{fingerprint = "B5B7 BCA0 EE6F F31E 263A  69E3 A0D3 2ACC A38B 88ED";}];
+    keys = [ { fingerprint = "B5B7 BCA0 EE6F F31E 263A  69E3 A0D3 2ACC A38B 88ED"; } ];
   };
   rbrewer = {
     email = "rwb123@gmail.com";
@@ -20649,7 +20643,7 @@ List of NixOS maintainers.
     github = "rconybea";
     githubId = 8570969;
     name = "Roland Conybeare";
-    keys = [{fingerprint = "bw5Cr/4ul1C2UvxopphbZbFI1i5PCSnOmPID7mJ/Ogo";}];
+    keys = [ { fingerprint = "bw5Cr/4ul1C2UvxopphbZbFI1i5PCSnOmPID7mJ/Ogo"; } ];
   };
   rdnetto = {
     email = "rdnetto@gmail.com";
@@ -20671,7 +20665,7 @@ List of NixOS maintainers.
     githubId = 7413633;
     keys = [
       # compare with https://keybase.io/reckenrode
-      {fingerprint = "01D7 5486 3A6D 64EA AC77 0D26 FBF1 9A98 2CCE 0048";}
+      { fingerprint = "01D7 5486 3A6D 64EA AC77 0D26 FBF1 9A98 2CCE 0048"; }
     ];
   };
   redbaron = {
@@ -20781,7 +20775,7 @@ List of NixOS maintainers.
     email = "remy@remysplace.de";
     github = "remyvv";
     githubId = 2862815;
-    keys = [{fingerprint = "1A76 F3A3 F843 2D5F D7E5  D07B 6FD8 F273 5BEB D1FC";}];
+    keys = [ { fingerprint = "1A76 F3A3 F843 2D5F D7E5  D07B 6FD8 F273 5BEB D1FC"; } ];
   };
   renatoGarcia = {
     email = "fgarcia.renato@gmail.com";
@@ -20800,7 +20794,7 @@ List of NixOS maintainers.
     email = "bj.ren.coding@outlook.com";
     github = "rennsax";
     githubId = 93167100;
-    keys = [{fingerprint = "9075 CEF8 9850 D261 6599  641A A2C9 36D5 B88C 139C";}];
+    keys = [ { fingerprint = "9075 CEF8 9850 D261 6599  641A A2C9 36D5 B88C 139C"; } ];
   };
   renpenguin = {
     email = "redpenguin777@yahoo.com";
@@ -20842,7 +20836,7 @@ List of NixOS maintainers.
     name = "Tassilo Tanneberger";
     github = "tanneberger";
     githubId = 32239737;
-    keys = [{fingerprint = "91EB E870 1639 1323 642A  6803 B966 009D 57E6 9CC6";}];
+    keys = [ { fingerprint = "91EB E870 1639 1323 642A  6803 B966 009D 57E6 9CC6"; } ];
   };
   rewine = {
     email = "lhongxu@outlook.com";
@@ -21031,8 +21025,8 @@ List of NixOS maintainers.
     github = "rissson";
     githubId = 18313093;
     keys = [
-      {fingerprint = "8A0E 6A7C 08AB B9DE 67DE  2A13 F6FD 87B1 5C26 3EC9";}
-      {fingerprint = "C0A7 A9BB 115B C857 4D75  EA99 BBB7 A680 1DF1 E03F";}
+      { fingerprint = "8A0E 6A7C 08AB B9DE 67DE  2A13 F6FD 87B1 5C26 3EC9"; }
+      { fingerprint = "C0A7 A9BB 115B C857 4D75  EA99 BBB7 A680 1DF1 E03F"; }
     ];
   };
   ritiek = {
@@ -21042,7 +21036,7 @@ List of NixOS maintainers.
     github = "ritiek";
     githubId = 20314742;
     keys = [
-      {fingerprint = "66FF 6099 7B04 845F F4C0  CB4F EB6F C9F9 FC96 4257";}
+      { fingerprint = "66FF 6099 7B04 845F F4C0  CB4F EB6F C9F9 FC96 4257"; }
     ];
   };
   rixed = {
@@ -21124,7 +21118,7 @@ List of NixOS maintainers.
     github = "rnhmjoj";
     githubId = 2817565;
     name = "Michele Guerini Rocco";
-    keys = [{fingerprint = "92B2 904F D293 C94D C4C9  3E6B BFBA F4C9 75F7 6450";}];
+    keys = [ { fingerprint = "92B2 904F D293 C94D C4C9  3E6B BFBA F4C9 75F7 6450"; } ];
   };
   roastiek = {
     email = "r.dee.b.b@gmail.com";
@@ -21203,7 +21197,7 @@ List of NixOS maintainers.
     email = "nix@ireas.org";
     github = "robinkrahl";
     githubId = 165115;
-    keys = [{fingerprint = "EC7E F0F9 B681 4C24 6236  3842 B755 6972 702A FD45";}];
+    keys = [ { fingerprint = "EC7E F0F9 B681 4C24 6236  3842 B755 6972 702A FD45"; } ];
     name = "Robin Krahl";
   };
   roblabla = {
@@ -21307,7 +21301,7 @@ List of NixOS maintainers.
     github = "Rookeur";
     githubId = 57438432;
     name = "Adrien Langou";
-    keys = [{fingerprint = "3B8F FC41 0094 2CB4 5A2A  7DF2 5A44 DA8F 9071 91B0";}];
+    keys = [ { fingerprint = "3B8F FC41 0094 2CB4 5A2A  7DF2 5A44 DA8F 9071 91B0"; } ];
   };
   roosemberth = {
     email = "roosembert.palacios+nixpkgs@posteo.ch";
@@ -21315,13 +21309,13 @@ List of NixOS maintainers.
     github = "roosemberth";
     githubId = 3621083;
     name = "Roosembert (Roosemberth) Palacios";
-    keys = [{fingerprint = "78D9 1871 D059 663B 6117  7532 CAAA ECE5 C224 2BB7";}];
+    keys = [ { fingerprint = "78D9 1871 D059 663B 6117  7532 CAAA ECE5 C224 2BB7"; } ];
   };
   rople380 = {
     name = "rople380";
     github = "rople380";
     githubId = 55679162;
-    keys = [{fingerprint = "1401 1B63 393D 16C1 AA9C  C521 8526 B757 4A53 6236";}];
+    keys = [ { fingerprint = "1401 1B63 393D 16C1 AA9C  C521 8526 B757 4A53 6236"; } ];
   };
   rorosen = {
     email = "robert.rose@mailbox.org";
@@ -21347,7 +21341,7 @@ List of NixOS maintainers.
     matrix = "@rosscomputerguy:matrix.org";
     github = "RossComputerGuy";
     githubId = 19699320;
-    keys = [{fingerprint = "FD5D F7A8 85BB 378A 0157  5356 B09C 4220 3566 9AF8";}];
+    keys = [ { fingerprint = "FD5D F7A8 85BB 378A 0157  5356 B09C 4220 3566 9AF8"; } ];
   };
   RossSmyth = {
     name = "Ross Smyth";
@@ -21419,14 +21413,14 @@ List of NixOS maintainers.
     github = "rrbutani";
     githubId = 7833358;
     matrix = "@rbutani:matrix.org";
-    keys = [{fingerprint = "7DCA 5615 8AB2 621F 2F32  9FF4 1C7C E491 479F A273";}];
+    keys = [ { fingerprint = "7DCA 5615 8AB2 621F 2F32  9FF4 1C7C E491 479F A273"; } ];
     name = "Rahul Butani";
   };
   rseichter = {
     email = "nixos.org@seichter.de";
     github = "rseichter";
     githubId = 30873939;
-    keys = [{fingerprint = "6AE2 A847 23D5 6D98 5B34  0BC0 8E5F A470 9F69 E911";}];
+    keys = [ { fingerprint = "6AE2 A847 23D5 6D98 5B34  0BC0 8E5F A470 9F69 E911"; } ];
     name = "Ralph Seichter";
   };
   rski = {
@@ -21545,7 +21539,7 @@ List of NixOS maintainers.
     email = "hi@grass.show";
     github = "running-grass";
     githubId = 17241154;
-    keys = [{fingerprint = "5156 0FAB FF32 83EC BC8C  EA13 9344 3660 9397 0138";}];
+    keys = [ { fingerprint = "5156 0FAB FF32 83EC BC8C  EA13 9344 3660 9397 0138"; } ];
   };
   rushmorem = {
     email = "rushmore@webenchanter.com";
@@ -21648,7 +21642,7 @@ List of NixOS maintainers.
     github = "ryane";
     githubId = 7346;
     name = "Ryan Eschinger";
-    keys = [{fingerprint = "E4F4 1EAB BF0F C785 06D8  62EF EF68 CF41 D42A 593D";}];
+    keys = [ { fingerprint = "E4F4 1EAB BF0F C785 06D8  62EF EF68 CF41 D42A 593D"; } ];
   };
   ryangibb = {
     email = "ryan@freumh.org";
@@ -21691,7 +21685,7 @@ List of NixOS maintainers.
     github = "rycee";
     githubId = 798147;
     name = "Robert Helgesson";
-    keys = [{fingerprint = "36CA CF52 D098 CC0E 78FB  0CB1 3573 356C 25C4 24D4";}];
+    keys = [ { fingerprint = "36CA CF52 D098 CC0E 78FB  0CB1 3573 356C 25C4 24D4"; } ];
   };
   ryneeverett = {
     email = "ryneeverett@gmail.com";
@@ -21710,27 +21704,27 @@ List of NixOS maintainers.
     github = "rypervenche";
     githubId = 1411504;
     name = "rypervenche";
-    keys = [{fingerprint = "1198 7A9F 03AE 47F0 4919  E334 6A41 2C4A ECE1 66EF";}];
+    keys = [ { fingerprint = "1198 7A9F 03AE 47F0 4919  E334 6A41 2C4A ECE1 66EF"; } ];
   };
   rytone = {
     email = "max@ryt.one";
     github = "rastertail";
     githubId = 8082305;
     name = "Maxwell Beck";
-    keys = [{fingerprint = "D260 79E3 C2BC 2E43 905B  D057 BB3E FA30 3760 A0DB";}];
+    keys = [ { fingerprint = "D260 79E3 C2BC 2E43 905B  D057 BB3E FA30 3760 A0DB"; } ];
   };
   rytswd = {
     email = "rytswd@gmail.com";
     github = "rytswd";
     githubId = 23435099;
     name = "Ryota";
-    keys = [{fingerprint = "2FAC 1A25 5175 125E F60B  BC04 B89E C8B6 EE43 39C4";}];
+    keys = [ { fingerprint = "2FAC 1A25 5175 125E F60B  BC04 B89E C8B6 EE43 39C4"; } ];
   };
   ryze = {
     name = "Ryze";
     github = "ryze312";
     githubId = 50497128;
-    keys = [{fingerprint = "73D5 BFF5 0AD7 F3C1 AF1A  AC24 9B29 6C5C EAEA AAC1";}];
+    keys = [ { fingerprint = "73D5 BFF5 0AD7 F3C1 AF1A  AC24 9B29 6C5C EAEA AAC1"; } ];
   };
   rzetterberg = {
     email = "richard.zetterberg@gmail.com";
@@ -21758,7 +21752,7 @@ List of NixOS maintainers.
     matrix = "@mark.sagikazar:matrix.org";
     github = "sagikazarmark";
     githubId = 1226384;
-    keys = [{fingerprint = "E628 C811 6FB8 1657 F706  4EA4 F251 ADDC 9D04 1C7E";}];
+    keys = [ { fingerprint = "E628 C811 6FB8 1657 F706  4EA4 F251 ADDC 9D04 1C7E"; } ];
   };
   sailord = {
     name = "Sailord";
@@ -21772,7 +21766,7 @@ List of NixOS maintainers.
     matrix = "@sako:imagisphe.re";
     github = "Sakooooo";
     githubId = 78461130;
-    keys = [{fingerprint = "CA52 EE7B E681 720E 32B6  6792 FE52 FD65 B76E 4751";}];
+    keys = [ { fingerprint = "CA52 EE7B E681 720E 32B6  6792 FE52 FD65 B76E 4751"; } ];
   };
   samalws = {
     email = "sam@samalws.com";
@@ -21838,7 +21832,7 @@ List of NixOS maintainers.
     github = "samlich";
     githubId = 1349989;
     name = "samlich";
-    keys = [{fingerprint = "AE8C 0836 FDF6 3FFC 9580  C588 B156 8953 B193 9F1C";}];
+    keys = [ { fingerprint = "AE8C 0836 FDF6 3FFC 9580  C588 B156 8953 B193 9F1C"; } ];
   };
   samlukeyes123 = {
     email = "samlukeyes123@gmail.com";
@@ -21857,7 +21851,7 @@ List of NixOS maintainers.
     email = "samuel@smartineau.me";
     github = "Samuel-Martineau";
     githubId = 44237969;
-    keys = [{fingerprint = "79A1 CC17 67C7 32B6 A8A2  BF4F 71E0 8761 642D ACD2";}];
+    keys = [ { fingerprint = "79A1 CC17 67C7 32B6 A8A2  BF4F 71E0 8761 642D ACD2"; } ];
   };
   samuela = {
     email = "skainsworth@gmail.com";
@@ -21870,7 +21864,7 @@ List of NixOS maintainers.
     email = "samuele.facenda@gmail.com";
     github = "SamueleFacenda";
     githubId = 92163673;
-    keys = [{fingerprint = "3BA5 A3DB 3239 E2AC 1F3B  68A0 0DB8 3F58 B259 6271";}];
+    keys = [ { fingerprint = "3BA5 A3DB 3239 E2AC 1F3B  68A0 0DB8 3F58 B259 6271"; } ];
   };
   samuelrivas = {
     email = "samuelrivas@gmail.com";
@@ -21895,7 +21889,7 @@ List of NixOS maintainers.
     email = "samyak201@gmail.com";
     github = "Samyak2";
     githubId = 34161949;
-    keys = [{fingerprint = "155C F413 0129 C058 9A5F  5524 3658 73F2 F0C6 153B";}];
+    keys = [ { fingerprint = "155C F413 0129 C058 9A5F  5524 3658 73F2 F0C6 153B"; } ];
   };
   sander = {
     email = "s.vanderburg@tudelft.nl";
@@ -21938,7 +21932,7 @@ List of NixOS maintainers.
     github = "sascha8a";
     githubId = 6937965;
     name = "Alexander Lampalzer";
-    keys = [{fingerprint = "0350 3136 E22C C561 30E3 A4AE 2087 9CCA CD5C D670";}];
+    keys = [ { fingerprint = "0350 3136 E22C C561 30E3 A4AE 2087 9CCA CD5C D670"; } ];
   };
   saschagrunert = {
     email = "mail@saschagrunert.de";
@@ -22099,7 +22093,7 @@ List of NixOS maintainers.
     name = "Jamie Quigley";
     github = "Sciencentistguy";
     githubId = 4983935;
-    keys = [{fingerprint = "30BB FF3F AB0B BB3E 0435  F83C 8E8F F66E 2AE8 D970";}];
+    keys = [ { fingerprint = "30BB FF3F AB0B BB3E 0435  F83C 8E8F F66E 2AE8 D970"; } ];
   };
   scientiac = {
     email = "iac@scientiac.space";
@@ -22156,7 +22150,7 @@ List of NixOS maintainers.
     matrix = "@Scrumplex:duckhub.io";
     github = "Scrumplex";
     githubId = 11587657;
-    keys = [{fingerprint = "E173 237A C782 296D 98F5  ADAC E13D FD4B 4712 7951";}];
+    keys = [ { fingerprint = "E173 237A C782 296D 98F5  ADAC E13D FD4B 4712 7951"; } ];
   };
   scvalex = {
     name = "Alexandru Scvorțov";
@@ -22229,14 +22223,14 @@ List of NixOS maintainers.
     github = "seberm";
     githubId = 212597;
     name = "Otto Sabart";
-    keys = [{fingerprint = "0AF6 4C3B 1F12 14B3 8C8C  5786 1FA2 DBE6 7438 7CC3";}];
+    keys = [ { fingerprint = "0AF6 4C3B 1F12 14B3 8C8C  5786 1FA2 DBE6 7438 7CC3"; } ];
   };
   sebrut = {
     email = "kontakt@sebastian-rutofski.de";
     github = "sebrut";
     githubId = 3962409;
     name = "Sebastian Rutofski";
-    keys = [{fingerprint = "F1D4 8061 2830 3AF6 42DC  3867 C37F 3374 2A95 C547";}];
+    keys = [ { fingerprint = "F1D4 8061 2830 3AF6 42DC  3867 C37F 3374 2A95 C547"; } ];
   };
   sebtm = {
     email = "mail@sebastian-sellmeier.de";
@@ -22256,7 +22250,7 @@ List of NixOS maintainers.
     matrix = "@sef:exotic.sh";
     github = "sefidel";
     githubId = 71049646;
-    keys = [{fingerprint = "8BDF DFB5 6842 2393 82A0  441B 9238 BC70 9E05 516A";}];
+    keys = [ { fingerprint = "8BDF DFB5 6842 2393 82A0  441B 9238 BC70 9E05 516A"; } ];
   };
   sehqlr = {
     name = "Sam Hatfield";
@@ -22336,7 +22330,7 @@ List of NixOS maintainers.
     email = "sephi@fhtagn.top";
     github = "sephii";
     githubId = 754333;
-    keys = [{fingerprint = "2A9D 8E76 5EE2 237D 7B6B  A2A5 4228 AB9E C061 2ADA";}];
+    keys = [ { fingerprint = "2A9D 8E76 5EE2 237D 7B6B  A2A5 4228 AB9E C061 2ADA"; } ];
   };
   sepi = {
     email = "raffael@mancini.lu";
@@ -22362,7 +22356,7 @@ List of NixOS maintainers.
     matrix = "@septem9er:fairydust.space";
     github = "septem9er";
     githubId = 33379902;
-    keys = [{fingerprint = "C408 07F9 8677 3D98 EFF3 0980 355A 9AFB FD8E AD33";}];
+    keys = [ { fingerprint = "C408 07F9 8677 3D98 EFF3 0980 355A 9AFB FD8E AD33"; } ];
   };
   seqizz = {
     email = "seqizz@gmail.com";
@@ -22398,7 +22392,7 @@ List of NixOS maintainers.
     github = "servalcatty";
     githubId = 51969817;
     name = "Serval";
-    keys = [{fingerprint = "A317 37B3 693C 921B 480C  C629 4A2A AAA3 82F8 294C";}];
+    keys = [ { fingerprint = "A317 37B3 693C 921B 480C  C629 4A2A AAA3 82F8 294C"; } ];
   };
   sestrella = {
     email = "sestrella.me@gmail.com";
@@ -22411,7 +22405,7 @@ List of NixOS maintainers.
     email = "sable@seyleri.us";
     github = "seylerius";
     githubId = 1145981;
-    keys = [{fingerprint = "7246 B6E1 ABB9 9A48 4395  FD11 DC26 B921 A9E9 DBDE";}];
+    keys = [ { fingerprint = "7246 B6E1 ABB9 9A48 4395  FD11 DC26 B921 A9E9 DBDE"; } ];
   };
   sfrijters = {
     email = "sfrijters@gmail.com";
@@ -22473,7 +22467,7 @@ List of NixOS maintainers.
     github = "ShadowRZ";
     githubId = 23130178;
     name = "夜坂雅";
-    keys = [{fingerprint = "3237 D49E 8F81 5A45 2133  64EA 4FF3 5790 F405 53A9";}];
+    keys = [ { fingerprint = "3237 D49E 8F81 5A45 2133  64EA 4FF3 5790 F405 53A9"; } ];
   };
   shadows_withal = {
     email = "shadows@with.al";
@@ -22553,7 +22547,7 @@ List of NixOS maintainers.
     github = "shayne";
     githubId = 79330;
     name = "Shayne Sweeney";
-    keys = [{fingerprint = "AFCB 29A0 F12E F367 9575  DABE 69DA 13E8 6BF4 03B0";}];
+    keys = [ { fingerprint = "AFCB 29A0 F12E F367 9575  DABE 69DA 13E8 6BF4 03B0"; } ];
   };
   shazow = {
     email = "andrey.petrov@shazow.net";
@@ -22627,7 +22621,7 @@ List of NixOS maintainers.
     name = "Shiryel";
     github = "shiryel";
     githubId = 35617139;
-    keys = [{fingerprint = "AB63 4CD9 3322 BD42 6231  F764 C404 1EA6 B326 33DE";}];
+    keys = [ { fingerprint = "AB63 4CD9 3322 BD42 6231  F764 C404 1EA6 B326 33DE"; } ];
   };
   shivaraj-bh = {
     email = "sbh69840@gmail.com";
@@ -22688,7 +22682,7 @@ List of NixOS maintainers.
     email = "shreerammodi10@gmail.com";
     github = "shrimpram";
     githubId = 67710369;
-    keys = [{fingerprint = "EA88 EA07 26E9 6CBF 6365  3966 163B 16EE 76ED 24CE";}];
+    keys = [ { fingerprint = "EA88 EA07 26E9 6CBF 6365  3966 163B 16EE 76ED 24CE"; } ];
   };
   shved = {
     name = "Yury Shvedov";
@@ -22768,7 +22762,7 @@ List of NixOS maintainers.
     matrix = "@sigmasquadron:matrix.org";
     github = "SigmaSquadron";
     githubId = 174749595;
-    keys = [{fingerprint = "E3CD E225 47C6 2DB6 6CCD  BC06 CC3A E2EA 0000 0000";}];
+    keys = [ { fingerprint = "E3CD E225 47C6 2DB6 6CCD  BC06 CC3A E2EA 0000 0000"; } ];
   };
   sigmike = {
     email = "mike+nixpkgs@lepton.fr";
@@ -22782,7 +22776,7 @@ List of NixOS maintainers.
     github = "sikmir";
     githubId = 688044;
     name = "Nikolay Korotkiy";
-    keys = [{fingerprint = "ADF4 C13D 0E36 1240 BD01  9B51 D1DE 6D7F 6936 63A5";}];
+    keys = [ { fingerprint = "ADF4 C13D 0E36 1240 BD01  9B51 D1DE 6D7F 6936 63A5"; } ];
   };
   silky = {
     name = "Noon van der Silk";
@@ -22796,7 +22790,7 @@ List of NixOS maintainers.
     matrix = "@sils:vhack.eu";
     github = "s1ls";
     githubId = 91412114;
-    keys = [{fingerprint = "C1DA A551 B422 7A6F 3FD9  6B3A 467B 7D12 9EA7 3AC9";}];
+    keys = [ { fingerprint = "C1DA A551 B422 7A6F 3FD9  6B3A 467B 7D12 9EA7 3AC9"; } ];
   };
   silvanshade = {
     github = "silvanshade";
@@ -22891,7 +22885,7 @@ List of NixOS maintainers.
     github = "siriobalmelli";
     githubId = 23038812;
     name = "Sirio Balmelli";
-    keys = [{fingerprint = "B234 EFD4 2B42 FE81 EE4D  7627 F72C 4A88 7F9A 24CA";}];
+    keys = [ { fingerprint = "B234 EFD4 2B42 FE81 EE4D  7627 F72C 4A88 7F9A 24CA"; } ];
   };
   sironheart = {
     email = "git@beisenherz.dev";
@@ -22958,7 +22952,7 @@ List of NixOS maintainers.
     email = "steven.keuchel@gmail.com";
     github = "skeuchel";
     githubId = 617130;
-    keys = [{fingerprint = "C4F7 46C7 B560 38D8 210F  0288 5877 DEE9 7428 557F";}];
+    keys = [ { fingerprint = "C4F7 46C7 B560 38D8 210F  0288 5877 DEE9 7428 557F"; } ];
   };
   skovati = {
     github = "skovati";
@@ -23023,21 +23017,21 @@ List of NixOS maintainers.
     github = "slotThe";
     matrix = "@slot-:matrix.org";
     githubId = 50166980;
-    keys = [{fingerprint = "4896 FB6C 9528 46C3 414C 2475 C927 DE8C 7DFD 57B8";}];
+    keys = [ { fingerprint = "4896 FB6C 9528 46C3 414C 2475 C927 DE8C 7DFD 57B8"; } ];
   };
   slwst = {
     email = "email@slw.st";
     github = "slwst";
     githubId = 11047377;
     name = "slwst";
-    keys = [{fingerprint = "6CEB 4A2F E6DC C345 1B2B  4733 AD52 C5FB 3EFE CC7A";}];
+    keys = [ { fingerprint = "6CEB 4A2F E6DC C345 1B2B  4733 AD52 C5FB 3EFE CC7A"; } ];
   };
   smakarov = {
     email = "setser200018@gmail.com";
     github = "SeTSeR";
     githubId = 12733495;
     name = "Sergey Makarov";
-    keys = [{fingerprint = "6F8A 18AE 4101 103F 3C54  24B9 6AA2 3A11 93B7 064B";}];
+    keys = [ { fingerprint = "6F8A 18AE 4101 103F 3C54  24B9 6AA2 3A11 93B7 064B"; } ];
   };
   smancill = {
     email = "smancill@smancill.dev";
@@ -23050,7 +23044,7 @@ List of NixOS maintainers.
     github = "smaret";
     githubId = 95471;
     name = "Sébastien Maret";
-    keys = [{fingerprint = "4242 834C D401 86EF 8281  4093 86E3 0E5A 0F5F C59C";}];
+    keys = [ { fingerprint = "4242 834C D401 86EF 8281  4093 86E3 0E5A 0F5F C59C"; } ];
   };
   smasher164 = {
     email = "aindurti@gmail.com";
@@ -23082,7 +23076,7 @@ List of NixOS maintainers.
     email = "mason.bourgeois@gmail.com";
     github = "Smona";
     githubId = 7091399;
-    keys = [{fingerprint = "897E 6BE3 0345 B43D CADD  05B7 290F CF08 1AED B3EC";}];
+    keys = [ { fingerprint = "897E 6BE3 0345 B43D CADD  05B7 290F CF08 1AED B3EC"; } ];
   };
   smonson = {
     name = "Samuel Monson";
@@ -23144,7 +23138,7 @@ List of NixOS maintainers.
     github = "snf1k";
     githubId = 149651684;
     matrix = "@snowflake:mozilla.org";
-    keys = [{fingerprint = "8223 7B6F 2FF4 8F16 B652  6CA3 934F 9E5F 9701 2C0B";}];
+    keys = [ { fingerprint = "8223 7B6F 2FF4 8F16 B652  6CA3 934F 9E5F 9701 2C0B"; } ];
   };
   snpschaaf = {
     email = "philipe.schaaf@secunet.com";
@@ -23193,7 +23187,7 @@ List of NixOS maintainers.
     name = "Soham S Gumaste";
     github = "SohamG";
     githubId = 7116239;
-    keys = [{fingerprint = "E067 520F 5EF2 C175 3F60  50C0 BA46 725F 6A26 7442";}];
+    keys = [ { fingerprint = "E067 520F 5EF2 C175 3F60  50C0 BA46 725F 6A26 7442"; } ];
   };
   solson = {
     email = "scott@solson.me";
@@ -23264,7 +23258,7 @@ List of NixOS maintainers.
     matrix = "@soywod:matrix.org";
     github = "soywod";
     githubId = 10437171;
-    keys = [{fingerprint = "75F0 AB7C FE01 D077 AEE6  CAFD 353E 4A18 EE0F AB72";}];
+    keys = [ { fingerprint = "75F0 AB7C FE01 D077 AEE6  CAFD 353E 4A18 EE0F AB72"; } ];
   };
   spacedentist = {
     email = "sp@cedenti.st";
@@ -23326,7 +23320,7 @@ List of NixOS maintainers.
     email = "bintangadiputrapratama@gmail.com";
     github = "spitulax";
     githubId = 96517350;
-    keys = [{fingerprint = "652F FAAD 5CB8 AF1D 3F96  9521 929E D6C4 0414 D3F5";}];
+    keys = [ { fingerprint = "652F FAAD 5CB8 AF1D 3F96  9521 929E D6C4 0414 D3F5"; } ];
   };
   spk = {
     email = "laurent@spkdev.net";
@@ -23344,7 +23338,7 @@ List of NixOS maintainers.
     github = "sportshead";
     githubId = 32637656;
     name = "sportshead";
-    keys = [{fingerprint = "A6B6 D031 782E BDF7 631A  8E7E A874 DB2C BFD3 CFD0";}];
+    keys = [ { fingerprint = "A6B6 D031 782E BDF7 631A  8E7E A874 DB2C BFD3 CFD0"; } ];
   };
   sprock = {
     email = "rmason@mun.ca";
@@ -23448,7 +23442,7 @@ List of NixOS maintainers.
     email = "starcraft66@gmail.com";
     github = "starcraft66";
     githubId = 1858154;
-    keys = [{fingerprint = "8597 4506 EC69 5392 0443  0805 9D98 CDAC FF04 FD78";}];
+    keys = [ { fingerprint = "8597 4506 EC69 5392 0443  0805 9D98 CDAC FF04 FD78"; } ];
   };
   stargate01 = {
     email = "christoph.honal@web.de";
@@ -23522,7 +23516,7 @@ List of NixOS maintainers.
     matrix = "@steinybot:matrix.org";
     github = "steinybot";
     githubId = 4659562;
-    keys = [{fingerprint = "2709 1DEC CC42 4635 4299  569C 21DE 1CAE 5976 2A0F";}];
+    keys = [ { fingerprint = "2709 1DEC CC42 4635 4299  569C 21DE 1CAE 5976 2A0F"; } ];
   };
   stelcodes = {
     email = "stel@stel.codes";
@@ -23535,14 +23529,14 @@ List of NixOS maintainers.
     email = "homicide@disroot.org";
     github = "stellessia";
     githubId = 81514356;
-    keys = [{fingerprint = "38E8 7F79 AE86 CA98 F8BC  45F8 1060 00A0 5E5B DB90";}];
+    keys = [ { fingerprint = "38E8 7F79 AE86 CA98 F8BC  45F8 1060 00A0 5E5B DB90"; } ];
   };
   stepbrobd = {
     name = "Yifei Sun";
     email = "ysun@hey.com";
     github = "stepbrobd";
     githubId = 81826728;
-    keys = [{fingerprint = "AC7C 52E6 BA2F E8DE 8F0F  5D78 D973 170F 9B86 DB70";}];
+    keys = [ { fingerprint = "AC7C 52E6 BA2F E8DE 8F0F  5D78 D973 170F 9B86 DB70"; } ];
   };
   stephank = {
     email = "nix@stephank.nl";
@@ -23556,7 +23550,7 @@ List of NixOS maintainers.
     email = "stephen.huan@cgdct.moe";
     github = "stephen-huan";
     githubId = 20411956;
-    keys = [{fingerprint = "EA6E 2794 8C7D BF5D 0DF0  85A1 0FBC 2E3B A99D D60E";}];
+    keys = [ { fingerprint = "EA6E 2794 8C7D BF5D 0DF0  85A1 0FBC 2E3B A99D D60E"; } ];
   };
   stephenmw = {
     email = "stephen@q5comm.com";
@@ -23586,7 +23580,7 @@ List of NixOS maintainers.
     email = "steven@steshaw.org";
     github = "steshaw";
     githubId = 45735;
-    keys = [{fingerprint = "0AFE 77F7 474D 1596 EE55  7A29 1D9A 17DF D23D CB91";}];
+    keys = [ { fingerprint = "0AFE 77F7 474D 1596 EE55  7A29 1D9A 17DF D23D CB91"; } ];
   };
   stesie = {
     email = "stesie@brokenpipe.de";
@@ -23623,7 +23617,7 @@ List of NixOS maintainers.
     github = "stevestreza";
     githubId = 28552;
     name = "Steve Streza";
-    keys = [{fingerprint = "DFED 4E42 34E7 348C 57D4  6568 C4DC 30F8 5ABC 6FA1";}];
+    keys = [ { fingerprint = "DFED 4E42 34E7 348C 57D4  6568 C4DC 30F8 5ABC 6FA1"; } ];
   };
   stianlagstad = {
     email = "stianlagstad@gmail.com";
@@ -23642,7 +23636,7 @@ List of NixOS maintainers.
     github = "StillerHarpo";
     githubId = 25526706;
     name = "Florian Engel";
-    keys = [{fingerprint = "4E2D9B26940E0DABF376B7AF76762421D45837DE";}];
+    keys = [ { fingerprint = "4E2D9B26940E0DABF376B7AF76762421D45837DE"; } ];
     matrix = "@qe7ftcyrpg:matrix.org";
   };
   stites = {
@@ -23705,7 +23699,7 @@ List of NixOS maintainers.
     matrix = "@stv0ge:matrix.org";
     github = "stv0g";
     githubId = 285829;
-    keys = [{fingerprint = "09BE 3BAE 8D55 D4CD 8579  285A 9675 EAC3 4897 E6E2";}];
+    keys = [ { fingerprint = "09BE 3BAE 8D55 D4CD 8579  285A 9675 EAC3 4897 E6E2"; } ];
   };
   SubhrajyotiSen = {
     email = "subhrajyoti12@gmail.com";
@@ -23717,7 +23711,7 @@ List of NixOS maintainers.
     github = "sudoforge";
     githubId = 3893293;
     name = "sudoforge";
-    keys = [{fingerprint = "7EBCE51F278D30AE1C34036341BF61468C327D5A";}];
+    keys = [ { fingerprint = "7EBCE51F278D30AE1C34036341BF61468C327D5A"; } ];
   };
   sudosubin = {
     email = "sudosubin@gmail.com";
@@ -23960,7 +23954,7 @@ List of NixOS maintainers.
     github = "t4ccer";
     githubId = 64430288;
     name = "Tomasz Maciosowski";
-    keys = [{fingerprint = "6866 981C 4992 4D64 D154  E1AC 19E5 A2D8 B1E4 3F19";}];
+    keys = [ { fingerprint = "6866 981C 4992 4D64 D154  E1AC 19E5 A2D8 B1E4 3F19"; } ];
   };
   t4sm5n = {
     email = "t4sm5n@gmail.com";
@@ -23993,17 +23987,17 @@ List of NixOS maintainers.
     name = "Taha Yassine";
   };
   tahlonbrahic = {
-    name = "Tahlon Brahic";
     email = "tahlonbrahic@proton.me";
     github = "tahlonbrahic";
     githubId = 104690672;
+    name = "Tahlon Brahic";
   };
   taikx4 = {
     email = "taikx4@taikx4szlaj2rsdupcwabg35inbny4jk322ngeb7qwbbhd5i55nf5yyd.onion";
     github = "taikx4";
     githubId = 94917129;
     name = "taikx4";
-    keys = [{fingerprint = "6B02 8103 C4E5 F68C D77C  9E54 CCD5 2C7B 37BB 837E";}];
+    keys = [ { fingerprint = "6B02 8103 C4E5 F68C D77C  9E54 CCD5 2C7B 37BB 837E"; } ];
   };
   tailhook = {
     email = "paul@colomiets.name";
@@ -24189,7 +24183,7 @@ List of NixOS maintainers.
     email = "contact@tchekda.fr";
     github = "Tchekda";
     githubId = 23559888;
-    keys = [{fingerprint = "44CE A8DD 3B31 49CD 6246  9D8F D0A0 07ED A4EA DA0F";}];
+    keys = [ { fingerprint = "44CE A8DD 3B31 49CD 6246  9D8F D0A0 07ED A4EA DA0F"; } ];
     name = "David Tchekachev";
   };
   tcheronneau = {
@@ -24268,7 +24262,7 @@ List of NixOS maintainers.
     matrix = "@tejing:matrix.org";
     github = "tejing1";
     githubId = 5663576;
-    keys = [{fingerprint = "6F0F D43B 80E5 583E 60FC  51DC 4936 D067 EB12 AB32";}];
+    keys = [ { fingerprint = "6F0F D43B 80E5 583E 60FC  51DC 4936 D067 EB12 AB32"; } ];
   };
   telotortium = {
     email = "rirelan@gmail.com";
@@ -24330,14 +24324,14 @@ List of NixOS maintainers.
     email = "terry@terryg.org";
     github = "TerryGarcia";
     githubId = 159372832;
-    keys = [{fingerprint = "6F54 C08C 37C8 EC78 15FA  0D01 A721 8CBA 2D80 15C3";}];
+    keys = [ { fingerprint = "6F54 C08C 37C8 EC78 15FA  0D01 A721 8CBA 2D80 15C3"; } ];
   };
   Tert0 = {
     name = "Tert0";
     github = "Tert0";
     githubId = 62036464;
     email = "tert0byte@gmail.com";
-    keys = [{fingerprint = "F899 D3B5 00BF 98AE 9097  F616 7069 D89F 9E5C 97ED";}];
+    keys = [ { fingerprint = "F899 D3B5 00BF 98AE 9097  F616 7069 D89F 9E5C 97ED"; } ];
   };
   tesq0 = {
     email = "mikolaj.galkowski@gmail.com";
@@ -24361,7 +24355,7 @@ List of NixOS maintainers.
     email = "anton@tetov.se";
     github = "tetov";
     githubId = 14882117;
-    keys = [{fingerprint = "2B4D 0035 AFF0 F7DA CE5B  29D7 337D DB57 4A88 34DB";}];
+    keys = [ { fingerprint = "2B4D 0035 AFF0 F7DA CE5B  29D7 337D DB57 4A88 34DB"; } ];
     name = "Anton Tetov";
   };
   teutat3s = {
@@ -24370,7 +24364,7 @@ List of NixOS maintainers.
     github = "teutat3s";
     githubId = 10206665;
     name = "teutat3s";
-    keys = [{fingerprint = "81A1 1C61 F413 8C84 9139  A4FA 18DA E600 A6BB E705";}];
+    keys = [ { fingerprint = "81A1 1C61 F413 8C84 9139  A4FA 18DA E600 A6BB E705"; } ];
   };
   tex = {
     email = "milan.svoboda@centrum.cz";
@@ -24450,7 +24444,7 @@ List of NixOS maintainers.
     matrix = "@thbltp:matrix.org";
     github = "thblt";
     githubId = 2453136;
-    keys = [{fingerprint = "D2A2 F0A1 E7A8 5E6F B711  DEE5 63A4 4817 A52E AB7B";}];
+    keys = [ { fingerprint = "D2A2 F0A1 E7A8 5E6F B711  DEE5 63A4 4817 A52E AB7B"; } ];
   };
   the-argus = {
     email = "i.mcfarlane2002@gmail.com";
@@ -24464,7 +24458,7 @@ List of NixOS maintainers.
     email = "dev@theaninova.de";
     github = "Theaninova";
     githubId = 19289296;
-    keys = [{fingerprint = "6C9E EFC5 1AE0 0131 78DE  B9C8 68FF FB1E C187 88CA";}];
+    keys = [ { fingerprint = "6C9E EFC5 1AE0 0131 78DE  B9C8 68FF FB1E C187 88CA"; } ];
   };
   TheBrainScrambler = {
     email = "esthromeris@riseup.net";
@@ -24478,14 +24472,14 @@ List of NixOS maintainers.
     matrix = "@capypara:matrix.org";
     github = "theCapypara";
     githubId = 3512122;
-    keys = [{fingerprint = "5F29 132D EFA8 5DA0 B598  5BF2 5941 754C 1CDE 33BB";}];
+    keys = [ { fingerprint = "5F29 132D EFA8 5DA0 B598  5BF2 5941 754C 1CDE 33BB"; } ];
   };
   TheColorman = {
     name = "colorman";
     email = "nixpkgs@colorman.me";
     github = "TheColorman";
     githubId = 18369995;
-    keys = [{fingerprint = "3D8C A43C FBA2 5D28 0196  19F0 AB11 0475 B417 291D";}];
+    keys = [ { fingerprint = "3D8C A43C FBA2 5D28 0196  19F0 AB11 0475 B417 291D"; } ];
   };
   thedavidmeister = {
     email = "thedavidmeister@gmail.com";
@@ -24523,7 +24517,7 @@ List of NixOS maintainers.
     email = "anisimovkosta19@gmail.com";
     github = "TheKostins";
     githubId = 39405421;
-    keys = [{fingerprint = "B216 7B33 E248 097F D82A  991D C94D 589A 4D0D CDD2";}];
+    keys = [ { fingerprint = "B216 7B33 E248 097F D82A  991D C94D 589A 4D0D CDD2"; } ];
   };
   thelegy = {
     email = "mail+nixos@0jb.de";
@@ -24560,7 +24554,7 @@ List of NixOS maintainers.
     email = "theo1.bori@epitech.eu";
     github = "theobori";
     githubId = 71843723;
-    keys = [{fingerprint = "EEFB CC3A C529 CFD1 943D  A75C BDD5 7BE9 9D55 5965";}];
+    keys = [ { fingerprint = "EEFB CC3A C529 CFD1 943D  A75C BDD5 7BE9 9D55 5965"; } ];
   };
   theoparis = {
     email = "theo@tinted.dev";
@@ -24573,7 +24567,7 @@ List of NixOS maintainers.
     email = "tpzker@thepuzzlemaker.info";
     github = "ThePuzzlemaker";
     githubId = 12666617;
-    keys = [{fingerprint = "7095 C20A 9224 3DB6 5177  07B0 968C D9D7 1C9F BB6C";}];
+    keys = [ { fingerprint = "7095 C20A 9224 3DB6 5177  07B0 968C D9D7 1C9F BB6C"; } ];
   };
   therealansh = {
     email = "tyagiansh23@gmail.com";
@@ -24592,7 +24586,7 @@ List of NixOS maintainers.
     github = "rouven0";
     githubId = 72568063;
     name = "Rouven Seifert";
-    keys = [{fingerprint = "1169 87A8 DD3F 78FF 8601  BF4D B95E 8FE6 B11C 4D09";}];
+    keys = [ { fingerprint = "1169 87A8 DD3F 78FF 8601  BF4D B95E 8FE6 B11C 4D09"; } ];
   };
   theredstonedev = {
     email = "theredstonedev@devellight.space";
@@ -24617,7 +24611,7 @@ List of NixOS maintainers.
     email = "me@thesola.io";
     github = "Thesola10";
     githubId = 7287268;
-    keys = [{fingerprint = "1D05 13A6 1AC4 0D8D C6D6  5F2C 8924 5619 BEBB 95BA";}];
+    keys = [ { fingerprint = "1D05 13A6 1AC4 0D8D C6D6  5F2C 8924 5619 BEBB 95BA"; } ];
     name = "Karim Vergnes";
   };
   thetallestjj = {
@@ -24626,27 +24620,12 @@ List of NixOS maintainers.
     githubId = 6579555;
     name = "Jeroen Jetten";
   };
-  thetaoofsu = {
-    email = "TheTaoOfSu@protonmail.com";
-    github = "TheTaoOfSu";
-    githubId = 45526311;
-    name = "TheTaoOfSu";
-  };
   theuni = {
     email = "ct@flyingcircus.io";
     github = "ctheune";
     githubId = 1220572;
     name = "Christian Theune";
   };
-  thevar1able = {
-    email = "var1able+nixpkgs@var1able.network";
-    github = "thevar1able";
-    githubId = 875885;
-    name = "Konstantin Bogdanov";
-    keys = [
-      {fingerprint = "3221 7A73 EB95 0E9E E550  36A3 DB39 9448 D9FE 52F1";}
-    ];
-  };
   theverygaming = {
     name = "theverygaming";
     github = "theverygaming";
@@ -24791,7 +24770,7 @@ List of NixOS maintainers.
     github = "Thunderbottom";
     githubId = 11243138;
     name = "Chinmay D. Pai";
-    keys = [{fingerprint = "7F3E EEAA EE66 93CC 8782  042A 7550 7BE2 56F4 0CED";}];
+    keys = [ { fingerprint = "7F3E EEAA EE66 93CC 8782  042A 7550 7BE2 56F4 0CED"; } ];
   };
   thyol = {
     name = "thyol";
@@ -24915,7 +24894,7 @@ List of NixOS maintainers.
     github = "titaniumtown";
     githubId = 11786225;
     matrix = "@titaniumtown:envs.net";
-    keys = [{fingerprint = "D15E 4754 FE1A EDA1 5A6D  4702 9AB2 8AC1 0ECE 533D";}];
+    keys = [ { fingerprint = "D15E 4754 FE1A EDA1 5A6D  4702 9AB2 8AC1 0ECE 533D"; } ];
   };
   tjkeller = {
     email = "tjk@tjkeller.xyz";
@@ -24929,14 +24908,14 @@ List of NixOS maintainers.
     name = "Theodore Ni";
     github = "tjni";
     githubId = 3806110;
-    keys = [{fingerprint = "4384 B8E1 299F C028 1641  7B8F EC30 EFBE FA7E 84A4";}];
+    keys = [ { fingerprint = "4384 B8E1 299F C028 1641  7B8F EC30 EFBE FA7E 84A4"; } ];
   };
   tkerber = {
     email = "tk@drwx.org";
     github = "tkerber";
     githubId = 5722198;
     name = "Thomas Kerber";
-    keys = [{fingerprint = "556A 403F B0A2 D423 F656  3424 8489 B911 F9ED 617B";}];
+    keys = [ { fingerprint = "556A 403F B0A2 D423 F656  3424 8489 B911 F9ED 617B"; } ];
   };
   tljuniper = {
     email = "tljuniper1@gmail.com";
@@ -25005,7 +24984,7 @@ List of NixOS maintainers.
     github = "toastal";
     githubId = 561087;
     name = "toastal";
-    keys = [{fingerprint = "7944 74B7 D236 DAB9 C9EF  E7F9 5CCE 6F14 66D4 7C9E";}];
+    keys = [ { fingerprint = "7944 74B7 D236 DAB9 C9EF  E7F9 5CCE 6F14 66D4 7C9E"; } ];
   };
   toasteruwu = {
     email = "Aki@ToasterUwU.com";
@@ -25054,7 +25033,7 @@ List of NixOS maintainers.
     githubId = 62384384;
     matrix = "@tomasajt:matrix.org";
     name = "TomaSajt";
-    keys = [{fingerprint = "8CA9 8016 F44D B717 5B44  6032 F011 163C 0501 22A1";}];
+    keys = [ { fingerprint = "8CA9 8016 F44D B717 5B44  6032 F011 163C 0501 22A1"; } ];
   };
   tomaskala = {
     email = "public+nixpkgs@tomaskala.com";
@@ -25109,7 +25088,7 @@ List of NixOS maintainers.
     github = "tomodachi94";
     githubId = 68489118;
     name = "Tomodachi94";
-    keys = [{fingerprint = "B208 D6E5 B8ED F47D 5687  627B 2E27 5F21 C4D5 54A3";}];
+    keys = [ { fingerprint = "B208 D6E5 B8ED F47D 5687  627B 2E27 5F21 C4D5 54A3"; } ];
   };
   tomsiewert = {
     email = "tom@siewert.io";
@@ -25161,12 +25140,6 @@ List of NixOS maintainers.
     github = "totoroot";
     githubId = 39650930;
   };
-  tournev = {
-    name = "Vincent Tourneur";
-    email = "vincent@pimoid.fr";
-    github = "vtourneur";
-    githubId = 48284424;
-  };
   ToxicFrog = {
     email = "toxicfrog@ancilla.ca";
     github = "ToxicFrog";
@@ -25384,7 +25357,7 @@ List of NixOS maintainers.
     github = "tuxinaut";
     githubId = 722482;
     name = "Denny Schäfer";
-    keys = [{fingerprint = "C752 0E49 4D92 1740 D263  C467 B057 455D 1E56 7270";}];
+    keys = [ { fingerprint = "C752 0E49 4D92 1740 D263  C467 B057 455D 1E56 7270"; } ];
   };
   tv = {
     email = "tv@krebsco.de";
@@ -25433,7 +25406,7 @@ List of NixOS maintainers.
     email = "twhitehead@gmail.com";
     github = "twhitehead";
     githubId = 787843;
-    keys = [{fingerprint = "E631 8869 586F 99B4 F6E6  D785 5942 58F0 389D 2802";}];
+    keys = [ { fingerprint = "E631 8869 586F 99B4 F6E6  D785 5942 58F0 389D 2802"; } ];
   };
   twitchy0 = {
     email = "code@nitinpassa.com";
@@ -25446,7 +25419,7 @@ List of NixOS maintainers.
     email = "tom@bibbu.net";
     github = "twz123";
     githubId = 1215104;
-    keys = [{fingerprint = "B1FD 4E2A 84B2 2379 F4BF  2EF5 FE33 A228 2371 E831";}];
+    keys = [ { fingerprint = "B1FD 4E2A 84B2 2379 F4BF  2EF5 FE33 A228 2371 E831"; } ];
   };
   tyberius-prime = {
     name = "Tyberius Prime";
@@ -25457,7 +25430,7 @@ List of NixOS maintainers.
     name = "Tygo van den Hurk";
     github = "Tygo-van-den-Hurk";
     githubId = 91738110;
-    keys = [{fingerprint = "1AAE 628A 2D49 0597 17AE  A7F8 7CA2 CBB2 7505 8A44";}];
+    keys = [ { fingerprint = "1AAE 628A 2D49 0597 17AE  A7F8 7CA2 CBB2 7505 8A44"; } ];
   };
   tylerjl = {
     email = "tyler+nixpkgs@langlois.to";
@@ -25532,7 +25505,7 @@ List of NixOS maintainers.
     github = "ulinja";
     githubId = 56582668;
     name = "Julian Lobbes";
-    keys = [{fingerprint = "24D9 B20A 65C2 DFB9 8E6A  754C 8EC4 6A5E 6743 3524";}];
+    keys = [ { fingerprint = "24D9 B20A 65C2 DFB9 8E6A  754C 8EC4 6A5E 6743 3524"; } ];
   };
   ulrikstrid = {
     email = "ulrik.strid@outlook.com";
@@ -25564,28 +25537,28 @@ List of NixOS maintainers.
     matrix = "@unhidden0174:matrix.org";
     github = "unclamped";
     githubId = 104658278;
-    keys = [{fingerprint = "57A2 CC43 3068 CB62 89C1  F1DA 9137 BB2E 77AD DE7E";}];
+    keys = [ { fingerprint = "57A2 CC43 3068 CB62 89C1  F1DA 9137 BB2E 77AD DE7E"; } ];
   };
   unclechu = {
     name = "Viacheslav Lotsmanov";
     email = "lotsmanov89@gmail.com";
     github = "unclechu";
     githubId = 799353;
-    keys = [{fingerprint = "EE59 5E29 BB5B F2B3 5ED2  3F1C D276 FF74 6700 7335";}];
+    keys = [ { fingerprint = "EE59 5E29 BB5B F2B3 5ED2  3F1C D276 FF74 6700 7335"; } ];
   };
   undefined-moe = {
     name = "undefined";
     email = "i@undefined.moe";
     github = "undefined-moe";
     githubId = 29992205;
-    keys = [{fingerprint = "6684 4E7D D213 C75D 8828  6215 C714 A58B 6C1E 0F52";}];
+    keys = [ { fingerprint = "6684 4E7D D213 C75D 8828  6215 C714 A58B 6C1E 0F52"; } ];
   };
   unhammer = {
     email = "unhammer@fsfe.org";
     github = "unhammer";
     githubId = 56868;
     name = "Kevin Brubeck Unhammer";
-    keys = [{fingerprint = "50D4 8796 0B86 3F05 4B6A  12F9 7426 06DE 766A C60C";}];
+    keys = [ { fingerprint = "50D4 8796 0B86 3F05 4B6A  12F9 7426 06DE 766A C60C"; } ];
   };
   uniquepointer = {
     email = "uniquepointer@mailbox.org";
@@ -25623,7 +25596,7 @@ List of NixOS maintainers.
     matrix = "@urandom0:matrix.org";
     github = "urandom2";
     githubId = 2526260;
-    keys = [{fingerprint = "04A3 A2C6 0042 784A AEA7  D051 0447 A663 F7F3 E236";}];
+    keys = [ { fingerprint = "04A3 A2C6 0042 784A AEA7  D051 0447 A663 F7F3 E236"; } ];
     name = "Colin Arnott";
   };
   urbas = {
@@ -25655,7 +25628,7 @@ List of NixOS maintainers.
     email = "code@usertam.dev";
     github = "usertam";
     githubId = 22500027;
-    keys = [{fingerprint = "EC4E E490 3C82 3698 2CAB  D206 2D87 60B0 229E 2560";}];
+    keys = [ { fingerprint = "EC4E E490 3C82 3698 2CAB  D206 2D87 60B0 229E 2560"; } ];
   };
   uskudnik = {
     email = "urban.skudnik@gmail.com";
@@ -25771,7 +25744,7 @@ List of NixOS maintainers.
     github = "VergeDX";
     githubId = 25173827;
     name = "Vanilla";
-    keys = [{fingerprint = "2649 340C C909 F821 D251  6714 3750 028E D04F A42E";}];
+    keys = [ { fingerprint = "2649 340C C909 F821 D251  6714 3750 028E D04F A42E"; } ];
   };
   vanschelven = {
     email = "klaas@vanschelven.com";
@@ -25834,7 +25807,7 @@ List of NixOS maintainers.
     matrix = "@vcunat:matrix.org";
     github = "vcunat";
     githubId = 1785925;
-    keys = [{fingerprint = "B600 6460 B60A 80E7 8206  2449 E747 DF1F 9575 A3AA";}];
+    keys = [ { fingerprint = "B600 6460 B60A 80E7 8206  2449 E747 DF1F 9575 A3AA"; } ];
   };
   vdemeester = {
     email = "vincent@sbr.pm";
@@ -25865,7 +25838,7 @@ List of NixOS maintainers.
     email = "mail@vincent-haupert.de";
     github = "veehaitch";
     githubId = 15069839;
-    keys = [{fingerprint = "4D23 ECDF 880D CADF 5ECA  4458 874B D6F9 16FA A742";}];
+    keys = [ { fingerprint = "4D23 ECDF 880D CADF 5ECA  4458 874B D6F9 16FA A742"; } ];
   };
   vel = {
     email = "llathasa@outlook.com";
@@ -25908,7 +25881,7 @@ List of NixOS maintainers.
     email = "me@skye.vg";
     github = "vgskye";
     githubId = 116078858;
-    keys = [{fingerprint = "CDEA 7E04 69E3 0885 A754  4B05 0104 BC05 F41B 77B8";}];
+    keys = [ { fingerprint = "CDEA 7E04 69E3 0885 A754  4B05 0104 BC05 F41B 77B8"; } ];
   };
   victormeriqui = {
     name = "Victor Meriqui";
@@ -25945,7 +25918,7 @@ List of NixOS maintainers.
     github = "vikanezrimaya";
     githubId = 7953163;
     name = "Vika Shleina";
-    keys = [{fingerprint = "5814 50EB 6E17 E715 7C63  E7F1 9879 8C3C 4D68 8D6D";}];
+    keys = [ { fingerprint = "5814 50EB 6E17 E715 7C63  E7F1 9879 8C3C 4D68 8D6D"; } ];
   };
   viktornordling = {
     email = "antique_paler_0i@icloud.com";
@@ -25970,7 +25943,7 @@ List of NixOS maintainers.
     github = "vincentbernat";
     githubId = 631446;
     name = "Vincent Bernat";
-    keys = [{fingerprint = "AEF2 3487 66F3 71C6 89A7  3600 95A4 2FE8 3535 25F9";}];
+    keys = [ { fingerprint = "AEF2 3487 66F3 71C6 89A7  3600 95A4 2FE8 3535 25F9"; } ];
   };
   vinetos = {
     name = "vinetos";
@@ -26085,7 +26058,7 @@ List of NixOS maintainers.
     github = "vncsb";
     githubId = 19562240;
     name = "Vinicius Bernardino";
-    keys = [{fingerprint = "F0D3 920C 722A 541F 0CCD  66E3 A7BA BA05 3D78 E7CA";}];
+    keys = [ { fingerprint = "F0D3 920C 722A 541F 0CCD  66E3 A7BA BA05 3D78 E7CA"; } ];
   };
   vnpower = {
     email = "vnpower@loang.net";
@@ -26098,7 +26071,7 @@ List of NixOS maintainers.
     github = "vog";
     githubId = 412749;
     name = "Volker Diels-Grabsch";
-    keys = [{fingerprint = "A7E6 9C4F 69DC 5D6C FC84  EE34 A29F BD51 5F89 90AF";}];
+    keys = [ { fingerprint = "A7E6 9C4F 69DC 5D6C FC84  EE34 A29F BD51 5F89 90AF"; } ];
   };
   voidless = {
     email = "julius.schmitt@yahoo.de";
@@ -26141,7 +26114,7 @@ List of NixOS maintainers.
     name = "Dmitry Voronin";
     github = "voronind-com";
     githubId = 22127600;
-    keys = [{fingerprint = "3241 FDAD 82A7 E22D 4279  F405 913F 3267 9278 2E1C";}];
+    keys = [ { fingerprint = "3241 FDAD 82A7 E22D 4279  F405 913F 3267 9278 2E1C"; } ];
   };
   votava = {
     email = "votava@gmail.com";
@@ -26171,7 +26144,7 @@ List of NixOS maintainers.
     email = "vrifox@vrifox.cc";
     github = "vrifox";
     githubId = 109021367;
-    keys = [{fingerprint = "413C 73F0 C5BD 6318 826A  42D9 D400 98E5 B60B 2197";}];
+    keys = [ { fingerprint = "413C 73F0 C5BD 6318 826A  42D9 D400 98E5 B60B 2197"; } ];
     matrix = "@vri:cozy.town";
     name = "Vri";
   };
@@ -26246,7 +26219,7 @@ List of NixOS maintainers.
     email = "wackbyte@pm.me";
     github = "wackbyte";
     githubId = 29505620;
-    keys = [{fingerprint = "E595 7FE4 FEF6 714B 1AD3  1483 937F 2AE5 CCEF BF59";}];
+    keys = [ { fingerprint = "E595 7FE4 FEF6 714B 1AD3  1483 937F 2AE5 CCEF BF59"; } ];
   };
   waelwindows = {
     email = "waelwindows9922@gmail.com";
@@ -26259,7 +26232,7 @@ List of NixOS maintainers.
     email = "williamvphan@yahoo.fr";
     github = "wahtique";
     githubId = 55251330;
-    keys = [{fingerprint = "9262 E3A7 D129 C4DD A7C1  26CE 370D D9BE 9121 F0B3";}];
+    keys = [ { fingerprint = "9262 E3A7 D129 C4DD A7C1  26CE 370D D9BE 9121 F0B3"; } ];
   };
   waiting-for-dev = {
     email = "marc@lamarciana.com";
@@ -26272,7 +26245,7 @@ List of NixOS maintainers.
     email = "sheng@a64.work";
     github = "wakira";
     githubId = 2338339;
-    keys = [{fingerprint = "47F7 009E 3AE3 1DA7 988E  12E1 8C9B 0A8F C0C0 D862";}];
+    keys = [ { fingerprint = "47F7 009E 3AE3 1DA7 988E  12E1 8C9B 0A8F C0C0 D862"; } ];
   };
   wamirez = {
     email = "wamirez@protonmail.com";
@@ -26329,7 +26302,7 @@ List of NixOS maintainers.
     matrix = "@weathercold:matrix.org";
     github = "Weathercold";
     githubId = 49368953;
-    keys = [{fingerprint = "D20F C904 A145 8B28 53D8  FBA0 0422 0096 01E4 87FC";}];
+    keys = [ { fingerprint = "D20F C904 A145 8B28 53D8  FBA0 0422 0096 01E4 87FC"; } ];
   };
   WeetHet = {
     name = "WeetHet";
@@ -26360,7 +26333,7 @@ List of NixOS maintainers.
     github = "welteki";
     githubId = 16267532;
     name = "Han Verstraete";
-    keys = [{fingerprint = "2145 955E 3F5E 0C95 3458  41B5 11F7 BAEA 8567 43FF";}];
+    keys = [ { fingerprint = "2145 955E 3F5E 0C95 3458  41B5 11F7 BAEA 8567 43FF"; } ];
   };
   wenjinnn = {
     name = "wenjin";
@@ -26397,7 +26370,7 @@ List of NixOS maintainers.
     email = "wgn@wesnel.dev";
     github = "wesnel";
     githubId = 43357387;
-    keys = [{fingerprint = "F844 80B2 0CA9 D6CC C7F5  2479 A776 D2AD 099E 8BC0";}];
+    keys = [ { fingerprint = "F844 80B2 0CA9 D6CC C7F5  2479 A776 D2AD 099E 8BC0"; } ];
   };
   wexder = {
     email = "wexder19@gmail.com";
@@ -26428,7 +26401,7 @@ List of NixOS maintainers.
     github = "WhiteBlackGoose";
     githubId = 31178401;
     name = "WhiteBlackGoose";
-    keys = [{fingerprint = "640B EDDE 9734 310A BFA3  B257 52ED AE6A 3995 AFAB";}];
+    keys = [ { fingerprint = "640B EDDE 9734 310A BFA3  B257 52ED AE6A 3995 AFAB"; } ];
   };
   whiteley = {
     email = "mattwhiteley@gmail.com";
@@ -26477,7 +26450,7 @@ List of NixOS maintainers.
     email = "sebastian@wild-siena.com";
     github = "wildsebastian";
     githubId = 1215623;
-    keys = [{fingerprint = "DA03 D6C6 3F58 E796 AD26  E99B 366A 2940 479A 06FC";}];
+    keys = [ { fingerprint = "DA03 D6C6 3F58 E796 AD26  E99B 366A 2940 479A 06FC"; } ];
   };
   wilhelmines = {
     email = "mail@aesz.org";
@@ -26503,7 +26476,7 @@ List of NixOS maintainers.
     github = "williamvds";
     githubId = 26379999;
     name = "William Vigolo";
-    keys = [{fingerprint = "9848 B216 BCBE 29BB 1C6A  E0D5 7A4D F5A8 CDBD 49C7";}];
+    keys = [ { fingerprint = "9848 B216 BCBE 29BB 1C6A  E0D5 7A4D F5A8 CDBD 49C7"; } ];
   };
   willibutz = {
     email = "willibutz@posteo.de";
@@ -26522,7 +26495,7 @@ List of NixOS maintainers.
     github = "spaghetus";
     githubId = 28763739;
     name = "Willow Carlson-Huber";
-    keys = [{fingerprint = "FE21E0981CDFD50ADD086423C21A693BA4693A60";}];
+    keys = [ { fingerprint = "FE21E0981CDFD50ADD086423C21A693BA4693A60"; } ];
   };
   willswats = {
     email = "williamstuwatson@gmail.com";
@@ -26570,7 +26543,7 @@ List of NixOS maintainers.
     email = "jade@witchof.space";
     github = "witchof0x20";
     githubId = 36118348;
-    keys = [{fingerprint = "69C9 876B 5797 1B2E 11C5  7C39 80A1 F76F C9F9 54AE";}];
+    keys = [ { fingerprint = "69C9 876B 5797 1B2E 11C5  7C39 80A1 F76F C9F9 54AE"; } ];
   };
   wizardlink = {
     name = "wizardlink";
@@ -26642,7 +26615,7 @@ List of NixOS maintainers.
     email = "walther@technowledgy.de";
     github = "wolfgangwalther";
     githubId = 9132420;
-    keys = [{fingerprint = "F943 A0BC 720C 5BEF 73CD E02D B398 93FA 5F65 CAE1";}];
+    keys = [ { fingerprint = "F943 A0BC 720C 5BEF 73CD E02D B398 93FA 5F65 CAE1"; } ];
   };
   womfoo = {
     email = "kranium@gikos.net";
@@ -26692,9 +26665,9 @@ List of NixOS maintainers.
     github = "wrbbz";
     githubId = 14261606;
     keys = [
-      {fingerprint = "3724 B33B 0B85 F067 814C  DA30 FC77 0786 0149 E41E";}
-      {fingerprint = "A18D 996A D48C 10E8 B985  A219 B43D 995D 2501 1DFA";}
-      {fingerprint = "34DB 8D31 F782 2B61 FF06  9503 8B5C 43DC 9105 2999";}
+      { fingerprint = "3724 B33B 0B85 F067 814C  DA30 FC77 0786 0149 E41E"; }
+      { fingerprint = "A18D 996A D48C 10E8 B985  A219 B43D 995D 2501 1DFA"; }
+      { fingerprint = "34DB 8D31 F782 2B61 FF06  9503 8B5C 43DC 9105 2999"; }
     ];
   };
   wrmilling = {
@@ -26702,7 +26675,7 @@ List of NixOS maintainers.
     email = "Winston@Milli.ng";
     github = "wrmilling";
     githubId = 6162814;
-    keys = [{fingerprint = "21E1 6B8D 2EE8 7530 6A6C  9968 D830 77B9 9F8C 6643";}];
+    keys = [ { fingerprint = "21E1 6B8D 2EE8 7530 6A6C  9968 D830 77B9 9F8C 6643"; } ];
   };
   wrvsrx = {
     name = "wrvsrx";
@@ -26824,8 +26797,8 @@ List of NixOS maintainers.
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
@@ -26874,7 +26847,7 @@ List of NixOS maintainers.
   xgwq = {
     name = "XGWQ";
     email = "nixos.xgwq@xnee.net";
-    keys = [{fingerprint = "6489 9EF2 A256 5C04 7426  686C 8337 A748 74EB E129";}];
+    keys = [ { fingerprint = "6489 9EF2 A256 5C04 7426  686C 8337 A748 74EB E129"; } ];
     matrix = "@xgwq:nerdberg.de";
     github = "peterablehmann";
     githubId = 36541313;
@@ -27051,8 +27024,8 @@ List of NixOS maintainers.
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
@@ -27073,7 +27046,7 @@ List of NixOS maintainers.
     email = "ydlr@ydlr.io";
     github = "ydlr";
     githubId = 58453832;
-    keys = [{fingerprint = "FD0A C425 9EF5 4084 F99F 9B47 2ACC 9749 7C68 FAD4";}];
+    keys = [ { fingerprint = "FD0A C425 9EF5 4084 F99F 9B47 2ACC 9749 7C68 FAD4"; } ];
   };
   yechielw = {
     name = "yechielw";
@@ -27153,7 +27126,7 @@ List of NixOS maintainers.
     name = "Yurii Matsiuk";
     github = "ymatsiuk";
     githubId = 24990891;
-    keys = [{fingerprint = "7BB8 84B5 74DA FDB1 E194  ED21 6130 2290 2986 01AA";}];
+    keys = [ { fingerprint = "7BB8 84B5 74DA FDB1 E194  ED21 6130 2290 2986 01AA"; } ];
   };
   ymeister = {
     name = "Yuri Meister";
@@ -27220,7 +27193,7 @@ List of NixOS maintainers.
     email = "youwenw@gmail.com";
     github = "youwen5";
     githubId = 38934577;
-    keys = [{fingerprint = "8F5E 6C1A F909 76CA 7102 917A 8656 58ED 1FE6 1EC3";}];
+    keys = [ { fingerprint = "8F5E 6C1A F909 76CA 7102 917A 8656 58ED 1FE6 1EC3"; } ];
   };
   yrashk = {
     email = "yrashk@gmail.com";
@@ -27258,7 +27231,7 @@ List of NixOS maintainers.
     github = "Yumasi";
     githubId = 24368641;
     name = "Guillaume Pagnoux";
-    keys = [{fingerprint = "85F8 E850 F8F2 F823 F934  535B EC50 6589 9AEA AF4C";}];
+    keys = [ { fingerprint = "85F8 E850 F8F2 F823 F934  535B EC50 6589 9AEA AF4C"; } ];
   };
   yunfachi = {
     email = "yunfachi@gmail.com";
@@ -27301,7 +27274,7 @@ List of NixOS maintainers.
     github = "yusdacra";
     githubId = 19897088;
     name = "Yusuf Bera Ertan";
-    keys = [{fingerprint = "9270 66BD 8125 A45B 4AC4 0326 6180 7181 F60E FCB2";}];
+    keys = [ { fingerprint = "9270 66BD 8125 A45B 4AC4 0326 6180 7181 F60E FCB2"; } ];
   };
   yusuf-duran = {
     github = "yusuf-duran";
@@ -27314,13 +27287,13 @@ List of NixOS maintainers.
     github = "yuuyins";
     githubId = 86538850;
     name = "Yuu Yin";
-    keys = [{fingerprint = "9F19 3AE8 AA25 647F FC31  46B5 416F 303B 43C2 0AC3";}];
+    keys = [ { fingerprint = "9F19 3AE8 AA25 647F FC31  46B5 416F 303B 43C2 0AC3"; } ];
   };
   yvan-sraka = {
     email = "yvan@sraka.xyz";
     github = "yvan-sraka";
     githubId = 705213;
-    keys = [{fingerprint = "FE9A 953C 97E4 54FE 6598  BFDD A4FB 3EAA 6F45 2379";}];
+    keys = [ { fingerprint = "FE9A 953C 97E4 54FE 6598  BFDD A4FB 3EAA 6F45 2379"; } ];
     matrix = "@/yvan:matrix.org";
     name = "Yvan Sraka";
   };
@@ -27347,7 +27320,7 @@ List of NixOS maintainers.
     github = "yzx9";
     githubId = 41458459;
     name = "Zexin Yuan";
-    keys = [{fingerprint = "FE16 B281 90EF 6C3F F661  6441 C2DD 1916 FE47 1BE2";}];
+    keys = [ { fingerprint = "FE16 B281 90EF 6C3F F661  6441 C2DD 1916 FE47 1BE2"; } ];
   };
   zacharyweiss = {
     name = "Zachary Weiss";
@@ -27408,7 +27381,7 @@ List of NixOS maintainers.
     email = "zane@zanevaniperen.com";
     github = "vs49688";
     githubId = 4423262;
-    keys = [{fingerprint = "61AE D40F 368B 6F26 9DAE  3892 6861 6B2D 8AC4 DCC5";}];
+    keys = [ { fingerprint = "61AE D40F 368B 6F26 9DAE  3892 6861 6B2D 8AC4 DCC5"; } ];
   };
   zaninime = {
     email = "francesco@zanini.me";
@@ -27458,7 +27431,7 @@ List of NixOS maintainers.
     email = "zacc@ztdp.ca";
     github = "zedseven";
     githubId = 25164338;
-    keys = [{fingerprint = "065A 0A98 FE61 E1C1 41B0  AFE7 64FA BC62 F457 2875";}];
+    keys = [ { fingerprint = "065A 0A98 FE61 E1C1 41B0  AFE7 64FA BC62 F457 2875"; } ];
   };
   zelkourban = {
     name = "zelkourban";
@@ -27477,7 +27450,7 @@ List of NixOS maintainers.
     email = "i@zenithal.me";
     github = "ZenithalHourlyRate";
     githubId = 19512674;
-    keys = [{fingerprint = "1127 F188 280A E312 3619  3329 87E1 7EEF 9B18 B6C9";}];
+    keys = [ { fingerprint = "1127 F188 280A E312 3619  3329 87E1 7EEF 9B18 B6C9"; } ];
   };
   zeorin = {
     name = "Xandor Schiefer";
@@ -27485,14 +27458,14 @@ List of NixOS maintainers.
     matrix = "@zeorin:matrix.org";
     github = "zeorin";
     githubId = 1187078;
-    keys = [{fingerprint = "863F 093A CF82 D2C8 6FD7  FB74 5E1C 0971 FE4F 665A";}];
+    keys = [ { fingerprint = "863F 093A CF82 D2C8 6FD7  FB74 5E1C 0971 FE4F 665A"; } ];
   };
   zeratax = {
     email = "mail@zera.tax";
     github = "zeratax";
     githubId = 5024958;
     name = "Jona Abdinghoff";
-    keys = [{fingerprint = "44F7 B797 9D3A 27B1 89E0  841E 8333 735E 784D F9D4";}];
+    keys = [ { fingerprint = "44F7 B797 9D3A 27B1 89E0  841E 8333 735E 784D F9D4"; } ];
   };
   zeri = {
     name = "zeri";
@@ -27561,8 +27534,8 @@ List of NixOS maintainers.
     matrix = "@zimward:zimward.moe";
     email = "zimward@zimward.moe";
     keys = [
-      {fingerprint = "CBF7 FA5E F4B5 8B68 5977  3E3E 4CAC 61D6 A482 FCD9";}
-      {fingerprint = "E22F 760E E074 E57A 21CB  1733 8DD2 9BB5 2C25 EA09";}
+      { fingerprint = "CBF7 FA5E F4B5 8B68 5977  3E3E 4CAC 61D6 A482 FCD9"; }
+      { fingerprint = "E22F 760E E074 E57A 21CB  1733 8DD2 9BB5 2C25 EA09"; }
     ];
   };
   zlepper = {
@@ -27601,7 +27574,7 @@ List of NixOS maintainers.
     githubId = 44469426;
     name = "Zoey de Souza Pessanha";
     email = "zoey.spessanha@outlook.com";
-    keys = [{fingerprint = "EAA1 51DB 472B 0122 109A  CB17 1E1E 889C DBD6 A315";}];
+    keys = [ { fingerprint = "EAA1 51DB 472B 0122 109A  CB17 1E1E 889C DBD6 A315"; } ];
   };
   zohl = {
     email = "zohl@fmap.me";
