From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nominatim: fix issues with package
Date: Fri, 03 Nov 2023 00:38:04 +0000
Message-ID: <264411.rc1380929456@nixpkgs.nixlore.dev>
In-Reply-To: <264411.patch.758e0ef541aa@nixpkgs.nixlore.dev>
References: <264411@nixpkgs.nixlore.dev> <264411.patch.758e0ef541aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264411#discussion_r1380929456
X-GitHub-Login: SuperSandro2000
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

but the default postgres version is 15 already. Why do we need to overwrite it?
