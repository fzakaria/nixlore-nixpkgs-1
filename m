From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aeron: 1.44.1 -> 1.47.4
Date: Mon, 12 May 2025 22:11:36 +0000
Message-ID: <406595.patch.070963feae57@nixpkgs.nixlore.dev>
In-Reply-To: <406595@nixpkgs.nixlore.dev>
References: <406595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406595/commits/070963feae578d0216bb457a602561decf0af481
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aeron/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ae/aeron/package.nix b/pkgs/by-name/ae/aeron/package.nix
index e24a4db1c012..fda5a1884e8b 100644
--- a/pkgs/by-name/ae/aeron/package.nix
+++ b/pkgs/by-name/ae/aeron/package.nix
@@ -2,13 +2,13 @@
   lib,
   stdenv,
   fetchMavenArtifact,
-  jdk11,
+  jdk24,
   makeWrapper,
 }:
 
 let
   pname = "aeron";
-  version = "1.44.1";
+  version = "1.47.4";
   groupId = "io.aeron";
 
   aeronAll_1_40_0 = fetchMavenArtifact {
@@ -56,15 +56,15 @@ let
   aeronAll_1_44_1 = fetchMavenArtifact {
     inherit groupId;
     artifactId = "aeron-all";
-    version = "1.44.1";
-    hash = "sha256-O80bWp7F6mRh3me1znzpfFfFEpvvMVjL4PrAt7+3Fq0=";
+    version = "1.47.4";
+    hash = "sha256-PHc3vcRYI1rIJanrNyz7wCFE9znzPZMprPGO+oO8Tgc=";
   };
 
   aeronSamples_1_44_1 = fetchMavenArtifact {
     inherit groupId;
-    version = "1.44.1";
+    version = "1.47.4";
     artifactId = "aeron-samples";
-    hash = "sha256-ZSuTed45BRzr4JJuGeXghUgEifv/FpnCzTNJWa+nwjo=";
+    hash = "sha256-z/FubK2sIDm8KtlaNwrO1nTlZrw+PC9tjGoiWbe7wBE=";
   };
 
   aeronAll = aeronAll_1_44_1;
@@ -100,7 +100,7 @@ stdenv.mkDerivation {
 
   postFixup = ''
     function wrap {
-      makeWrapper "${jdk11}/bin/java" "$out/bin/$1" \
+      makeWrapper "${jdk24}/bin/java" "$out/bin/$1" \
         --add-flags "--add-opens java.base/sun.nio.ch=ALL-UNNAMED" \
         --add-flags "--class-path ${aeronAll.jar}" \
         --add-flags "$2"
