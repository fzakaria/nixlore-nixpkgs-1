From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] transmission_4-{qt,gtk}: fix darwin build, install darwin application bundle
Date: Sun, 31 Dec 2023 07:11:50 +0000
Message-ID: <271650.rc1438837143@nixpkgs.nixlore.dev>
In-Reply-To: <271650.patch.c2bddce3634f@nixpkgs.nixlore.dev>
References: <271650@nixpkgs.nixlore.dev> <271650.patch.c2bddce3634f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271650#discussion_r1438837143
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
> @@ -94,6 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ]
>    ++ lib.optionals enableGTK3 [ wrapGAppsHook ]
>    ++ lib.optionals enableQt [ qt5.wrapQtAppsHook ]
> +  ++ lib.optionals stdenv.isDarwin [ libicns writeDarwinBundle ]

@emilytrau could it be the `libicns` addition here should be part of the previous `fix darwin build` commit?
