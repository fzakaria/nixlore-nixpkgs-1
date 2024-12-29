From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixos-option: move default nixos argument to shell script
Date: Sun, 29 Dec 2024 15:15:03 +0000
Message-ID: <369151.patch.aded75844f7f@nixpkgs.nixlore.dev>
In-Reply-To: <369151@nixpkgs.nixlore.dev>
References: <369151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369151/commits/aded75844f7f1b564780d394f2d71f4a9a5ad27c
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-option/nixos-option.nix | 4 ++--
 pkgs/by-name/ni/nixos-option/nixos-option.sh  | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-option/nixos-option.nix b/pkgs/by-name/ni/nixos-option/nixos-option.nix
index 3d26fea6ec1b..9ffe7beb62c6 100644
--- a/pkgs/by-name/ni/nixos-option/nixos-option.nix
+++ b/pkgs/by-name/ni/nixos-option/nixos-option.nix
@@ -1,11 +1,11 @@
 {
-  nixos ? import <nixpkgs/nixos> { },
+  nixos,
   # list representing a nixos option path (e.g. ['console' 'enable']), or a
   # prefix of such a path (e.g. ['console']), or a string representing the same
   # (e.g. 'console.enable')
   path,
   # whether to recurse down the config attrset and show each set value instead
-  recursive ? false,
+  recursive,
 }:
 
 let
diff --git a/pkgs/by-name/ni/nixos-option/nixos-option.sh b/pkgs/by-name/ni/nixos-option/nixos-option.sh
index c5a977d49456..3c4a39626e58 100644
--- a/pkgs/by-name/ni/nixos-option/nixos-option.sh
+++ b/pkgs/by-name/ni/nixos-option/nixos-option.sh
@@ -5,7 +5,7 @@ set -eou pipefail
 recursive=false
 no_flake=false
 positional_args=()
-nix_args=()
+nix_args=(--arg nixos "import <nixpkgs/nixos> { }")
 flake=""
 
 while [[ $# -gt 0 ]]; do
