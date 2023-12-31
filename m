From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruff: use `ruff-lsp`, not the `python3.pkgs.ruff-lsp` alias
Date: Sun, 31 Dec 2023 21:36:55 +0000
Message-ID: <277973.patch.c5be9c5bb60a@nixpkgs.nixlore.dev>
In-Reply-To: <277973@nixpkgs.nixlore.dev>
References: <277973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277973/commits/c5be9c5bb60a4dff813a0f8209971604616d94e4
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `tests` eval fails as:

    $ nix build --no-link -f. ruff.tests --arg config '{ allowAliases = false; }'
    error: attribute 'ruff-lsp' missing
        40843|   ruff = callPackage ../development/tools/ruff {
             |                                                 ^
        40844|     inherit (python3.pkgs) ruff-lsp;
---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c126053bbd4..0fbe3f8d554e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40840,9 +40840,7 @@ with pkgs;
 
   rucksack = callPackage ../development/tools/rucksack { };
 
-  ruff = callPackage ../development/tools/ruff {
-    inherit (python3.pkgs) ruff-lsp;
-  };
+  ruff = callPackage ../development/tools/ruff { };
 
   sam-ba = callPackage ../tools/misc/sam-ba { };
 
