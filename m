From: "Eldritch Cookie" <eldritch.cookie@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.avro: drop unnecessary patch
Date: Fri, 16 Aug 2024 11:29:39 +0000
Message-ID: <335094.patch.4df65bd96837@nixpkgs.nixlore.dev>
In-Reply-To: <335094@nixpkgs.nixlore.dev>
References: <335094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335094/commits/4df65bd968372e15f072f810d5c27270d87ec102
X-GitHub-Login: eldritch-cookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 2b46e9ae0d48..2767b3fb9568 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3095,12 +3095,6 @@ self: super: {
   # Doesn't officially support hedgehog > 1.3 yet: https://github.com/coot/free-algebras/pull/33
   free-algebras = doJailbreak super.free-algebras;
 
-  # https://github.com/haskell-works/avro/pull/195
-  avro = appendPatch (pkgs.fetchpatch {
-    url = "https://github.com/haskell-works/avro/commit/5f6eb1ec8c8bac325d84b44757d4e2f8608d6939.patch";
-    sha256 = "sha256-1QEaoO8BTdvfFzMrybrf0v7cK0NbYrWOj4Mqexr+ylc=";
-  }) super.avro;
-
   pdftotext = overrideCabal (drv: {
       postPatch = ''
         # Fixes https://todo.sr.ht/~geyaeb/haskell-pdftotext/6
