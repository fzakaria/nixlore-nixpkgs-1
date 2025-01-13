From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib/cli: refactor
Date: Mon, 13 Jan 2025 01:10:36 +0000
Message-ID: <373332.patch.c9ebd7d85bfc@nixpkgs.nixlore.dev>
In-Reply-To: <373332@nixpkgs.nixlore.dev>
References: <373332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373332/commits/c9ebd7d85bfc0c808b2abd7f24e08fa3e5a239ba
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `lib.concatStrings` for readability, and move `optionValueSeparator`
to the top.
---
 lib/cli.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/lib/cli.nix b/lib/cli.nix
index 590ba691d386..0d3027a1ef29 100644
--- a/lib/cli.nix
+++ b/lib/cli.nix
@@ -118,6 +118,8 @@ rec {
 
       mkList ? k: v: lib.concatMap (mkOption k) v,
 
+      optionValueSeparator ? null,
+
       mkOption ?
         k: v:
         if v == null then
@@ -128,9 +130,13 @@ rec {
             (lib.generators.mkValueStringDefault { } v)
           ]
         else
-          [ "${mkOptionName k}${optionValueSeparator}${lib.generators.mkValueStringDefault { } v}" ],
-
-      optionValueSeparator ? null,
+          [
+            (lib.concatStrings [
+              (mkOptionName k)
+              optionValueSeparator
+              (lib.generators.mkValueStringDefault { } v)
+            ])
+          ],
     }:
     options:
     let
