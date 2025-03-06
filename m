From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libid3tag: fix build for FreeBSD
Date: Thu, 06 Mar 2025 17:18:14 +0000
Message-ID: <387510.rc1983764608@nixpkgs.nixlore.dev>
In-Reply-To: <387510.rc1983112920@nixpkgs.nixlore.dev>
References: <387510@nixpkgs.nixlore.dev> <387510.rc1983112920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387510#discussion_r1983764608
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libid3tag/package.nix b/pkgs/by-name/li/libid3tag/package.nix
> @@ -23,6 +23,12 @@ stdenv.mkDerivation rec {
>      ./CVE-2017-11550-and-CVE-2017-11551.patch
>    ];
>  
> +  # this can be removed when upstream autoreconfs itself
> +  # since it's broken for FreeBSD and autoreconfHook doesn't work

It doesn't, no.

Probably the easiest way to do this "right" is to just do an upgrade. Arch Linux has a newer version and lists https://codeberg.org/tenacityteam/libid3tag as upstream.
