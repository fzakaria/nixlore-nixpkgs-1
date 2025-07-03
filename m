From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.breeze-icons: fix cross compilation
Date: Thu, 03 Jul 2025 08:05:24 +0000
Message-ID: <421756.rc2182138628@nixpkgs.nixlore.dev>
In-Reply-To: <421756.rc2181081095@nixpkgs.nixlore.dev>
References: <421756@nixpkgs.nixlore.dev> <421756.rc2181081095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421756#discussion_r2182138628
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/breeze-icons/default.nix b/pkgs/kde/frameworks/breeze-icons/default.nix
> @@ -3,14 +3,21 @@
> [...]
> -  ];
> +  extraNativeBuildInputs =
> +    [
> +      (python3.withPackages (ps: [ ps.lxml ]))
> +      libxml2
> +    ]
> +    ++ lib.optional (
> +      stdenv.system != buildPackages.stdenv.system

`stdenv.system` is just a string, but `lib.system.equals stdenv.hostPlatform stdenv.targetPlatform` looks sensible. Will try to change
