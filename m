From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.tlpdb.nix: change hasRunfiles to default true and omit hashes if not required
Date: Sat, 21 Dec 2024 10:42:58 +0000
Message-ID: <365219.rc1894600673@nixpkgs.nixlore.dev>
In-Reply-To: <365219.rc1887689339@nixpkgs.nixlore.dev>
References: <365219@nixpkgs.nixlore.dev> <365219.rc1887689339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365219#discussion_r1894600673
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/tl2nix.sed b/pkgs/tools/typesetting/tex/texlive/tl2nix.sed
> @@ -30,7 +30,11 @@ $a}
>    }
>  
>    # extract hashes of *.tar.xz
> -  s/^containerchecksum (.*)/  sha512.run = "\1";/p
> +  /^containerchecksum (.*)/{
> +    # save in holdspace, print later if hasRunfiles || hasTlpkg
> +    s/^containerchecksum (.*)/  sha512.run = "\1";/

`containerchecksum` is always set because of the file `tlpkg/tlobj`, which we ignore, so there are packages doing that (all collections and a handful of doc only packages).
