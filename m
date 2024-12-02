From: "flacks" <flacks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] citrix-workspace: 24.5.0.76 -> 24.8.0.98
Date: Mon, 02 Dec 2024 16:42:31 +0000
Message-ID: <360106.rc1866201026@nixpkgs.nixlore.dev>
In-Reply-To: <360106.rc1866165302@nixpkgs.nixlore.dev>
References: <360106@nixpkgs.nixlore.dev> <360106.rc1866165302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360106#discussion_r1866201026
X-GitHub-Login: flacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
> @@ -29,7 +29,7 @@ let
>      paths = [ opencv4 ];
>      postBuild = ''
>        for so in ${opencv4}/lib/*.so; do
> -        ln -s "$so" $out/lib/$(basename "$so").407
> +        ln -s "$so" $out/lib/$(basename "$so").410

I would like to get this in so I don't have to maintain out-of-tree patches in my local tree for building my local config. I went ahead and did a `|| true` for both 407 and 410 for now, which builds fine locally. You're right that this package should be rewritten with just the latest version in mind... it _is_ a terrible idea and a huge burden to do a take-your-pick for package versions. It doesn't even seem like Citrix has links to the older versions available for download (https://www.citrix.com/downloads/workspace-app/linux/) ... I will take up rewriting it some weekend in the near future :)
