From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] devShellTools.buildShellEnv
Date: Tue, 22 Jul 2025 06:09:21 +0000
Message-ID: <330822.rc2221330723@nixpkgs.nixlore.dev>
In-Reply-To: <330822.rc1808959775@nixpkgs.nixlore.dev>
References: <330822@nixpkgs.nixlore.dev> <330822.rc1808959775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330822#discussion_r2221330723
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dev-shell-tools/default.nix b/pkgs/build-support/dev-shell-tools/default.nix
> @@ -62,4 +65,92 @@ rec {
> [...]
> +      passAsFile = [ "bashEnv" "bashrc" "runShell" ];
> +      bashEnv = toBashEnv { inherit env; };
> +      bashrc = ''
> +        export NIXPKGS_SHELL_TMP="$(mktemp -d --tmpdir nixpkgs-shell-${name}.XXXXXX)"
> +        export TMPDIR="$NIXPKGS_SHELL_TMP"
> +        export TEMPDIR="$NIXPKGS_SHELL_TMP"
> +        export TMP="$NIXPKGS_SHELL_TMP"
> +        export TEMP="$NIXPKGS_SHELL_TMP"

It is a shell for a build, at least in principle, so yes
