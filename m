From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11] lorem: 1.4 -> 1.5
Date: Thu, 27 Mar 2025 06:52:30 +0000
Message-ID: <393580.rc2015776159@nixpkgs.nixlore.dev>
In-Reply-To: <393580.patch.f724b3fc6e95@nixpkgs.nixlore.dev>
References: <393580@nixpkgs.nixlore.dev> <393580.patch.f724b3fc6e95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393580#discussion_r2015776159
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lorem/package.nix b/pkgs/by-name/lo/lorem/package.nix
> @@ -17,20 +17,20 @@
> [...]
>      owner = "World/design";
>      repo = "lorem";
>      rev = finalAttrs.version;
> -    hash = "sha256-6+kDKKK1bkIOZlqzKWpzpjAS5o7bkbVFITMZVmJijuU=";
> +    hash = "sha256-q6gpxxNebf2G/lT5wWXT/lVp3zR8QLWB8/sdK+wLTJ8=";
>    };
>  
>    cargoDeps = rustPlatform.fetchCargoTarball {

I don't think this hash is right for this fetcher. Let's switch to the stable `fetchCargoVendor` fetcher like on `master`

```suggestion
  cargoDeps = rustPlatform.fetchCargoVendor {
```
