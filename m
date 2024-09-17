From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fixup! release-unfree: init
Date: Tue, 17 Sep 2024 12:35:04 +0000
Message-ID: <342529.patch.2eb1ee9e0eac@nixpkgs.nixlore.dev>
In-Reply-To: <342529@nixpkgs.nixlore.dev>
References: <342529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342529/commits/2eb1ee9e0eac77ae8952d2438dfd43339125083a
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-unfree.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/release-unfree.nix b/pkgs/top-level/release-unfree.nix
index e4ead81e94ea..f060d9e33806 100644
--- a/pkgs/top-level/release-unfree.nix
+++ b/pkgs/top-level/release-unfree.nix
@@ -1,5 +1,5 @@
 /*
-    Nixpkgs unfree packages.
+    Nixpkgs unfree+redistributable packages.
 
     This release file MUST NOT be used by <https://hydra.nixos.org>. Please
     check with your lawyers before using this file.
@@ -76,8 +76,12 @@ let
       lib.optionals res.success res.value
     );
 
+  # Unfree is any license not OSI-approved.
   isUnfree = pkg: lib.lists.any (l: !(l.free or true)) (lib.lists.toList (pkg.meta.license or [ ]));
 
+  # Whenever the license allows re-distribution of the binaries
+  isRedistributable = pkg: lib.lists.any (l: l.redistributable or false) (lib.lists.toList (pkg.meta.license or [ ]));
+
   isSource =
     pkg: !lib.lists.any (x: !(x.isSource)) (lib.lists.toList (pkg.meta.sourceProvenance or [ ]));
 
@@ -95,6 +99,7 @@ let
   cond =
     attrPath: pkg:
     (isUnfree pkg)
+    && (isRedistributable pkg)
     && (isSource pkg)
     && (canSubstituteSrc pkg)
     && (
