From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh: only run shell initialization in /etc/zshenv when RCs are enabled
Date: Fri, 08 Nov 2024 18:29:41 +0000
Message-ID: <354559.patch.22262adb0d8b@nixpkgs.nixlore.dev>
In-Reply-To: <354559@nixpkgs.nixlore.dev>
References: <354559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354559/commits/22262adb0d8ba8566da6517608e0a9f26865160f
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/zsh/zsh.nix | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
index 820d8daf81f1..d6e2dc0346a4 100644
--- a/nixos/modules/programs/zsh/zsh.nix
+++ b/nixos/modules/programs/zsh/zsh.nix
@@ -182,21 +182,23 @@ in
         if [ -n "''${__ETC_ZSHENV_SOURCED-}" ]; then return; fi
         __ETC_ZSHENV_SOURCED=1
 
-        if [ -z "''${__NIXOS_SET_ENVIRONMENT_DONE-}" ]; then
-            . ${config.system.build.setEnvironment}
-        fi
+        if [[ -o rcs ]]; then
+          if [ -z "''${__NIXOS_SET_ENVIRONMENT_DONE-}" ]; then
+              . ${config.system.build.setEnvironment}
+          fi
 
-        HELPDIR="${pkgs.zsh}/share/zsh/$ZSH_VERSION/help"
+          HELPDIR="${pkgs.zsh}/share/zsh/$ZSH_VERSION/help"
 
-        # Tell zsh how to find installed completions.
-        for p in ''${(z)NIX_PROFILES}; do
-            fpath=($p/share/zsh/site-functions $p/share/zsh/$ZSH_VERSION/functions $p/share/zsh/vendor-completions $fpath)
-        done
+          # Tell zsh how to find installed completions.
+          for p in ''${(z)NIX_PROFILES}; do
+              fpath=($p/share/zsh/site-functions $p/share/zsh/$ZSH_VERSION/functions $p/share/zsh/vendor-completions $fpath)
+          done
 
-        # Setup custom shell init stuff.
-        ${cfge.shellInit}
+          # Setup custom shell init stuff.
+          ${cfge.shellInit}
 
-        ${cfg.shellInit}
+          ${cfg.shellInit}
+        fi
 
         # Read system-wide modifications.
         if test -f /etc/zshenv.local; then
