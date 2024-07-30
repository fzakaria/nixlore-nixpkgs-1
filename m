From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacs.pkgs.melpaPackages: Use regex match to extract owner/repo from repo parameter
Date: Tue, 30 Jul 2024 01:57:26 +0000
Message-ID: <330993.patch.d70672d92b2e@nixpkgs.nixlore.dev>
In-Reply-To: <330993@nixpkgs.nixlore.dev>
References: <330993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330993/commits/d70672d92b2e8055c529338880fc2d999fddbb63
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be a little bit more efficient, but also more readable.
---
 .../emacs/elisp-packages/libgenerated.nix     | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/libgenerated.nix b/pkgs/applications/editors/emacs/elisp-packages/libgenerated.nix
index 3c7c706e3663..1a2a138b206a 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/libgenerated.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/libgenerated.nix
@@ -1,6 +1,9 @@
 lib: self:
 
 let
+  inherit (lib) elemAt;
+
+  matchForgeRepo = builtins.match "(.+)/(.+)";
 
   fetchers = lib.mapAttrs (_: fetcher: self.callPackage fetcher { }) {
     github =
@@ -10,9 +13,13 @@ let
         ...
       }:
       { sha256, commit, ... }:
+      let
+        m = matchForgeRepo repo;
+      in
+      assert m != null;
       fetchFromGitHub {
-        owner = lib.head (lib.splitString "/" repo);
-        repo = lib.head (lib.tail (lib.splitString "/" repo));
+        owner = elemAt m 0;
+        repo = elemAt m 1;
         rev = commit;
         inherit sha256;
       };
@@ -24,9 +31,13 @@ let
         ...
       }:
       { sha256, commit, ... }:
+      let
+        m = matchForgeRepo repo;
+      in
+      assert m != null;
       fetchFromGitLab {
-        owner = lib.head (lib.splitString "/" repo);
-        repo = lib.head (lib.tail (lib.splitString "/" repo));
+        owner = elemAt m 0;
+        repo = elemAt m 1;
         rev = commit;
         inherit sha256;
       };
