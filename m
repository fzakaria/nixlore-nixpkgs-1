From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/29] lib.tail: inherit from lib.lists
Date: Sat, 22 Jun 2024 08:57:00 +0000
Message-ID: <321709.patch.7ef53853f4a2@nixpkgs.nixlore.dev>
In-Reply-To: <321709@nixpkgs.nixlore.dev>
References: <321709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321709/commits/7ef53853f4a29dfae77dd5bbf8a16788d2b9fe7b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0a162f4dcdab8f283d471f305735eca9a5a77003)
---
 lib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 81c764c66f5b..0da4361f0157 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -68,7 +68,7 @@ let
       deepSeq elem elemAt genericClosure getAttr
       hasAttr head isAttrs isBool isInt isList isPath isString
       lessThan listToAttrs pathExists readFile replaceStrings seq
-      sub substring tail trace;
+      sub substring trace;
     inherit (self.trivial) id const pipe concat or and xor bitAnd bitOr bitXor
       bitNot boolToString mergeAttrs flip mapNullable inNixShell isFloat min max
       importJSON importTOML warn warnIf warnIfNot throwIf throwIfNot checkListOfEnum
@@ -94,7 +94,7 @@ let
       reverseList listDfs toposort sort sortOn naturalSort compareLists take
       drop sublist last init crossLists unique allUnique intersectLists
       subtractLists mutuallyExclusive groupBy groupBy' concatLists genList
-      length;
+      length tail;
     inherit (self.strings) concatStrings concatMapStrings concatImapStrings
       stringLength
       intersperse concatStringsSep concatMapStringsSep
