From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "trivial: make pkgs.writeText always fixed output"
Date: Fri, 28 Jun 2024 06:00:38 +0000
Message-ID: <323094.patch.f814e5cb8f08@nixpkgs.nixlore.dev>
In-Reply-To: <323094@nixpkgs.nixlore.dev>
References: <323094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323094/commits/f814e5cb8f08ef2687595ba03a0d9c8511a3ddfe
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 9f4b1064c6c9464194eb47cca6f2f42bdbd5c6da.

It caused problems: https://github.com/NixOS/nixpkgs/pull/318872#issuecomment-2196168990

FODs are not allowed to have references, but writeText is often used to create a file with references.

Leading to this error:

error: fixed output derivation 'packages.json' is not allowed to refer to other store paths.
---
 pkgs/build-support/trivial-builders/default.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 2cc4a4e48ff9..ac3898117e8c 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -133,14 +133,7 @@ rec {
       pkgs.writeText ${lib.strings.escapeNixString name}: The second argument should be a string, but it's a ${builtins.typeOf text} instead.'';
     lib.warnIf (! lib.isString text) ''
       pkgs.writeText ${lib.strings.escapeNixString name}: The second argument should be a string, but it's a ${builtins.typeOf text} instead, which is deprecated. Use `toString` to convert the value to a string first.''
-    writeTextFile {
-      inherit name text;
-      derivationArgs = rec {
-        outputHashAlgo = "sha256";
-        outputHashMode = "flat";
-        outputHash = builtins.hashString outputHashAlgo (builtins.toString text);
-      };
-    };
+    writeTextFile { inherit name text; };
 
   # See doc/build-helpers/trivial-build-helpers.chapter.md
   # or https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-text-writing
