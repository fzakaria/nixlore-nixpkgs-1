From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cohttp: 5.3.1 -> 6.2.0 and init cohttp-eio
Date: Sat, 20 Dec 2025 13:27:03 +0000
Message-ID: <411517.rc2637116016@nixpkgs.nixlore.dev>
In-Reply-To: <411517.patch.eec3d569de67@nixpkgs.nixlore.dev>
References: <411517@nixpkgs.nixlore.dev> <411517.patch.eec3d569de67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411517#discussion_r2637116016
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cohttp/http.nix b/pkgs/development/ocaml-modules/cohttp/http.nix
> @@ -0,0 +1,19 @@
> [...]
> +}:
> +
> +buildDunePackage {
> +  pname = "http";
> +  inherit (cohttp)
> +    version
> +    src
> +    ;

It might be worth setting `minimalOCamlVersion` to at least `"5.1"` otherwise build will fail if called with `cohttp.src` at version 5.3.1.
