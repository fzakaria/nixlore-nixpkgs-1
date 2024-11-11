From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allmark: fix build
Date: Mon, 11 Nov 2024 10:52:58 +0000
Message-ID: <352579.rc1836477767@nixpkgs.nixlore.dev>
In-Reply-To: <352579.patch.b97216bee63b@nixpkgs.nixlore.dev>
References: <352579@nixpkgs.nixlore.dev> <352579.patch.b97216bee63b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352579#discussion_r1836477767
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/allmark/package.nix b/pkgs/by-name/al/allmark/package.nix
> @@ -15,11 +16,26 @@ buildGoModule rec {
> [...]
> +  vendorHash = "sha256-32MDPl+8lfUqyhG0rjZhpGMJzgIvb2E0xOTQ6wDKJto=";
> +
> +  deleteVendor = true;
>  
> -  vendorHash = null;
> +  patches = [
> +    # add go module
> +    (fetchpatch {

Should vendor them here, see https://github.com/NixOS/nixpkgs/tree/master/pkgs#patches
