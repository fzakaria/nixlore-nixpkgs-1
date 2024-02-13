From: "Wes Morgan" <git@wesmorgan.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leiningen: 2.10.0 -> 2.11.2
Date: Tue, 13 Feb 2024 00:03:10 +0000
Message-ID: <288417.patch.60e5fc2781c4@nixpkgs.nixlore.dev>
In-Reply-To: <288417@nixpkgs.nixlore.dev>
References: <288417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288417/commits/60e5fc2781c4b871740bb2e0e9ae86a1da21f6a6
X-GitHub-Login: cap10morgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:

https://codeberg.org/leiningen/leiningen/releases/tag/2.11.0
https://codeberg.org/leiningen/leiningen/releases/tag/2.11.1
https://codeberg.org/leiningen/leiningen/releases/tag/2.11.2
---
 .../tools/build-managers/leiningen/default.nix           | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/build-managers/leiningen/default.nix b/pkgs/development/tools/build-managers/leiningen/default.nix
index 168b4688343c..4c10652d678f 100644
--- a/pkgs/development/tools/build-managers/leiningen/default.nix
+++ b/pkgs/development/tools/build-managers/leiningen/default.nix
@@ -3,17 +3,16 @@
 
 stdenv.mkDerivation rec {
   pname = "leiningen";
-  version = "2.10.0";
+  version = "2.11.2";
 
   src = fetchurl {
     url = "https://codeberg.org/leiningen/leiningen/raw/tag/${version}/bin/lein-pkg";
-    hash = "sha256-sXV86UHky/Fcv2Sbe09BM2XmEtqJLSKEHsFyg5G7Zq8=";
+    hash = "sha256-KKGmJmjF9Ce0E6hnfjdq/6qZXwI7H80G4tTJisHfXz4=";
   };
 
-  # Check https://codeberg.org/leiningen/leiningen/releases to get the URL for the new version
   jarsrc = fetchurl {
-    url = "https://codeberg.org/attachments/43cebda5-a7c2-405b-b641-5143a00051b5";
-    hash = "sha256-0nKZutNAdawoZNC9BVn4NcbixHbAsKKDvL21dP2tuzQ=";
+    url = "https://codeberg.org/leiningen/leiningen/releases/download/${version}/leiningen-${version}-standalone.jar";
+    hash = "sha256-fTGuI652npJ0OLDNVdFak+faurCf1PwVh3l5Fh4Qh3Q=";
   };
 
   JARNAME = "${pname}-${version}-standalone.jar";
