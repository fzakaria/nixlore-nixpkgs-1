From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] build-support/ocaml: deprecate minimumOCamlVersion
Date: Tue, 18 Jun 2024 04:52:55 +0000
Message-ID: <319907.rc1643779866@nixpkgs.nixlore.dev>
In-Reply-To: <319907.rc1643764140@nixpkgs.nixlore.dev>
References: <319907@nixpkgs.nixlore.dev> <319907.rc1643764140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319907#discussion_r1643779866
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

Not sure. It feels like you are reintroducing technical dept when you wanted to remove it instead.

Also, if you just dropped this line, you could let `ocaml-syntax-shims` as is and avoid the unnecessary mass-rebuild.
