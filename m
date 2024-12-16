From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matio: avoid ac_cv_av_copy check to fix cross building
Date: Mon, 16 Dec 2024 06:21:07 +0000
Message-ID: <357235.rc1886237926@nixpkgs.nixlore.dev>
In-Reply-To: <357235.patch.7322145b0341@nixpkgs.nixlore.dev>
References: <357235@nixpkgs.nixlore.dev> <357235.patch.7322145b0341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357235#discussion_r1886237926
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matio/package.nix b/pkgs/by-name/ma/matio/package.nix
> @@ -1,18 +1,52 @@
> [...]
> +  };
> +
> +  meta = {
>      description = "C library for reading and writing Matlab MAT files";
>      homepage = "http://matio.sourceforge.net/";
> -    license = licenses.bsd2;
> -    maintainers = [ ];
> +    license = with lib.licenses; [ bsd2 ];

```suggestion
    license = lib.licenses.bsd2;
```
