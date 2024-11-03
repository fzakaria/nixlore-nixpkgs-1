From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] release-lib: build packages without `meta.platforms` on all platforms
Date: Sun, 03 Nov 2024 20:40:57 +0000
Message-ID: <351919.rc1827062330@nixpkgs.nixlore.dev>
In-Reply-To: <351919.rc1827052744@nixpkgs.nixlore.dev>
References: <351919@nixpkgs.nixlore.dev> <351919.rc1827052744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351919#discussion_r1827062330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -655,7 +648,7 @@ in {
>            buildInputs = [ net-snmp openssl ];
>            configureFlags = [ "--with-snmp" ];
>            # net-snmp doesn't build on darwin.
> -          enable = (!stdenv.hostPlatform.isDarwin);
> +          meta.broken = (!stdenv.hostPlatform.isDarwin);

I think pdo had the same mistake #353492
