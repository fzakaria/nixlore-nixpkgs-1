From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Thu, 01 Aug 2024 05:53:05 +0000
Message-ID: <318614.rc1699465316@nixpkgs.nixlore.dev>
In-Reply-To: <318614.rc1699158851@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev> <318614.rc1699158851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1699465316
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

Hm... I see your point. But given that this function is used in a sub-shell for example like this:

```bash
flagsArray+=("--tags" "$(intersperse "," mesonInstallTags)")
```

... I would rather not throw an error, because this would silently be caught by the subshell anyway.
