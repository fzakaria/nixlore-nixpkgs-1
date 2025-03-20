From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sops: update bash/zsh completion
Date: Thu, 20 Mar 2025 21:34:15 +0000
Message-ID: <391675.patch.513912e21b85@nixpkgs.nixlore.dev>
In-Reply-To: <391675@nixpkgs.nixlore.dev>
References: <391675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391675/commits/513912e21b8596ca1fac8c2b88ae58e088dc7679
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sops/bash_autocomplete | 42 ++++++++++++++++---------
 pkgs/by-name/so/sops/package.nix       |  5 +--
 pkgs/by-name/so/sops/zsh_autocomplete  | 43 ++++++++++++++------------
 3 files changed, 55 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/so/sops/bash_autocomplete b/pkgs/by-name/so/sops/bash_autocomplete
index ab3da32a326f..bf1a309b2465 100644
--- a/pkgs/by-name/so/sops/bash_autocomplete
+++ b/pkgs/by-name/so/sops/bash_autocomplete
@@ -1,19 +1,33 @@
 #!/usr/bin/env bash
-# based on https://github.com/urfave/cli/blob/v2.3.0/autocomplete/bash_autocomplete
+# based on https://github.com/urfave/cli/blob/v3.0.0-beta1.01/autocomplete/bash_autocomplete
 
-_cli_bash_autocomplete() {
-    if [[ "${COMP_WORDS[0]}" != "source" ]]; then
-        local cur opts
-        COMPREPLY=()
-        cur="${COMP_WORDS[COMP_CWORD]}"
-        if [[ "$cur" == "-"* ]]; then
-            opts=$("${COMP_WORDS[@]:0:$COMP_CWORD}" "${cur}" --generate-bash-completion)
-        else
-            opts=$("${COMP_WORDS[@]:0:$COMP_CWORD}" --generate-bash-completion)
-        fi
-        IFS=$'\n' read -d '' -ra COMPREPLY < <(compgen -W "${opts}" -- "${cur}")
-        return 0
+# Macs have bash3 for which the bash-completion package doesn't include
+# _init_completion. This is a minimal version of that function.
+__sops_init_completion() {
+  COMPREPLY=()
+  _get_comp_words_by_ref "$@" cur prev words cword
+}
+
+__sops_bash_autocomplete() {
+  if [[ "${COMP_WORDS[0]}" != "source" ]]; then
+    local cur opts base words
+    COMPREPLY=()
+    cur="${COMP_WORDS[COMP_CWORD]}"
+    if declare -F _init_completion >/dev/null 2>&1; then
+      _init_completion -n "=:" || return
+    else
+      __sops_init_completion -n "=:" || return
+    fi
+    words=("${words[@]:0:$cword}")
+    if [[ "$cur" == "-"* ]]; then
+      requestComp="${words[*]} ${cur} --generate-bash-completion"
+    else
+      requestComp="${words[*]} --generate-bash-completion"
     fi
+    opts=$(eval "${requestComp}" 2>/dev/null)
+    COMPREPLY=($(compgen -W "${opts}" -- ${cur}))
+    return 0
+  fi
 }
 
-complete -o bashdefault -o default -o nospace -F _cli_bash_autocomplete sops
+complete -o bashdefault -o default -o nospace -F __sops_bash_autocomplete sops
diff --git a/pkgs/by-name/so/sops/package.nix b/pkgs/by-name/so/sops/package.nix
index a03f16303cc5..1fa099754d91 100644
--- a/pkgs/by-name/so/sops/package.nix
+++ b/pkgs/by-name/so/sops/package.nix
@@ -41,8 +41,9 @@ buildGo122Module rec {
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
-    installShellCompletion --cmd sops --bash ${./bash_autocomplete}
-    installShellCompletion --cmd sops --zsh ${./zsh_autocomplete}
+    installShellCompletion --cmd sops \
+      --bash ${./bash_autocomplete} \
+      --zsh ${./zsh_autocomplete}
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
diff --git a/pkgs/by-name/so/sops/zsh_autocomplete b/pkgs/by-name/so/sops/zsh_autocomplete
index 1569af633dc8..9c8a12b33c40 100644
--- a/pkgs/by-name/so/sops/zsh_autocomplete
+++ b/pkgs/by-name/so/sops/zsh_autocomplete
@@ -1,25 +1,30 @@
 #compdef sops
+compdef _sops sops
 
-## based on https://github.com/urfave/cli/blob/v2.3.0/autocomplete/zsh_autocomplete
+## based on https://github.com/urfave/cli/blob/v3.0.0-beta1.01/autocomplete/zsh_autocomplete
 
-_cli_zsh_autocomplete() {
+_sops() {
+	local -a opts # Declare a local array
+	local current
+	current=${words[-1]} # -1 means "the last element"
+	if [[ "$current" == "-"* ]]; then
+		# Current word starts with a hyphen, so complete flags/options
+		opts=("${(@f)$(${words[@]:0:#words[@]-1} ${current} --generate-bash-completion)}")
+	else
+		# Current word does not start with a hyphen, so complete subcommands
+		opts=("${(@f)$(${words[@]:0:#words[@]-1} --generate-bash-completion)}")
+	fi
 
-  local -a opts
-  local cur
-  cur=${words[-1]}
-  if [[ "$cur" == "-"* ]]; then
-    opts=("${(@f)$(_CLI_ZSH_AUTOCOMPLETE_HACK=1 ${words[@]:0:#words[@]-1} ${cur} --generate-bash-completion)}")
-  else
-    opts=("${(@f)$(_CLI_ZSH_AUTOCOMPLETE_HACK=1 ${words[@]:0:#words[@]-1} --generate-bash-completion)}")
-  fi
-
-  if [[ "${opts[1]}" != "" ]]; then
-    _describe 'values' opts
-  else
-    _files
-  fi
-
-  return
+	if [[ "${opts[1]}" != "" ]]; then
+		_describe 'values' opts
+	else
+		_files
+	fi
 }
 
-compdef _cli_zsh_autocomplete sops
+# Don't run the completion function when being source-ed or eval-ed.
+# See https://github.com/urfave/cli/issues/1874 for discussion.
+if [ "$funcstack[1]" = "_sops" ]; then
+	_sops
+fi
+
