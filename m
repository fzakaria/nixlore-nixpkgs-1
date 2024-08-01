From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Thu, 01 Aug 2024 05:48:14 +0000
Message-ID: <318614.rc1699461858@nixpkgs.nixlore.dev>
In-Reply-To: <318614.rc1699160850@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev> <318614.rc1699160850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1699461858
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

> "each item is separated" - I really fail to read this one; I think/hope this just means that the array is joined on the separator, original items kept intact

Yes, absolutely. We have a "separator", so "each item is separated" means... exactly what your example does. I could write "For arrays each item is joined", but is that really clearer? I'm not sure.
