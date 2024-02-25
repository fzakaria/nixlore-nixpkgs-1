From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.3.450 -> 1.4.550
Date: Sun, 25 Feb 2024 14:19:55 +0000
Message-ID: <263108.rc1501831338@nixpkgs.nixlore.dev>
In-Reply-To: <263108.rc1499890691@nixpkgs.nixlore.dev>
References: <263108@nixpkgs.nixlore.dev> <263108.rc1499890691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263108#discussion_r1501831338
X-GitHub-Login: minijackson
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

I think that if `--replace-fail` fails because it doesn't match anything, then that means this line doesn't do anything and can be removed.
