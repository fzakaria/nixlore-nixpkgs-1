From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: add `versionCheckKeepEnvironment` parameter
Date: Sat, 31 May 2025 22:10:10 +0000
Message-ID: <411609.rc2118302929@nixpkgs.nixlore.dev>
In-Reply-To: <411609.rc2115937291@nixpkgs.nixlore.dev>
References: <411609@nixpkgs.nixlore.dev> <411609.rc2115937291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411609#discussion_r2118302929
X-GitHub-Login: doronbehar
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

> What I mean is that it is perhaps better to describe what those attributes are doing without mentioning to not use one or another.

They have very closely related meaning, so I don't find that mentioning too bad. However you do have a point, and that makes me suggest merging them into a single setting - maybe such that a `versionCheckKeepEnvironment = "all";` would be treated like `versionCheckDontIgnoreEnvironment = true`? What do you think @defelo ? I should also note that it shouldn't be too bad to perform a seemingly breaking change for `versionCheckDontIgnoreEnvironment`, as this attribute support is very new.
