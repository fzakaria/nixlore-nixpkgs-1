From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-option: Match the behavior described in detection order
Date: Wed, 26 Mar 2025 03:34:15 +0000
Message-ID: <393283.patch.62e93c107f2d@nixpkgs.nixlore.dev>
In-Reply-To: <393283@nixpkgs.nixlore.dev>
References: <393283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393283/commits/62e93c107f2d34dc6e3f6cde1cc95c733b76703f
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set no_flake if $NIXOS_CONFIG is set or nixos-config= in $NIX_PATH
---
 pkgs/by-name/ni/nixos-option/nixos-option.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-option/nixos-option.sh b/pkgs/by-name/ni/nixos-option/nixos-option.sh
index 5690783c5657..d5d9b5b29f45 100644
--- a/pkgs/by-name/ni/nixos-option/nixos-option.sh
+++ b/pkgs/by-name/ni/nixos-option/nixos-option.sh
@@ -89,6 +89,10 @@ done
 # `--no-flake`
 # /etc/nixos/flake.nix (if exists)
 
+if [[ -n "${NIXOS_CONFIG:-}" ]] || nix-instantiate --find-file nixos-config >/dev/null 2>&1; then
+  no_flake=true
+fi
+
 if [[ -z "$flake" ]] && [[ -e /etc/nixos/flake.nix ]] && [[ "$no_flake" == "false" ]]; then
   flake="$(dirname "$(realpath /etc/nixos/flake.nix)")"
 fi
