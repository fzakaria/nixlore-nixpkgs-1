From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Thu, 01 Aug 2024 16:44:32 +0000
Message-ID: <318614.rc1700502869@nixpkgs.nixlore.dev>
In-Reply-To: <318614.rc1699158851@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev> <318614.rc1699158851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1700502869
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -334,36 +334,49 @@ appendToVar() {
> [...]
>              local -n nameref="$name"
> -            case "$name" in
> -                *Array)
> -                    # shellcheck disable=SC2206
> -                    flagsArray+=( ${nameref+"${nameref[@]}"} ) ;;
> +            case "${type#* }" in
> +                # Deals with associative arrays by only taking the values,
> +                # because that's the most sensible thing to do. Letting it

> > silently be caught by the subshell anyway.
> 
> Even with `set -e`? Exits for me in the interactive shell

Nope, not with command substitution, at least when you run another command directly:

```
$ echo "$(false)" ; echo $?

0
```

If you just assign it to a variable, it's ok:

```
$ x="$(false)" ; echo $?
1
```

So yeah, it will be possible to use it in a pattern that would throw on the error.
