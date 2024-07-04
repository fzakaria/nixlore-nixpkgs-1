From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: init
Date: Thu, 04 Jul 2024 19:47:22 +0000
Message-ID: <320266.rc1666029857@nixpkgs.nixlore.dev>
In-Reply-To: <320266.rc1645254630@nixpkgs.nixlore.dev>
References: <320266@nixpkgs.nixlore.dev> <320266.rc1645254630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320266#discussion_r1666029857
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/versionCheckHook.section.md b/doc/hooks/versionCheckHook.section.md
> @@ -0,0 +1,35 @@
> [...]
> +Note that for [`buildPythonPackage`](#buildpythonpackage-function) and [`buildPythonApplication`](#buildpythonapplication-function), `doInstallCheck` is enabled by default.
> +
> +It does so in a clean environment (using `env --ignore-environment`), and it checks for the `${version}` string in both the `stdout` and the `stderr` of the command. It will report to you in the build log the output it received and it will fail the build if it failed to find `${version}`.
> +
> +The variables that this phase control are:
> +
> +- `dontVersionCheck`: Disable adding this hook to the [`preDistPhases`](#var-stdenv-preDist). Useful if you do want to load the bash functions of the hook, but run them differently.
> +- `versionCheckProgram`: The full path to the program that should print the `${version}` string. Defaults roughly to `$out/bin/$pname`.

As someone who stumbled into this check being applied, it was confusing to me that `versionCheckProgram` had to be a full path. The placeholder does work.
