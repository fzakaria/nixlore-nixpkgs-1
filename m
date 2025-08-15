From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeBinaryWrapper: add support for windows
Date: Fri, 15 Aug 2025 10:29:43 +0000
Message-ID: <367556.rc2278763343@nixpkgs.nixlore.dev>
In-Reply-To: <367556.patch.729074f85791@nixpkgs.nixlore.dev>
References: <367556@nixpkgs.nixlore.dev> <367556.patch.729074f85791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367556#discussion_r2278763343
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/makeBinaryWrapper/package.nix b/pkgs/by-name/ma/makeBinaryWrapper/package.nix
> @@ -1,11 +1,24 @@
> [...]
> +            # Disable threading on mingw so we don't have to ship mcfgthreads
> +            model = "single";
> +            package = null;
> +          };
> +        };
> +      })
> +    else
> +      targetPackages.stdenv.cc,

This will require a cc-wrapper which @RossSmyth is in progress of so this might block the merge until the cc wrapper is out.
