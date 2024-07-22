From: =?utf-8?q?Dimitrije_Radojevi=C4=87?= <me@dimitrije.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.janestreet: Remove unused argument.
Date: Mon, 22 Jul 2024 16:53:42 +0000
Message-ID: <329201.patch.3623304fceb3@nixpkgs.nixlore.dev>
In-Reply-To: <329201@nixpkgs.nixlore.dev>
References: <329201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329201/commits/3623304fceb341c6e9a5035f8d304b2356e0d5b7
X-GitHub-Login: dimitrijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/janestreet/0.17.nix | 1 -
 pkgs/top-level/ocaml-packages.nix                  | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.17.nix b/pkgs/development/ocaml-modules/janestreet/0.17.nix
index ba975429fbd1..35f49bf6d02f 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.17.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.17.nix
@@ -1,7 +1,6 @@
 {
   self,
   bash,
-  fetchpatch,
   fzf,
   lib,
   openssl,
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index c8155fce0efb..a4124e665121 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -768,7 +768,7 @@ let
       then import ../development/ocaml-modules/janestreet/0.17.nix
          {
            inherit self;
-           inherit (pkgs) bash fetchpatch fzf lib openssl zstd;
+           inherit (pkgs) bash fzf lib openssl zstd;
          }
       else if lib.versionOlder "4.13.1" ocaml.version
       then import ../development/ocaml-modules/janestreet/0.16.nix {
