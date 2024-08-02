From: "Max" <max@privatevoid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: ignore SUDO_USER
Date: Fri, 02 Aug 2024 11:12:23 +0000
Message-ID: <331741.patch.89ec1b315ac9@nixpkgs.nixlore.dev>
In-Reply-To: <331741@nixpkgs.nixlore.dev>
References: <331741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331741/commits/89ec1b315ac98577a0086d99854de91c6eba3182
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 03b2dbfbeb66..57a647e0fa58 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -181,10 +181,6 @@ while [ "$#" -gt 0 ]; do
     esac
 done
 
-if [[ -n "$SUDO_USER" ]]; then
-    useSudo=1
-fi
-
 # log the given argument to stderr if verbose mode is on
 logVerbose() {
     if [ -n "$verboseScript" ]; then
