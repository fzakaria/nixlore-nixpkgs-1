From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cohttp: 5.3.1 -> 6.2.0 and init cohttp-eio
Date: Sat, 20 Dec 2025 06:45:37 +0000
Message-ID: <411517.rc2636865204@nixpkgs.nixlore.dev>
In-Reply-To: <411517.patch.c57c4da9a17d@nixpkgs.nixlore.dev>
References: <411517@nixpkgs.nixlore.dev> <411517.patch.c57c4da9a17d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411517#discussion_r2636865204
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cohttp/default.nix b/pkgs/development/ocaml-modules/cohttp/default.nix
> @@ -5,45 +5,62 @@
> [...]
>    crowbar,
>  }:
>  
> -buildDunePackage rec {
> +buildDunePackage (finalAttrs: {
>    pname = "cohttp";
> -  version = "5.3.1";
> +  version = "6.2.0";

```suggestion
  version = if lib.versionAtLeast ocaml.version "4.13" then "6.2.0" else "5.3.1";
```
Version 6.2 won’t build with OCaml < 4.13.
