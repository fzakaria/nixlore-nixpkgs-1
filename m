From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocq: init at 9.0+rc1
Date: Wed, 29 Jan 2025 17:53:39 +0000
Message-ID: <377439.rc1934341031@nixpkgs.nixlore.dev>
In-Reply-To: <377439.rc1934037308@nixpkgs.nixlore.dev>
References: <377439@nixpkgs.nixlore.dev> <377439.rc1934037308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377439#discussion_r1934341031
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/rocq/default.nix b/pkgs/applications/science/logic/rocq/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +#   However, rocq can build without csdp by setting it to null.
> +#   In this case some Micromega tactics will search the user's path for the csdp program and will fail if it is not found.
> +# - The exact version can be specified through the `version` argument to
> +#   the derivation; it defaults to the latest stable version.
> +
> +{ lib, stdenv, fetchzip, fetchurl, writeText, pkg-config, gnumake42
> +, customOCamlPackages ? null
> +, ocamlPackages_4_14

OCaml 5 has the following disadvantages:
* not native_compute
* small performance penalty

My understanding is that nixpkgs doesn't really support native_compute anyway so maybe we could switch to OCaml 5. No strong opinion here.
