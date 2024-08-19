From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/56] haskellPackages.kqueue: apply patch for GHC 9.6 core libs
Date: Mon, 19 Aug 2024 22:34:32 +0000
Message-ID: <335932.patch.29c84f4a192e@nixpkgs.nixlore.dev>
In-Reply-To: <335932@nixpkgs.nixlore.dev>
References: <335932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335932/commits/29c84f4a192e897ab0d6ba65b463bd6bfb5057c4
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghc-9.6.x.nix       | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index fcd97a908af5..90d8bc7ff034 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -156,6 +156,17 @@ self: super: {
     })];
   }) super.ConfigFile;
 
+  # Compatibility with core libs of GHC 9.6
+  # Jailbreak to lift bound on time
+  kqueue = doJailbreak (appendPatches [
+    (pkgs.fetchpatch {
+      name = "kqueue-ghc-9.6.patch";
+      url = "https://github.com/hesselink/kqueue/pull/10/commits/a2735e807d761410e776482ec04515d9cf76a7f5.patch";
+      sha256 = "18rilz4nrwcmlvll3acjx2lp7s129pviggb8fy3hdb0z34ls5j84";
+      excludes = [ ".gitignore" ];
+    })
+  ] super.kqueue);
+
   # This runs into the following GHC bug currently affecting 9.6.* and 9.8.* as
   # well as 9.10.1: https://gitlab.haskell.org/ghc/ghc/-/issues/24432
   inherit (lib.mapAttrs (_: overrideCabal (drv: {
