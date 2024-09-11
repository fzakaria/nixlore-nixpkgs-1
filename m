From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs.formats.ini: don't coerce to list
Date: Wed, 11 Sep 2024 20:50:30 +0000
Message-ID: <341248.patch.eb1e9e41af52@nixpkgs.nixlore.dev>
In-Reply-To: <341248@nixpkgs.nixlore.dev>
References: <341248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341248/commits/eb1e9e41af52eb221ccb3e952236468968050598
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes `listToValue` easier to implement.
---
 pkgs/pkgs-lib/formats.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index c99144d93519..27af51ffee16 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -111,11 +111,11 @@ rec {
       };
       iniAtom = { listsAsDuplicateKeys, listToValue }:
         if listsAsDuplicateKeys then
-          coercedTo singleIniAtom lib.singleton (listOf singleIniAtom) // {
+          oneOf [ singleIniAtom (listOf singleIniAtom) ] // {
             description = singleIniAtom.description + " or a list of them for duplicate keys";
           }
         else if listToValue != null then
-          coercedTo singleIniAtom lib.singleton (nonEmptyListOf singleIniAtom) // {
+          oneOf [ singleIniAtom (nonEmptyListOf singleIniAtom) ] // {
             description = singleIniAtom.description + " or a non-empty list of them";
           }
         else
