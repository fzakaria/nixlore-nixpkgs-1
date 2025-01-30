From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocq: init at 9.0+rc1
Date: Thu, 30 Jan 2025 11:52:38 +0000
Message-ID: <377439.rc1935482796@nixpkgs.nixlore.dev>
In-Reply-To: <377439.rc1934037308@nixpkgs.nixlore.dev>
References: <377439@nixpkgs.nixlore.dev> <377439.rc1934037308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377439#discussion_r1935482796
X-GitHub-Login: Zimmi48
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

> small performance penalty

I'm unsure that this is still true with OCaml 5.2.



> My understanding is that nixpkgs doesn't really support native_compute anyway so maybe we could switch to OCaml 5. No strong opinion here.

Indeed! Native compute users could still override the version of OCaml to use OCaml 4.14 instead.
