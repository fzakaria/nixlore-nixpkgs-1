From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] lib.stringLength: inherit from lib.strings
Date: Sat, 29 Jun 2024 09:45:31 +0000
Message-ID: <323332.patch.e45dd3808bd2@nixpkgs.nixlore.dev>
In-Reply-To: <323332@nixpkgs.nixlore.dev>
References: <323332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323332/commits/e45dd3808bd2de4407c41f458c176a87fd755f1e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6e98b0c0c64d856d872d5f883f7121d9006afe89)
---
 lib/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index fdc6b2afce9d..81c764c66f5b 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -68,7 +68,7 @@ let
       deepSeq elem elemAt genericClosure getAttr
       hasAttr head isAttrs isBool isInt isList isPath isString
       lessThan listToAttrs pathExists readFile replaceStrings seq
-      stringLength sub substring tail trace;
+      sub substring tail trace;
     inherit (self.trivial) id const pipe concat or and xor bitAnd bitOr bitXor
       bitNot boolToString mergeAttrs flip mapNullable inNixShell isFloat min max
       importJSON importTOML warn warnIf warnIfNot throwIf throwIfNot checkListOfEnum
@@ -96,6 +96,7 @@ let
       subtractLists mutuallyExclusive groupBy groupBy' concatLists genList
       length;
     inherit (self.strings) concatStrings concatMapStrings concatImapStrings
+      stringLength
       intersperse concatStringsSep concatMapStringsSep
       concatImapStringsSep concatLines makeSearchPath makeSearchPathOutput
       makeLibraryPath makeIncludePath makeBinPath optionalString
