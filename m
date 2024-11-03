From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 03 Nov 2024 14:42:25 +0000
Message-ID: <347194.rc1826997502@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1821551348@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1821551348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1826997502
X-GitHub-Login: wolfgangwalther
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

Note, how the line in the original code for structuredAttrs / arrays has the quotes and parens flipped, thus no eval:

```
local -a user_args=("${makeWrapperArgs[@]}")
```

Overall, my conclusion is: We should leave the `python/wrap.sh` hook alone for now. It already considers structuredAttrs and deals with them properly, imho (i.e. no eval + preserving spaces). Thus, to move us closer to structuredAttrs-by-default we'll need to go fix all those packages using `makeWrapperArgs`. And only when we have fixed those, we can maybe do something about the eval behavior here.
