From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Wed, 31 Jul 2024 20:04:14 +0000
Message-ID: <318614.rc1699041604@nixpkgs.nixlore.dev>
In-Reply-To: <318614.rc1698045026@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev> <318614.rc1698045026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1699041604
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -334,36 +334,44 @@ appendToVar() {
> [...]
> +        fi
> +    done
> +}
>  
> +# Separates a list of things by $1 separator.
> +# For arrays each item is separated, for strings whitespace is replaced.
> +# To be used for partial support of structuredAttrs.
> +separateBy() {

> I'm not sure that either concatenation or the splitting are what IFS=, echo "${nameref[*]}" does, at least it's not what I see when I try it in repl?

You'll need to do `IFS=, ; echo "${nameref[*]}"`.

Example:

```
bash-5.2$ arr=(a b c)
bash-5.2$ IFS=, ; echo "${arr[*]}"
a,b,c
```

> I'm not sure I understand what's happening here.

I'll have to adjust the comments for sure and maybe also the name. I should probably just call it `intersperse` to match the nix function with the same name: https://nixos.org/manual/nixpkgs/stable/#function-library-lib.strings.intersperse
