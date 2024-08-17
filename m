From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.emacsql-sqlite: fix override for new versions
Date: Sat, 17 Aug 2024 22:06:02 +0000
Message-ID: <335473.patch.5ae45fd67603@nixpkgs.nixlore.dev>
In-Reply-To: <335473@nixpkgs.nixlore.dev>
References: <335473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335473/commits/5ae45fd67603e947a8d86b9ba411fc68a12e5385
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since "20240808.2016"[1], emacsql-sqlite is just a stub so there is no
need to override it.

Fixes https://hydra.nix-community.org/build/490589

[1]: https://github.com/magit/emacsql/blob/c786ea159facf5892e9c4e5b7bdda44da95cd62e/emacsql-sqlite.el#L13
---
 .../editors/emacs/elisp-packages/melpa-packages.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 25dd378f03f6..51d554992558 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -199,7 +199,7 @@ let
           stripDebugList = [ "share" ];
         });
 
-        emacsql-sqlite = super.emacsql-sqlite.overrideAttrs (old: {
+        emacsql-sqlite = super.emacsql-sqlite.overrideAttrs (old: lib.optionalAttrs (lib.versionOlder old.version "20240808.2016") {
           buildInputs = old.buildInputs ++ [ pkgs.sqlite ];
 
           postBuild = ''
