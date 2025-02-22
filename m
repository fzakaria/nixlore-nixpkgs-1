From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openvscode-server: 1.88.1 -> 1.99.3
Date: Sat, 22 Feb 2025 17:14:38 +0000
Message-ID: <383648.rc1966560277@nixpkgs.nixlore.dev>
In-Reply-To: <383648.rc1965531690@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev> <383648.rc1965531690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648#discussion_r1966560277
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15543,7 +15543,7 @@ with pkgs;
>    };
>  
>    openvscode-server = callPackage ../servers/openvscode-server {
> -    nodejs = nodejs_18;
> +    nodejs = nodejs_22;

> this version of openvscode-server has a documented range of acceptable nodejs versions of 20 <= v <= 22
>
> I guess we could remove the pin and let it fail. **EDIT** should we?

Usually upstream maintainers make their projects support nodejs versions which one of them is Nixpkgs' default `nodejs` attribute, that tries to follow the description layed out here:

https://nodejs.org/en/about/previous-releases

I'd give my trust in upstream maintainers to follow that in a resembling way to the way Nixpkgs tries to follow it.
