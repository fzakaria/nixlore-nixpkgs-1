From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.3.450 -> 1.4.550
Date: Sat, 24 Feb 2024 11:31:10 +0000
Message-ID: <263108.rc1501410966@nixpkgs.nixlore.dev>
In-Reply-To: <263108.rc1499890691@nixpkgs.nixlore.dev>
References: <263108@nixpkgs.nixlore.dev> <263108.rc1499890691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263108#discussion_r1501410966
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -18,35 +19,33 @@
> [...]
> -  ];
> -
>    postPatch = ''
>      # Compat for Deno >=1.26
>      substituteInPlace bin/quarto.js \
>        --replace 'Deno.setRaw(stdin.rid, ' 'Deno.stdin.setRaw(' \
> -      --replace 'Deno.setRaw(Deno.stdin.rid, ' 'Deno.stdin.setRaw('
> +      --replace 'Deno.setRaw(Deno.stdin.rid, ' 'Deno.stdin.setRaw(' \

I'm getting 

```
substituteStream(): ERROR: Invalid command line argument: --replace-fail

```
