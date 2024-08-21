From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] xen: code quality updates and generic patch deduplication
Date: Wed, 21 Aug 2024 00:51:22 +0000
Message-ID: <333948.rc1724143683@nixpkgs.nixlore.dev>
In-Reply-To: <333948.patch.70ff32c47bea@nixpkgs.nixlore.dev>
References: <333948@nixpkgs.nixlore.dev> <333948.patch.70ff32c47bea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333948#discussion_r1724143683
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
> @@ -701,11 +705,14 @@ stdenv.mkDerivation (finalAttrs: {
>        # Development headers in $dev/include.
>        mit
>      ];
> -    maintainers = with lib.maintainers; [ sigmasquadron ];
> +    # This automatically removes maintainers from EOL versions of Xen, so we aren't bothered about versions we don't explictly support.

Do you plan to remove versions that are out of security support after a period of time? It would be a shame to keep insecure and unmaintained versions around for too long if we want to keep the Xen package set clean.
