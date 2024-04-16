From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/41] release-haskell.nix/mergeable: include shellcheck
Date: Tue, 16 Apr 2024 21:44:35 +0000
Message-ID: <304640.patch.40bc356bc601@nixpkgs.nixlore.dev>
In-Reply-To: <304640@nixpkgs.nixlore.dev>
References: <304640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304640/commits/40bc356bc601d0441e235c447634ff5551ee78e1
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgs.shellcheck is (indirectly via nix-info-tested) a channel blocker.
---
 pkgs/top-level/release-haskell.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 4f922ab67ac3..40e27ab7810e 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -610,6 +610,7 @@ let
             jobs.pandoc
             jobs.stack
             jobs.stylish-haskell
+            jobs.shellcheck
             # important haskell (library) packages
             jobs.haskellPackages.cabal-plan
             jobs.haskellPackages.distribution-nixpkgs
