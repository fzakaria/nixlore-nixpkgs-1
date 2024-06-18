From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] build-support/ocaml: deprecate minimumOCamlVersion
Date: Tue, 18 Jun 2024 04:38:30 +0000
Message-ID: <319907.rc1643764140@nixpkgs.nixlore.dev>
In-Reply-To: <319907.patch.eedec33d07f6@nixpkgs.nixlore.dev>
References: <319907@nixpkgs.nixlore.dev> <319907.patch.eedec33d07f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319907#discussion_r1643764140
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -7,8 +7,11 @@ let Dune =
>    { "1" = dune_1; "2" = dune_2; "3" = dune_3; }."${dune-version}"
>  ; in
>  
> -if (args ? minimumOCamlVersion && lib.versionOlder ocaml.version args.minimumOCamlVersion) ||
> -   (args ? minimalOCamlVersion && lib.versionOlder ocaml.version args.minimalOCamlVersion)
> +if (args ? minimumOCamlVersion)
> +then throw "${pname}-${version}: minimumOCamlVersion is deprecated and was replaced with minimalOCamlVersion"

What’s the purpose of this error message? When should this peace of code be removed from `nixpkgs`?
