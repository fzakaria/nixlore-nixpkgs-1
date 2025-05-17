From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readexpro: init at 1.2
Date: Sat, 17 May 2025 14:43:25 +0000
Message-ID: <407653.rc2094140382@nixpkgs.nixlore.dev>
In-Reply-To: <407653.r2848301102@nixpkgs.nixlore.dev>
References: <407653@nixpkgs.nixlore.dev> <407653.r2848301102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407653#discussion_r2094140382
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/readexpro/default.nix b/pkgs/data/fonts/readexpro/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://github.com/ThomasJockin/readexpro.git";
> +    rev = "563dfbb36ae45e52ec50829b016ce724ac2fca70";
> +    sparseCheckout = [
> +      "/fonts"
> +    ];
> +    sha256 = "sha256-WIBbw3mvSPhbwwTX+3ntCbQn4cs7ChpuTrEujR6LVTQ=";

Use `hash` for forwards compatibility (e.g. updating to a different hashing algorithm)
```suggestion
    hash = "sha256-WIBbw3mvSPhbwwTX+3ntCbQn4cs7ChpuTrEujR6LVTQ=";
```
