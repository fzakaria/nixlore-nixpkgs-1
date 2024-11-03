From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 03 Nov 2024 14:28:58 +0000
Message-ID: <347194.rc1826994817@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1821551348@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1821551348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1826994817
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

I justed looked at with a fresh mind again ... and the following line is **nasty**:

```
                        local -a user_args="(${makeWrapperArgs:-})"
```

It causes hidden eval. Here's how:

Consider:
```
+ a=1
+ b='$a'
+ declare -p a b
declare -- a="1"
declare -- b="\$a"
```

When you now do `declare -a c=($b)`, then this will happen:

```
+ c=('$a')
+ declare -a c
+ declare -p c
declare -a c=([0]="\$a")
```

Note, how bash splits that up into an assignment to `c` - and a secondary `declare -a` command. That means `($b)` is parsed on its own, as an array already.

But now you do this, you add quotes around it: `declare -a d="($b)"`. Surely my first instinct would be that this prevents some kind of eval or so. But no:

```
+ declare -a 'd=($a)'
+ declare -p d
declare -a d=([0]="1")
```

Bash expands `b`, which leads to `d=($a)`, but because of the quotes it's passed as a single string argument to `declare`. `declare` then eval's this argument to form the array.

This is dark magic...
