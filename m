From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allmark: fix build
Date: Thu, 14 Nov 2024 07:30:35 +0000
Message-ID: <352579.rc1841694329@nixpkgs.nixlore.dev>
In-Reply-To: <352579.rc1836477767@nixpkgs.nixlore.dev>
References: <352579@nixpkgs.nixlore.dev> <352579.rc1836477767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352579#discussion_r1841694329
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

> @Aleksanaa What do you mean? Add pr's url to here?

I mean

> Patches **already merged upstream or published elsewhere** should be retrieved using fetchpatch.

> Otherwise, you can add a .patch file to the nixpkgs repository. In the interest of keeping our maintenance burden and the size of nixpkgs to a minimum, only do this for patches that are unique to nixpkgs **or that have been proposed upstream but are not merged yet**, cannot be easily fetched or have a high chance to disappear in the future due to unstable or unreliable URLs. The latter avoids link rot when the upstream abandons, squashes or rebases their change, in which case the commit may get garbage-collected.
