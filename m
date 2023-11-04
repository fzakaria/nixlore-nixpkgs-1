From: "traxys" <traxys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nominatim: fix issues with package
Date: Sat, 04 Nov 2023 10:06:03 +0000
Message-ID: <264411.rc1382366990@nixpkgs.nixlore.dev>
In-Reply-To: <264411.rc1380929456@nixpkgs.nixlore.dev>
References: <264411@nixpkgs.nixlore.dev> <264411.rc1380929456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264411#discussion_r1382366990
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1953,7 +1953,9 @@ with pkgs;
>  
>    node-glob = callPackage ../tools/misc/node-glob { };
>  
> -  nominatim = callPackage ../servers/nominatim { };
> +  nominatim = callPackage ../servers/nominatim {
> +    postgresql = postgresql_12;

I agree that if we change the postgresql version we should do it in another PR. There has been upstream updates since, and I think we should do that change in a version update instead
