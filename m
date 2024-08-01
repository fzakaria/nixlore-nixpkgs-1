From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Thu, 01 Aug 2024 07:24:20 +0000
Message-ID: <318614.rc1699569857@nixpkgs.nixlore.dev>
In-Reply-To: <318614.rc1699160850@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev> <318614.rc1699160850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1699569857
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -334,36 +334,49 @@ appendToVar() {
> [...]
> -        done
> -    fi
> +        fi
> +    done
> +}
>  
> +# Place separator $1 between each element of a list and return the string.
> +# For arrays each item is separated, for strings whitespace is replaced.

I think we should existing phrasing as much as we can, and then clarify the behaviour for the lists:

- https://nix.dev/manual/nix/2.23/language/builtins.html#builtins-concatStringsSep
- https://docs.python.org/3/library/stdtypes.html#str.join

E.g.

> `concatStringsSep separator array`
>
> Concatenate an array of strings with a separator between each element.
> _The second input may be a string in which case it is split on whitespaces:_
>
> ```console
> $ flags="a b c"
> $ concatStringsSep ";" flags
> a;b;c
> ```
>
> ```console
> $ flags=("lorem ipsum" "dolor" "sit amet")
> $ concatStringsSep ";" flags
> lorem ipsum;dolor;sit amet
> ```

The second sentence in the docstring is what's under question and the rest we just inherit, imo
