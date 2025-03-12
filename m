From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/bash: Set prompt as function to exit early ...
Date: Wed, 12 Mar 2025 18:21:47 +0000
Message-ID: <389305.patch.72f950257040@nixpkgs.nixlore.dev>
In-Reply-To: <389305@nixpkgs.nixlore.dev>
References: <389305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389305/commits/72f9502570409322fd5267d51ba5a25840861524
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... for dumb prompt using guard clause (invert-select logic) rather than
    nested if-s.
---
 nixos/modules/programs/bash/bash.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
index 213f0d2698ae..a7e38bf06a36 100644
--- a/nixos/modules/programs/bash/bash.nix
+++ b/nixos/modules/programs/bash/bash.nix
@@ -82,7 +82,11 @@ in
       promptInit = lib.mkOption {
         default = ''
           # Provide a nice prompt if the terminal supports it.
-          if [ "$TERM" != "dumb" ] || [ -n "$INSIDE_EMACS" ]; then
+          set_prompt() {
+            if [ "$TERM" == "dumb" ] && [ ! -n "$INSIDE_EMACS" ]; then
+              return
+            fi
+
             PROMPT_COLOR="1;31m"
             ((UID)) && PROMPT_COLOR="1;32m"
             if [ -n "$INSIDE_EMACS" ]; then
@@ -94,7 +98,9 @@ in
             if test "$TERM" = "xterm"; then
               PS1="\[\033]2;\h:\u:\w\007\]$PS1"
             fi
-          fi
+          }
+
+          set_prompt
         '';
         description = ''
           Shell script code used to initialise the bash prompt.
