From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] xen: code quality updates and generic patch deduplication
Date: Wed, 21 Aug 2024 10:03:48 +0000
Message-ID: <333948.rc1724790294@nixpkgs.nixlore.dev>
In-Reply-To: <333948.rc1724140656@nixpkgs.nixlore.dev>
References: <333948@nixpkgs.nixlore.dev> <333948.rc1724140656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333948#discussion_r1724790294
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
> @@ -664,7 +664,7 @@ stdenv.mkDerivation (finalAttrs: {
>        # Development headers in $dev/include.
>        mit
>      ];
> -    maintainers = [ lib.maintainers.sigmasquadron ];
> +    maintainers = with lib.maintainers; [ sigmasquadron ];

`with lib.maintainers;` seems preferable in any situation IMO. If there are no maintainers, it's easier for new maintainers to add their name. If there is a single maintainer, it's easier for more maintainers to add their names. If there are multiple maintainers, you avoid writing `lib.maintainers` multiple times.
