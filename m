From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Thu, 14 Nov 2024 16:02:00 +0000
Message-ID: <347194.rc1842481602@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1821551348@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1821551348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1842481602
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrap.sh b/pkgs/development/interpreters/python/wrap.sh
> @@ -71,26 +75,20 @@ wrapPythonProgramsIn() {
> [...]
> -                        local -a user_args="(${makeWrapperArgs:-})"
> -                    fi
> -
> -                    local -a wrapProgramArgs=("${wrap_args[@]}" "${user_args[@]}")
> +                    # If makeWrapperArgs is IFS-separated string,
> +                    # Bash-expand it for compatibility purposes.
> +                    expandStringAndConcatTo wrapProgramArgs makeWrapperArgs
> +                    echoCmd 'wrapProgram args' "${wrapProgramArgs[@]}"

I'll drop the commit.
