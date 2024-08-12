From: "Kanashimia" <chad@redpilled.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: don't run sudo in sudo
Date: Mon, 12 Aug 2024 00:03:29 +0000
Message-ID: <334013.patch.b6b92efc4195@nixpkgs.nixlore.dev>
In-Reply-To: <334013@nixpkgs.nixlore.dev>
References: <334013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334013/commits/b6b92efc4195f346dfd6c3fafdb55aba3f4bf343
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone just didn't read the code while making changes?
run0 sets SUDO_USER which is broken because of this check.
I think the code in buildHostCmd is redundant after this change, needs checking.
---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 39b7f865b669..0519e41b803a 100755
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
