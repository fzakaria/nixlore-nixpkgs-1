From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nssmdns: Fix configuration location
Date: Fri, 22 Mar 2024 10:51:16 +0000
Message-ID: <297755.rc1535395546@nixpkgs.nixlore.dev>
In-Reply-To: <297755.patch.46d7754bdbb2@nixpkgs.nixlore.dev>
References: <297755@nixpkgs.nixlore.dev> <297755.patch.46d7754bdbb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297755#discussion_r1535395546
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nss-mdns/default.nix b/pkgs/tools/networking/nss-mdns/default.nix
> @@ -22,6 +22,8 @@ stdenv.mkDerivation rec {
>      "--enable-avahi"
>      # Connect to the daemon at `/var/run/avahi-daemon/socket'.
>      "--localstatedir=/var"
> +    # Read configuration at `/etc/mdns.allow`, not `$out/etc/mdns.allow`.
> +    "--sysconfdir=/etc"
>    ];
>  
>    meta = {

Can you update the homepage to point to https://github.com/avahi/nss-mdns?
