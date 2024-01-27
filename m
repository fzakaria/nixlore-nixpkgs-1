From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ventoy: 1.0.96 -> 1.0.97
Date: Sat, 27 Jan 2024 17:50:56 +0000
Message-ID: <283508.rc1468541433@nixpkgs.nixlore.dev>
In-Reply-To: <283508.rc1468499645@nixpkgs.nixlore.dev>
References: <283508@nixpkgs.nixlore.dev> <283508.rc1468499645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283508#discussion_r1468541433
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/ventoy/package.nix b/pkgs/by-name/ve/ventoy/package.nix
> @@ -96,12 +92,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  ++ optional withXfs xfsprogs
> -  ++ optional withQt5 qtbase;
> +  ++ optionals withCryptsetup [ cryptsetup ]
> +  ++ optionals withExt4 [ e2fsprogs ]
> +  ++ optionals withGtk3 [ gtk3 ]
> +  ++ optionals withNtfs [ ntfs3g ]
> +  ++ optionals withXfs [ xfsprogs ]
> +  ++ optionals withQt5 [ qtbase ];

Nothing, by itself. It is personal preference and comfort.
I do not like some mental overloads: `optional` is limited to a single element, and I never remember if it needs the `[]` brackets.
