From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/bash: Avoid undefined TITLE in prompt
Date: Wed, 12 Mar 2025 18:21:50 +0000
Message-ID: <389305.patch.e6b7b636e376@nixpkgs.nixlore.dev>
In-Reply-To: <389305@nixpkgs.nixlore.dev>
References: <389305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389305/commits/e6b7b636e376f11480bff236a3de4139e7c84933
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/bash/bash.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
index b5bcc3bf2b24..a514ca0512c9 100644
--- a/nixos/modules/programs/bash/bash.nix
+++ b/nixos/modules/programs/bash/bash.nix
@@ -91,8 +91,9 @@ in
             ((UID)) && PROMPT_COLOR="1;32m"
 
             # Emacs term mode doesn't support xterm title escape sequence (\e]0;)
+            local TITLE=""
             if [ ! -n "$INSIDE_EMACS" ]; then
-              local TITLE="\[\e]0;\u@\h: \w\a\]"
+              TITLE="\[\e]0;\u@\h: \w\a\]"
             fi
 
             PS1="\n\[\033[$PROMPT_COLOR\][$TITLE\u@\h:\w]\\$\[\033[0m\] "
