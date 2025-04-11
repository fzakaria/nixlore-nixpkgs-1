From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskell.packages.ghc9101.feed: relax too strict upper bound on base
Date: Fri, 11 Apr 2025 18:21:32 +0000
Message-ID: <397978.patch.2ec80877b3e0@nixpkgs.nixlore.dev>
In-Reply-To: <397978@nixpkgs.nixlore.dev>
References: <397978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397978/commits/2ec80877b3e009f0802f5e170c436b0b7e996b08
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index dd66bce5ba61..80139c5527bd 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -103,6 +103,8 @@ self: super: {
   tree-diff = doJailbreak super.tree-diff; # base <4.20
   tree-sitter = doJailbreak super.tree-sitter; # containers <0.7, filepath <1.5
   time-compat = doJailbreak super.time-compat; # base <4.20
+  # https://github.com/haskell-party/feed/issues/73
+  feed = doJailbreak super.feed; # base
 
   bitvec = doJailbreak super.bitvec; # primitive <0.9
 
