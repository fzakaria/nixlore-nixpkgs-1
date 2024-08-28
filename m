From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/binfmt: Add option to use static emulators when available
Date: Wed, 28 Aug 2024 12:07:06 +0000
Message-ID: <334859.rc1734558390@nixpkgs.nixlore.dev>
In-Reply-To: <334859.patch.1f821568ec87@nixpkgs.nixlore.dev>
References: <334859@nixpkgs.nixlore.dev> <334859.patch.1f821568ec87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334859#discussion_r1734558390
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -86,10 +86,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  buildInputs = [ zlib glib pixman
> -    vde2 lzo snappy libtasn1
> -    gnutls nettle curl libslirp
> -  ]
> +  buildInputs = [ glib zlib ]
> +    ++ lib.optionals (!minimal) [ dtc pixman vde2 lzo snappy libtasn1 gnutls nettle libslirp ]
> +    ++ lib.optionals (!userOnly) [ curl ]

I am not really sure how to verify this but disabling features we don't need is probably a good idea.
