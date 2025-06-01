From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: add `versionCheckKeepEnvironment` parameter
Date: Sun, 01 Jun 2025 17:41:49 +0000
Message-ID: <411609.rc2119374675@nixpkgs.nixlore.dev>
In-Reply-To: <411609.rc2115937291@nixpkgs.nixlore.dev>
References: <411609@nixpkgs.nixlore.dev> <411609.rc2115937291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411609#discussion_r2119374675
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/versionCheckHook.section.md b/doc/hooks/versionCheckHook.section.md
> @@ -33,6 +33,8 @@ The variables that this phase control are:
>  - `dontVersionCheck`: Disable adding this hook to the [`preInstallCheckHooks`](#ssec-installCheck-phase). Useful if you do want to load the bash functions of the hook, but run them differently.
>  - `versionCheckProgram`: The full path to the program that should print the `${version}` string. Defaults roughly to `${placeholder "out"}/bin/${pname}`. Using `$out` in the value of this variable won't work, as environment variables from this variable are not expanded by the hook. Hence using `placeholder` is unavoidable.
>  - `versionCheckProgramArg`: The argument that needs to be passed to `versionCheckProgram`. If undefined the hook tries first `--help` and then `--version`. Examples: `version`, `-V`, `-v`.
> +- `versionCheckKeepEnvironment`: A list of environment variables to keep and pass to the command.
> +- `versionCheckDontIgnoreEnvironment`: Don't use `--ignore-environment` and pass all environment variables to the command. Prefer `versionCheckKeepEnvironment` if possible.

@drupol @doronbehar I merged them now and adjusted the only use of `versionCheckDontIgnoreEnvironment` so far.
