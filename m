From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] arc-browser: remove `set -euo pipefail`
Date: Thu, 24 Oct 2024 20:28:09 +0000
Message-ID: <351019.patch.9d2777cf4cf1@nixpkgs.nixlore.dev>
In-Reply-To: <351019@nixpkgs.nixlore.dev>
References: <351019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351019/commits/9d2777cf4cf15f16f2e0da702ef45db7e18a5e46
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`writeShellApplication` already sets `errexit`, `nounset`, and
`pipefail` by default

Refs: https://nixos.org/manual/nixpkgs/stable/#trivial-builder-writeShellApplication
(cherry picked from commit 42fbc7de66bc45e49113cef963402fd5463bbafd)
---
 pkgs/by-name/ar/arc-browser/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ar/arc-browser/package.nix b/pkgs/by-name/ar/arc-browser/package.nix
index 79c6da9d71d6..00e3e6757d83 100644
--- a/pkgs/by-name/ar/arc-browser/package.nix
+++ b/pkgs/by-name/ar/arc-browser/package.nix
@@ -39,7 +39,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       common-updater-scripts
     ];
     text = ''
-      set -euo pipefail
       redirect_url="$(curl -s -L -f "https://releases.arc.net/release/Arc-latest.dmg" -o /dev/null -w '%{url_effective}')"
       # The url scheme is: https://releases.arc.net/release/Arc-1.23.4-56789.dmg
       # We strip everything before 'Arc-' and after '.dmg'
