From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lua-ml: 0.9.2 -> 0.9.4
Date: Fri, 13 Jun 2025 12:02:21 +0000
Message-ID: <414245.rc2144948552@nixpkgs.nixlore.dev>
In-Reply-To: <414245.rc2140289418@nixpkgs.nixlore.dev>
References: <414245@nixpkgs.nixlore.dev> <414245.rc2140289418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414245#discussion_r2144948552
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lua-ml/default.nix b/pkgs/development/ocaml-modules/lua-ml/default.nix
> @@ -1,49 +1,32 @@
> [...]
> +    repo = "lua-ml";
> +    tag = version;
> +    hash = "sha256-kMBTHzmlrRWNpWwG321jYcM61rE1J3YQkygSrfnZ6Wc=";
> +  };
> +
> +  buildInputs = [
> +    menhir
> +    odoc

Thenks for pointing it out. I fixed three.

 1. `odoc` is removed from buildInputs. It [is only needed to generate document](https://github.com/lindig/lua-ml/blob/3e1024011ae6cf89fb86d049759360021ec2656b/lua-ml.opam#L18), but I overlooked it.
 2. `menhir` is removed from buildInputs. It is included in lua-ml, so not need in buildPhase.
 3. `minimalOCamlVersion` is removed because of OCaml < 4.08.
