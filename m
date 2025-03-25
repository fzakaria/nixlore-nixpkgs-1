From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fetchgit: add `unpacked` to passthru to match `fetchurl`
Date: Tue, 25 Mar 2025 01:45:57 +0000
Message-ID: <392938.patch.6adcde3b4410@nixpkgs.nixlore.dev>
In-Reply-To: <392938@nixpkgs.nixlore.dev>
References: <392938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392938/commits/6adcde3b4410fc1743b087dbb895375c82a2ddff
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 5145aa83116f..2581df61b151 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -100,7 +100,7 @@ lib.makeOverridable (
       throw
         "Please provide directories/patterns for sparse checkout as a list of strings. Passing a (multi-line) string is not supported any more."
     else
-      stdenvNoCC.mkDerivation {
+      stdenvNoCC.mkDerivation (finalAttrs: {
         name = if name != null then name else urlToName url revWithTag;
 
         builder = ./builder.sh;
@@ -160,7 +160,10 @@ lib.makeOverridable (
         passthru = {
           gitRepoUrl = url;
           inherit tag;
+          unpacked = lib.removeAttrs finalAttrs.finalPackage [ "unpacked" ] // {
+            passthru = removeAttrs finalAttrs.finalPackage.passthru [ "unpacked" ];
+          };
         };
-      }
+      })
   )
 )
