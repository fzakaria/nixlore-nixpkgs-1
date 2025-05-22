From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.decoders: init at 1.0.0 with dependencies
Date: Thu, 22 May 2025 17:12:59 +0000
Message-ID: <409636.rc2103040714@nixpkgs.nixlore.dev>
In-Reply-To: <409636.patch.26a683a709a2@nixpkgs.nixlore.dev>
References: <409636@nixpkgs.nixlore.dev> <409636.patch.26a683a709a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409636#discussion_r2103040714
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cbor/default.nix b/pkgs/development/ocaml-modules/cbor/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ocplib-endian,
> +  yojson,
> +}:
> +
> +buildDunePackage rec {
> +  pname = "cbor";
> +  version = "0.5";
> +

You may want to set `minimalOCamlVersion` as this library won’t build with OCaml < 4.07.
