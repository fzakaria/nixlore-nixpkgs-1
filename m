From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tpm2-pkcs11: 1.9.0 -> 1.9.1 + adopt
Date: Sun, 16 Feb 2025 10:37:39 +0000
Message-ID: <378737.rc1957294355@nixpkgs.nixlore.dev>
In-Reply-To: <378737.rc1957273648@nixpkgs.nixlore.dev>
References: <378737@nixpkgs.nixlore.dev> <378737.rc1957273648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378737#discussion_r1957294355
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpm2-pkcs11/package.nix b/pkgs/by-name/tp/tpm2-pkcs11/package.nix
> @@ -1,68 +1,78 @@
> [...]
> -  ];
> -
>    # The preConfigure phase doesn't seem to be working here
>    # ./bootstrap MUST be executed as the first step, before all
>    # of the autoreconfHook stuff
>    postPatch = ''
> -    echo ${version} > VERSION
> +    echo "$version" > VERSION

It works if I set `__structuredAttrs = true;` in the derivation.
