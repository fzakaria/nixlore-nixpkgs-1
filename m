From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] xen: code quality updates and generic patch deduplication
Date: Wed, 21 Aug 2024 17:36:49 +0000
Message-ID: <333948.rc1725472557@nixpkgs.nixlore.dev>
In-Reply-To: <333948.rc1724143683@nixpkgs.nixlore.dev>
References: <333948@nixpkgs.nixlore.dev> <333948.rc1724143683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333948#discussion_r1725472557
X-GitHub-Login: SigmaSquadron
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

Ah, then we don't need any special setup.
