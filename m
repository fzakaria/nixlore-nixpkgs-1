From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qemu: fix static build
Date: Sat, 14 Sep 2024 17:18:18 +0000
Message-ID: <333923.rc1759769544@nixpkgs.nixlore.dev>
In-Reply-To: <333923.patch.065a1338241b@nixpkgs.nixlore.dev>
References: <333923@nixpkgs.nixlore.dev> <333923.patch.065a1338241b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333923#discussion_r1759769544
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -124,7 +124,7 @@ stdenv.mkDerivation (finalAttrs: {
>      libtasn1
>      tdb
>      libxcrypt
> -  ] ++ optionals stdenv.isLinux [ liburing systemd ]
> +  ] ++ optionals (stdenv.isLinux && !stdenv.hostPlatform.isStatic) [ liburing systemd ]

meta.availableOn
