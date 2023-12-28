From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.@antora/cli: fix eval by removing `main-programs.nix` entry
Date: Thu, 28 Dec 2023 09:05:13 +0000
Message-ID: <277284.patch.5f1c63ac1f1d@nixpkgs.nixlore.dev>
In-Reply-To: <277284@nixpkgs.nixlore.dev>
References: <277284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277284/commits/5f1c63ac1f1d0d7cbbd0bc2913362cd7655ec1be
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change evaluation fails as:

    $ nix build -f . 'nodePackages."@antora/cli"'
       error: function 'anonymous lambda' called with unexpected argument 'meta'
---
 pkgs/development/node-packages/main-programs.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
index 7b57757a07cc..8c243736594b 100644
--- a/pkgs/development/node-packages/main-programs.nix
+++ b/pkgs/development/node-packages/main-programs.nix
@@ -9,7 +9,6 @@
 
   # Packages that provide a single executable.
   "@angular/cli" = "ng";
-  "@antora/cli" = "antora";
   "@astrojs/language-server" = "astro-ls";
   "@babel/cli" = "babel";
   "@commitlint/cli" = "commitlint";
