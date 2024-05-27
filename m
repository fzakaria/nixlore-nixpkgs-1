From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] testers.lycheeLinkCheck: Validate regex...
Date: Mon, 27 May 2024 05:55:57 +0000
Message-ID: <315017.patch.871a6e453644@nixpkgs.nixlore.dev>
In-Reply-To: <315017@nixpkgs.nixlore.dev>
References: <315017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315017/commits/871a6e453644f7fc0ca808690f5e92d5ab69390e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... because of the odd choice of config syntax.

(cherry picked from commit 89092532e7992954abf05d25ea0578efa65889f7)
---
 pkgs/build-support/testers/lychee.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/testers/lychee.nix b/pkgs/build-support/testers/lychee.nix
index b8ce3e1014a7..f74137e17f45 100644
--- a/pkgs/build-support/testers/lychee.nix
+++ b/pkgs/build-support/testers/lychee.nix
@@ -1,7 +1,7 @@
 deps@{ formats, lib, lychee, stdenv, writeShellApplication }:
 let
-  inherit (lib) isPath mapAttrsToList;
-  inherit (lib.strings) hasPrefix;
+  inherit (lib) mapAttrsToList throwIf;
+  inherit (lib.strings) hasInfix hasPrefix escapeNixString;
 
   toURL = v:
     let s = "${v}";
@@ -10,6 +10,11 @@ let
       "file://${s}"
     else s;
 
+  withCheckedName = name:
+    throwIf
+      (hasInfix " " name)
+      "lycheeLinkCheck: remap patterns must not contain spaces. A space marks the end of the regex in lychee.toml. Please change attribute name remap.${escapeNixString name}";
+
   # See https://nixos.org/manual/nixpkgs/unstable/#tester-lycheeLinkCheck
   # or doc/builders/testers.chapter.md
   lycheeLinkCheck = {
@@ -30,7 +35,10 @@ let
         config = {
           include_fragments = true;
         } // lib.optionalAttrs (finalAttrs.passthru.remap != { }) {
-          remap = mapAttrsToList (name: value: "${name} ${toURL value}") finalAttrs.passthru.remap;
+          remap =
+            mapAttrsToList
+              (name: value: withCheckedName name "${name} ${toURL value}")
+              finalAttrs.passthru.remap;
         } // extraConfig;
         online = writeShellApplication {
           name = "run-lychee-online";
