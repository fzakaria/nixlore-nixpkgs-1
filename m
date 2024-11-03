From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allmark: fix build
Date: Sun, 03 Nov 2024 10:00:47 +0000
Message-ID: <352579.rc1826944979@nixpkgs.nixlore.dev>
In-Reply-To: <352579.rc1826942312@nixpkgs.nixlore.dev>
References: <352579@nixpkgs.nixlore.dev> <352579.rc1826942312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352579#discussion_r1826944979
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/allmark/package.nix b/pkgs/by-name/al/allmark/package.nix
> @@ -15,11 +15,13 @@ buildGoModule rec {
> [...]
> -  '';
> +  vendorHash = "sha256-dEmI+COrWhXdqtTkLIjyiUapHtjezCEuY9jLDqxkBBg=";
> +
> +  deleteVendor = true;
>  
> -  vendorHash = null;
> +  patches = [
> +    ./0001-Add-go.mod-go.sum.patch # Add go.mod, go.sum, remove vendor

It's not usually preferred to use something like `fetchpatch` instead of adding another patch file?
