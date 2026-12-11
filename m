From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpPackages.composer: 2.11.3 -> 2.11.4
Date: Fri, 11 Dec 2026 20:07:37 +0000
Message-ID: <600994.patch.0c81d9b7a2d9@nixpkgs.nixlore.dev>
In-Reply-To: <600994@nixpkgs.nixlore.dev>
References: <600994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600994/commits/0c81d9b7a2d9388692a05dcb79c6a635f9d22e86
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 596d3e0074efba79c1930457a8a251c2d242b5dc)
---
 pkgs/development/php-packages/composer/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
index f25acef4bcb4..3f225472f0d7 100644
--- a/pkgs/development/php-packages/composer/default.nix
+++ b/pkgs/development/php-packages/composer/default.nix
@@ -13,14 +13,14 @@
 }:
 php.buildComposerProject2 (finalAttrs: {
   pname = "composer";
-  version = "2.11.3";
+  version = "2.11.4";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "composer";
     repo = "composer";
     tag = finalAttrs.version;
-    hash = "sha256-BxDRFb4oMb7U+Ta3gVkCdcZSzvUTM3qYyUw4iJdA4ug=";
+    hash = "sha256-HLwpWtGXEwrrsS0Xo6IcN4G4rslL6ZqK7MqwkmGRKzI=";
   };
 
   nativeBuildInputs = [
@@ -34,7 +34,7 @@ php.buildComposerProject2 (finalAttrs: {
     inherit (finalAttrs.passthru) pharHash;
   };
 
-  vendorHash = "sha256-6749y4jWraTDYBijGWFwSDSPdejsnEoe6CFX9HrtavY=";
+  vendorHash = "sha256-Ih4cacoZliBrHeOieJoUCuJnelLyFb4fR2ryrHh9q5Y=";
 
   postInstall = ''
     wrapProgram $out/bin/composer \
@@ -56,7 +56,7 @@ php.buildComposerProject2 (finalAttrs: {
   # use together with the version from this package to keep the
   # bootstrap phar file up-to-date together with the end user composer
   # package.
-  passthru.pharHash = "sha256-BPiwA9pOOiRZBWWR+/69ArTcPlresVhha5DPVaZRE+w=";
+  passthru.pharHash = "sha256-Vk6O8cCfCNPjJEtlLmE3nuUVOo6gFN684EkKyfgeyN4=";
 
   meta = {
     changelog = "https://github.com/composer/composer/releases/tag/${finalAttrs.version}";
