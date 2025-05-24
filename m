From: "Savchenko Dmitriy" <apicalium@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyphen-dict-ru-ru-libreoffice: init at 24.8
Date: Sat, 24 May 2025 10:05:27 +0000
Message-ID: <410463.patch.8f6083789ab7@nixpkgs.nixlore.dev>
In-Reply-To: <410463@nixpkgs.nixlore.dev>
References: <410463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410463/commits/8f6083789ab70bd8f31942982e78724cb460d81a
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added ru_RU hyphenation. Added ru-ru alias to match other languages already implemented.
Implemented logic to not install README if there isn't one.
---
 .../libraries/hyphen/dictionaries.nix         | 21 +++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/hyphen/dictionaries.nix b/pkgs/development/libraries/hyphen/dictionaries.nix
index 863190ae9e61..39ff28edbb2e 100644
--- a/pkgs/development/libraries/hyphen/dictionaries.nix
+++ b/pkgs/development/libraries/hyphen/dictionaries.nix
@@ -39,8 +39,15 @@ let
         install -dm755 "$out/share/hyphen"
         install -m644 "hyph_${dictFileName}.dic" "$out/share/hyphen"
         # docs
-        install -dm755 "$out/share/doc/"
-        install -m644 "README_hyph_${readmeFileName}.txt" "$out/share/doc/${pname}.txt"
+        ${
+          if readmeFileName != "" then
+            ''
+              install -dm755 "$out/share/doc/"
+              install -m644 "README_hyph_${readmeFileName}.txt" "$out/share/doc/${pname}.txt"
+            ''
+          else
+            ""
+        }
         runHook postInstall
       '';
     };
@@ -100,4 +107,14 @@ rec {
     dictFileName = "de_CH";
     readmeFileName = "de";
   };
+
+  # Russian
+  ru_RU = ru-ru;
+  ru-ru = mkDictFromLibreofficeGit {
+    subdir = "ru_RU";
+    shortName = "ru-ru";
+    shortDescription = "Russian (Russia)";
+    dictFileName = "ru_RU";
+    readmeFileName = "";
+  };
 }
