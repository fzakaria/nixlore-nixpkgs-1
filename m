From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/48] Disable all incompatible plugins because HLS set them all as unbuildable
Date: Tue, 12 Dec 2023 04:42:58 +0000
Message-ID: <273710.patch.2af29a0553c1@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/2af29a0553c1985e6de29ae10c02370c4c4c11f0
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 81b1ee84b9bd..8e7ecf8691e6 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -125,13 +125,18 @@ self: super: {
       "-f-splice"
       "-f-gadt"
       "-f-floskell"
+      "-f-fourmolu"
+      "-f-ormolu"
       "-f-stylishhaskell"
+      "-f-refactor"
     ]) ++ (drv.configureFlags or []);
   }) (super.haskell-language-server.override {
       hls-refactor-plugin = null;
       hls-class-plugin = null;
+      hls-fourmolu-plugin = null;
       hls-gadt-plugin = null;
       hls-hlint-plugin = null;
+      hls-ormolu-plugin = null;
       hls-rename-plugin = null;
       hls-stylish-haskell-plugin = null;
       hls-floskell-plugin = null;
