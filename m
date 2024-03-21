From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sold: init at 0-unstable-2024-02-22
Date: Thu, 21 Mar 2024 16:26:17 +0000
Message-ID: <297741.rc1534245668@nixpkgs.nixlore.dev>
In-Reply-To: <297741.patch.3dc429a5f92e@nixpkgs.nixlore.dev>
References: <297741@nixpkgs.nixlore.dev> <297741.patch.3dc429a5f92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297741#discussion_r1534245668
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sold/package.nix b/pkgs/by-name/so/sold/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = pname;
> +    rev = "a52e8b37661562c866a579ab1164f94694f479a5";
> +    sha256 = "0iyrgz0ay2453rqrlvxsrla0998l8yq6q3xyqqw5icfvh05ld8i8";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  enableParallelBuilding = true;
> +

openssl seems to be required at build time and run time (at least on x86_64-linux)
so

```nix
  buildInputs = [ openssl ];
```
