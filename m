From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allmark: fix build
Date: Sat, 02 Nov 2024 22:35:36 +0000
Message-ID: <352579.rc1826865254@nixpkgs.nixlore.dev>
In-Reply-To: <352579.patch.b97216bee63b@nixpkgs.nixlore.dev>
References: <352579@nixpkgs.nixlore.dev> <352579.patch.b97216bee63b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352579#discussion_r1826865254
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/allmark/package.nix b/pkgs/by-name/al/allmark/package.nix
> @@ -15,11 +15,15 @@ buildGoModule rec {
>      hash = "sha256-JfNn/e+cSq1pkeXs7A2dMsyhwOnh7x2bwm6dv6NOjLU=";
>    };
>  
> +  vendorHash = "sha256-dEmI+COrWhXdqtTkLIjyiUapHtjezCEuY9jLDqxkBBg=";
> +
>    postPatch = ''
> -    go mod init github.com/andreaskoch/allmark
> +    rm -rf vendor

```suggestion
```
use `deleteVendor` from `buildGoModule`
```nix
  deleteVendor = true;
```
