From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: 0.9.1 -> 0.10.2, ongoing cross fixes
Date: Sun, 24 Mar 2024 13:16:02 +0000
Message-ID: <298515.rc1536813872@nixpkgs.nixlore.dev>
In-Reply-To: <298515.patch.56d5b181c9f2@nixpkgs.nixlore.dev>
References: <298515@nixpkgs.nixlore.dev> <298515.patch.56d5b181c9f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298515#discussion_r1536813872
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/oildev.nix b/pkgs/development/misc/resholve/oildev.nix
> @@ -58,59 +38,54 @@ rec {
>          hash on rev updates. Command will fail w/o and not print hash.
>        */
>        postFetch = ''
> -        rm -rf $out/{Python-2.7.13,metrics,py-yajl,rfc,gold,web,testdata,services,demo,devtools}
> +        rm -rf $out/{Python-2.7.13,metrics,py-yajl,rfc,gold,web,testdata,services,demo}

Small nit here, but could we extract the Python version from the package itself?

Alternatively, we could use `Python-*`.
