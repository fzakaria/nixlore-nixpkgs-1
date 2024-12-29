From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixos-option: add warn when Flake is used
Date: Sun, 29 Dec 2024 15:15:01 +0000
Message-ID: <369151.patch.f6c458dfc1d8@nixpkgs.nixlore.dev>
In-Reply-To: <369151@nixpkgs.nixlore.dev>
References: <369151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369151/commits/f6c458dfc1d8767995b4eb2cf80070561ae6a9dc
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixos-option/nixos-option.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/nix/nixos-option/nixos-option.sh b/pkgs/tools/nix/nixos-option/nixos-option.sh
index 9d7af1a0c97e..c5a977d49456 100644
--- a/pkgs/tools/nix/nixos-option/nixos-option.sh
+++ b/pkgs/tools/nix/nixos-option/nixos-option.sh
@@ -66,6 +66,8 @@ if [[ -z "$flake" ]] && [[ -e /etc/nixos/flake.nix ]] && [[ "$no_flake" == "fals
 fi
 
 if [[ -n "$flake" ]]; then
+  echo >&2 "[WARN] Flake support in nixos-option is experimental and has known issues."
+
   if [[ $flake =~ ^(.*)\#([^\#\"]*)$ ]]; then
     flake="${BASH_REMATCH[1]}"
     flakeAttr="${BASH_REMATCH[2]}"
