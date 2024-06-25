From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rtorrent: 0.9.8+date=2022-06-20 -> 0.9.8-unstable-2023-03-16; libtorrent: 0.13.8+date=2021-08-07 -> unstable-2023-03-16
Date: Tue, 25 Jun 2024 14:53:41 +0000
Message-ID: <322429.rc1652988028@nixpkgs.nixlore.dev>
In-Reply-To: <322429.patch.a8a382d77c89@nixpkgs.nixlore.dev>
References: <322429@nixpkgs.nixlore.dev> <322429.patch.a8a382d77c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322429#discussion_r1652988028
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtorrent/package.nix b/pkgs/by-name/li/libtorrent/package.nix
> @@ -36,13 +37,15 @@ stdenv.mkDerivation rec {
>      zlib
>    ];
>  
> +  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
> +
>    enableParallelBuilding = true;
>  
>    meta = with lib; {

Please remove the nested with.

#208242
