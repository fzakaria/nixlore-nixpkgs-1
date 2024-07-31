From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Wed, 31 Jul 2024 07:37:05 +0000
Message-ID: <318614.rc1698045026@nixpkgs.nixlore.dev>
In-Reply-To: <318614.patch.64eaa6318185@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev> <318614.patch.64eaa6318185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1698045026
X-GitHub-Login: SomeoneSerge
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

I'm not sure I understand what's happening here.
I only see one usage example, with `mesonInstallTags`.
Looking at the nixpkgs manual, the hook expects the user to specify a list of strings, and promises to concatenate the strings, joined by commas.

- The way I read the comment it does the opposite, i.e. it splits, not concats
- I'm not sure that either concatenation or the splitting are what `IFS=, echo "${nameref[*]}"` does, at least it's not what I see when I try it in repl?
- If this were to do the splitting, I don't see why you'd ever want to destructure an array in a hook?
- Also not obvious (at least not to me) from the description that the result goes into stdout
