From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.3.450 -> 1.4.550
Date: Thu, 22 Feb 2024 20:19:12 +0000
Message-ID: <263108.rc1499890691@nixpkgs.nixlore.dev>
In-Reply-To: <263108.patch.27b830f645e8@nixpkgs.nixlore.dev>
References: <263108@nixpkgs.nixlore.dev> <263108.patch.27b830f645e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263108#discussion_r1499890691
X-GitHub-Login: SuperSandro2000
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

We should switch to --replace-fail
