From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release: build Emacs lisp packages on hydra again
Date: Wed, 12 Mar 2025 16:49:20 +0000
Message-ID: <389280.patch.3321d61cf35d@nixpkgs.nixlore.dev>
In-Reply-To: <389280@nixpkgs.nixlore.dev>
References: <389280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389280/commits/3321d61cf35d9a56dbebccbe29d5945c324a8feb
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These build jobs were removed from hydra to speed up the security
bump[1] of Emacs 30.

[1]: https://github.com/NixOS/nixpkgs/pull/386348
---
 pkgs/top-level/release.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 2e5b64ac383a..cadc9c535976 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -355,7 +355,7 @@ let
 
       # Language packages disabled in https://github.com/NixOS/nixpkgs/commit/ccd1029f58a3bb9eca32d81bf3f33cb4be25cc66
 
-      #emacsPackages = packagePlatforms pkgs.emacsPackages;
+      emacsPackages = packagePlatforms pkgs.emacs.pkgs;
       #rPackages = packagePlatforms pkgs.rPackages;
       ocamlPackages = { };
       perlPackages = { };
