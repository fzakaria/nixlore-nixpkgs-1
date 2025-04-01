From: "Andrew Voynov" <andrewvoynov.b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyphen: add Russian dictionary, update readmeFileName values
Date: Tue, 01 Apr 2025 10:50:18 +0000
Message-ID: <395142.patch.60a907b76a50@nixpkgs.nixlore.dev>
In-Reply-To: <395142@nixpkgs.nixlore.dev>
References: <395142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395142/commits/60a907b76a50c85aae6cbcf51aea8b8bd2c060dd
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason README file for Russian has different naming upstream,
therefore `readmeFileName` for all languages was changed to accommodate
both naming schemes.
---
 .../libraries/hyphen/dictionaries.nix         | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/hyphen/dictionaries.nix b/pkgs/development/libraries/hyphen/dictionaries.nix
index 01303652017a..34fe0729643f 100644
--- a/pkgs/development/libraries/hyphen/dictionaries.nix
+++ b/pkgs/development/libraries/hyphen/dictionaries.nix
@@ -44,7 +44,7 @@ let
         install -m644 "hyph_${dictFileName}.dic" "$out/share/hyphen"
         # docs
         install -dm755 "$out/share/doc/"
-        install -m644 "README_hyph_${readmeFileName}.txt" "$out/share/doc/${pname}.txt"
+        install -m644 "README_${readmeFileName}.txt" "$out/share/doc/${pname}.txt"
         runHook postInstall
       '';
     };
@@ -84,7 +84,7 @@ rec {
     shortName = "de-de";
     shortDescription = "German (Germany)";
     dictFileName = "de_DE";
-    readmeFileName = "de";
+    readmeFileName = "hyph_de";
   };
 
   de_AT = de-at;
@@ -93,7 +93,7 @@ rec {
     shortName = "de-at";
     shortDescription = "German (Austria)";
     dictFileName = "de_AT";
-    readmeFileName = "de";
+    readmeFileName = "hyph_de";
   };
 
   de_CH = de-ch;
@@ -102,6 +102,17 @@ rec {
     shortName = "de-ch";
     shortDescription = "German (Switzerland)";
     dictFileName = "de_CH";
-    readmeFileName = "de";
+    readmeFileName = "hyph_de";
+  };
+
+  # RUSSIAN
+
+  ru_RU = ru-ru;
+  ru-ru = mkDictFromLibreofficeGit {
+    subdir = "ru_RU";
+    shortName = "ru-ru";
+    shortDescription = "Russian (Russia)";
+    dictFileName = "ru_RU";
+    readmeFileName = "ru_RU";
   };
 }
