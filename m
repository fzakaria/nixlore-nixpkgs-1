From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: Fix builds on non-NixOS systems (single-user install)
Date: Mon, 01 Jan 2024 17:38:38 +0000
Message-ID: <278099.rc1439063600@nixpkgs.nixlore.dev>
In-Reply-To: <278099.patch.a9323a371bf6@nixpkgs.nixlore.dev>
References: <278099@nixpkgs.nixlore.dev> <278099.patch.a9323a371bf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278099#discussion_r1439063600
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix
> @@ -63,6 +63,13 @@ stdenv.mkDerivation rec {
>      ]))
>    ];
>  
> +  preCheck = ''

Also two nits:
- Please always use the full commit id (`3ca33e5ef4f8c3e24013905cf741330c9ace3a6c`) so it does not get ambiguous as Nixpkgs grows.
- Please move `preCheck` after `postPatch` (Freedesktop and GNOME teams are trying to follow https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/attribute-ordering.md).
