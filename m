From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocq-core: 9.0+rc1 -> 9.0.0
Date: Thu, 13 Mar 2025 14:01:08 +0000
Message-ID: <389454.rc1993596094@nixpkgs.nixlore.dev>
In-Reply-To: <389454.rc1993441040@nixpkgs.nixlore.dev>
References: <389454@nixpkgs.nixlore.dev> <389454.rc1993441040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389454#discussion_r1993596094
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5668,7 +5668,8 @@ with pkgs;
>      ocamlPackages = ocaml-ng.ocamlPackages_4_14;
>    };
>  
> -  inherit (coqPackages) compcert;
> +  compcert = if lib.versionAtLeast coqPackages.coq.version "9.0" then null
> +    else coqPackages.compcert;

Indeed, done, CI green again both here and on https://github.com/coq-community/coq-nix-toolbox/pull/335
