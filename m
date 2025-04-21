From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal: simplify installPhase as a follow-up to drop crystal_1_2
Date: Mon, 21 Apr 2025 17:08:58 +0000
Message-ID: <400564.patch.a83b370032e7@nixpkgs.nixlore.dev>
In-Reply-To: <400564@nixpkgs.nixlore.dev>
References: <400564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400564/commits/a83b370032e74a6ac6bd4c16970830257def4249
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround added in e3382c257c3fd8a1d127d028851b333f1c8bb623 is unnecessary now,
since dropped crystal_1_2 in fdd64ce4046dc2986d3699144fc781057f08095b.
---
 pkgs/development/compilers/crystal/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index dfe1b2a8de67..43b9dd87d97c 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -247,8 +247,7 @@ let
         ln -s $bin/bin $out/bin
         ln -s $bin/share/bash-completion $out/share/bash-completion
         ln -s $bin/share/zsh $out/share/zsh
-        # fish completion was introduced in 1.6.0
-        test -f etc/completion.fish && ln -s $bin/share/fish $out/share/fish
+        ln -s $bin/share/fish $out/share/fish
         ln -s $lib $out/lib
 
         runHook postInstall
