From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: init
Date: Fri, 11 Oct 2024 01:24:50 +0000
Message-ID: <320266.rc1796295510@nixpkgs.nixlore.dev>
In-Reply-To: <320266.patch.eb49fb355e82@nixpkgs.nixlore.dev>
References: <320266@nixpkgs.nixlore.dev> <320266.patch.eb49fb355e82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320266#discussion_r1796295510
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/versionCheckHook.section.md b/doc/hooks/versionCheckHook.section.md
> @@ -0,0 +1,35 @@
> [...]
> +
> +Note that for [`buildPythonPackage`](#buildpythonpackage-function) and [`buildPythonApplication`](#buildpythonapplication-function), `doInstallCheck` is enabled by default.
> +
> +It does so in a clean environment (using `env --ignore-environment`), and it checks for the `${version}` string in both the `stdout` and the `stderr` of the command. It will report to you in the build log the output it received and it will fail the build if it failed to find `${version}`.
> +
> +The variables that this phase control are:
> +
> +- `dontVersionCheck`: Disable adding this hook to the [`preDistPhases`](#var-stdenv-preDist). Useful if you do want to load the bash functions of the hook, but run them differently.

I created https://github.com/NixOS/nixpkgs/pull/347826 to fix typos.
