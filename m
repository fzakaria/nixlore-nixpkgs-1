From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gftp: modernize
Date: Tue, 08 Apr 2025 01:24:58 +0000
Message-ID: <396891.rc2032234635@nixpkgs.nixlore.dev>
In-Reply-To: <396891.rc2032230417@nixpkgs.nixlore.dev>
References: <396891@nixpkgs.nixlore.dev> <396891.rc2032230417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396891#discussion_r2032234635
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gf/gftp/package.nix b/pkgs/by-name/gf/gftp/package.nix
> @@ -35,24 +35,24 @@ stdenv.mkDerivation rec {
> [...]
>      ncurses
>      openssl
>      readline
>    ];
>  
>    preConfigure = ''
>      ./autogen.sh
> +    sed -i 's/size_t remote_addr_len/socklen_t remote_addr_len/' lib/gftp.h

Do you think I should put that substitueInPlace into postPatch or is staying in preConfigure fine?
