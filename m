From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: add contents setting to googleComputeImage
Date: Mon, 07 Apr 2025 18:17:08 +0000
Message-ID: <393749.rc2031766387@nixpkgs.nixlore.dev>
In-Reply-To: <393749.rc2031682842@nixpkgs.nixlore.dev>
References: <393749@nixpkgs.nixlore.dev> <393749.rc2031682842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393749#discussion_r2031766387
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
> @@ -56,6 +56,21 @@ in
>          GZIP compression level of the resulting disk image (1-9).
>        '';
>      };
> +
> +    virtualisation.googleComputeImage.contents = mkOption {
> +      default = [ ];

FWIW `contents` is simply defined as a `listOf attrs` in `azure-image.nix`. I'm not sure if strictly defining the schema is better than leaving it unstructured enough to account for any future changes in `make-disk-image.nix`.
