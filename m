From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.breeze-icons: fix cross compilation
Date: Wed, 02 Jul 2025 22:25:35 +0000
Message-ID: <421756.rc2181081095@nixpkgs.nixlore.dev>
In-Reply-To: <421756.patch.8d548a27b365@nixpkgs.nixlore.dev>
References: <421756@nixpkgs.nixlore.dev> <421756.patch.8d548a27b365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421756#discussion_r2181081095
X-GitHub-Login: SFrijters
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

Maybe use `! lib.system.equals` instead?
