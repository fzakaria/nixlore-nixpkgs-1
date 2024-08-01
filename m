From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Thu, 01 Aug 2024 16:31:32 +0000
Message-ID: <318614.rc1700484715@nixpkgs.nixlore.dev>
In-Reply-To: <318614.rc1699160850@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev> <318614.rc1699160850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1700484715
X-GitHub-Login: wolfgangwalther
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

Thanks, that reads much better indeed. Not sure why I used `intersperse`, which is clearly something different, because it returns a list. Changed to `concatStringsSep`. Took the examples, too, just modified that second sentence a bit. I hope it's clear now.
