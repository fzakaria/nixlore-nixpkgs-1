From: "jkachmar" <j@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tcld: init at 0.40.0
Date: Wed, 07 May 2025 17:31:16 +0000
Message-ID: <404991.patch.6212420849ef@nixpkgs.nixlore.dev>
In-Reply-To: <404991@nixpkgs.nixlore.dev>
References: <404991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404991/commits/6212420849ef29467bd1c6bf44ea4dc8cc493490
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcld/bash_autocomplete | 33 ++++++++++++++++++
 pkgs/by-name/tc/tcld/compgen.patch     | 15 ++++++++
 pkgs/by-name/tc/tcld/package.nix       | 47 ++++++++++++++++++++++++++
 pkgs/by-name/tc/tcld/zsh_autocomplete  | 22 ++++++++++++
 4 files changed, 117 insertions(+)
 create mode 100644 pkgs/by-name/tc/tcld/bash_autocomplete
 create mode 100644 pkgs/by-name/tc/tcld/compgen.patch
 create mode 100644 pkgs/by-name/tc/tcld/package.nix
 create mode 100644 pkgs/by-name/tc/tcld/zsh_autocomplete

diff --git a/pkgs/by-name/tc/tcld/bash_autocomplete b/pkgs/by-name/tc/tcld/bash_autocomplete
new file mode 100644
index 000000000000..e4483a0087f6
--- /dev/null
+++ b/pkgs/by-name/tc/tcld/bash_autocomplete
@@ -0,0 +1,33 @@
+#! /bin/bash
+# based on https://github.com/urfave/cli/blob/v2.27.6/autocomplete/bash_autocomplete
+
+# Macs have bash3 for which the bash-completion package doesn't include
+# _init_completion. This is a minimal version of that function.
+_cli_init_completion() {
+  COMPREPLY=()
+  _get_comp_words_by_ref "$@" cur prev words cword
+}
+
+_cli_bash_autocomplete() {
+  if [[ "${COMP_WORDS[0]}" != "source" ]]; then
+    local cur opts base words
+    COMPREPLY=()
+    cur="${COMP_WORDS[COMP_CWORD]}"
+    if declare -F _init_completion >/dev/null 2>&1; then
+      _init_completion -n "=:" || return
+    else
+      _cli_init_completion -n "=:" || return
+    fi
+    words=("${words[@]:0:$cword}")
+    if [[ "$cur" == "-"* ]]; then
+      requestComp="${words[*]} ${cur} --generate-bash-completion"
+    else
+      requestComp="${words[*]} --generate-bash-completion"
+    fi
+    opts=$(eval "${requestComp}" 2>/dev/null)
+    COMPREPLY=($(compgen -W "${opts}" -- ${cur}))
+    return 0
+  fi
+}
+
+complete -o bashdefault -o default -o nospace -F _cli_bash_autocomplete tcld
diff --git a/pkgs/by-name/tc/tcld/compgen.patch b/pkgs/by-name/tc/tcld/compgen.patch
new file mode 100644
index 000000000000..5c9c615dac12
--- /dev/null
+++ b/pkgs/by-name/tc/tcld/compgen.patch
@@ -0,0 +1,15 @@
+diff --git a/app/app.go b/app/app.go
+index 57a9b36fdb..96acf94dc1 100644
+--- a/app/app.go
++++ b/app/app.go
+@@ -28,6 +28,7 @@
+ 			EnableDebugLogsFlag,
+ 		},
+ 		Commands: params.Commands,
++		EnableBashCompletion: true,
+ 	}
+ 
+ 	return app, nil
+diff --git a/compgen.patch b/compgen.patch
+new file mode 100644
+index 0000000000..e69de29bb2
diff --git a/pkgs/by-name/tc/tcld/package.nix b/pkgs/by-name/tc/tcld/package.nix
new file mode 100644
index 000000000000..eb2f64dc5c39
--- /dev/null
+++ b/pkgs/by-name/tc/tcld/package.nix
@@ -0,0 +1,47 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  stdenvNoCC,
+  installShellFiles,
+  nix-update-script,
+  ...
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "tcld";
+  version = "0.40.0";
+  src = fetchFromGitHub {
+    owner = "temporalio";
+    repo = "tcld";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-bIJSvop1T3yiLs/LTgFxIMmObfkVfvvnONyY4Bsjj8g=";
+  };
+  vendorHash = "sha256-GOko8nboj7eN4W84dqP3yLD6jK7GA0bANV0Tj+1GpgY=";
+  ldFlags = [
+    "-s"
+    "-w"
+  ];
+
+  # FIXME: Remove after https://github.com/temporalio/tcld/pull/447 lands.
+  patches = [ ./compgen.patch ];
+
+  # NOTE: Some tests appear to require (local only?) network access, which
+  # doesn't work in the sandbox.
+  __darwinAllowLocalNetworking = true;
+
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
+    installShellCompletion --cmd tcld --bash ${./bash_autocomplete}
+    installShellCompletion --cmd tcld --zsh ${./zsh_autocomplete}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "The temporal cloud cli.";
+    homepage = "https://www.github.com/temporalio/tcld";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.mercury ];
+  };
+})
diff --git a/pkgs/by-name/tc/tcld/zsh_autocomplete b/pkgs/by-name/tc/tcld/zsh_autocomplete
new file mode 100644
index 000000000000..40f8a9b2c763
--- /dev/null
+++ b/pkgs/by-name/tc/tcld/zsh_autocomplete
@@ -0,0 +1,22 @@
+#compdef $PROG
+
+## based on https://github.com/urfave/cli/blob/v2.27.6/autocomplete/zsh_autocomplete
+
+_cli_zsh_autocomplete() {
+  local -a opts
+  local cur
+  cur=${words[-1]}
+  if [[ "$cur" == "-"* ]]; then
+    opts=("${(@f)$(${words[@]:0:#words[@]-1} ${cur} --generate-bash-completion)}")
+  else
+    opts=("${(@f)$(${words[@]:0:#words[@]-1} --generate-bash-completion)}")
+  fi
+
+  if [[ "${opts[1]}" != "" ]]; then
+    _describe 'values' opts
+  else
+    _files
+  fi
+}
+
+compdef _cli_zsh_autocomplete tcld
