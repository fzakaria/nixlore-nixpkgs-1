From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos-option: use `git rev-parse --show-toplevel` to check for Git repo
Date: Sun, 29 Dec 2024 15:15:06 +0000
Message-ID: <369151.patch.8710aa0a55ab@nixpkgs.nixlore.dev>
In-Reply-To: <369151@nixpkgs.nixlore.dev>
References: <369151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369151/commits/8710aa0a55abca3a4769882f643c455ea8807634
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-option/nixos-option.sh | 4 +++-
 pkgs/by-name/ni/nixos-option/package.nix     | 2 ++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-option/nixos-option.sh b/pkgs/by-name/ni/nixos-option/nixos-option.sh
index 3c4a39626e58..81dbc523f4b7 100644
--- a/pkgs/by-name/ni/nixos-option/nixos-option.sh
+++ b/pkgs/by-name/ni/nixos-option/nixos-option.sh
@@ -74,7 +74,9 @@ if [[ -n "$flake" ]]; then
   fi
   # Unlike nix cli, builtins.getFlake infer path:// when a path is given
   # See https://github.com/NixOS/nix/issues/5836
-  if [[ -d "$flake" ]] && [[ -e "$flake/.git" ]] ; then
+  # Using `git rev-parse --show-toplevel` since we can't assume the flake dir
+  # itself is a git repo, because the flake could be in a sub directory
+  if [[ -d "$flake" ]] && git -C "$flake" rev-parse --show-toplevel &>/dev/null; then
     flake="git+file://$(realpath "$flake")"
   fi
   if [[ -z "${flakeAttr:-}" ]]; then
diff --git a/pkgs/by-name/ni/nixos-option/package.nix b/pkgs/by-name/ni/nixos-option/package.nix
index 10f1f51833ac..ce9f924766d7 100644
--- a/pkgs/by-name/ni/nixos-option/package.nix
+++ b/pkgs/by-name/ni/nixos-option/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   coreutils,
+  git,
   installShellFiles,
   jq,
   makeWrapper,
@@ -56,6 +57,7 @@ stdenvNoCC.mkDerivation {
       --prefix PATH : ${
         lib.makeBinPath [
           coreutils
+          git
           jq
           man-db
           nix
