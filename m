From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xscreensaver: Add service module and suid wrapper patch
Date: Wed, 15 Nov 2023 20:19:34 +0000
Message-ID: <267697.rc1394749311@nixpkgs.nixlore.dev>
In-Reply-To: <267697.patch.9b4e2fe5e088@nixpkgs.nixlore.dev>
References: <267697@nixpkgs.nixlore.dev> <267697.patch.9b4e2fe5e088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267697#discussion_r1394749311
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xs/xscreensaver/package.nix b/pkgs/by-name/xs/xscreensaver/package.nix
> @@ -67,10 +72,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ];
> +
>    preConfigure = ''
>      # Fix installation paths for GTK resources.
>      sed -e 's%@GTK_DATADIR@%@datadir@% ; s%@PO_DATADIR@%@datadir@%' \
>        -i driver/Makefile.in po/Makefile.in.in
> +  '' + lib.optionalString (builtins.isString withWrapperPrefix) ''
> +    sed -E 's%^(#define NIXOS_WRAPPER_PREFIX).*$%\1 "${withWrapperPrefix}"%' \

You should use  `substituteAll` function instead.
