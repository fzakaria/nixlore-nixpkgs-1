From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomacs: fix build with CUDA support
Date: Fri, 24 May 2024 14:34:36 +0000
Message-ID: <314186.rc1613581393@nixpkgs.nixlore.dev>
In-Reply-To: <314186.patch.bfa1038277d0@nixpkgs.nixlore.dev>
References: <314186@nixpkgs.nixlore.dev> <314186.patch.bfa1038277d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314186#discussion_r1613581393
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nomacs/package.nix b/pkgs/by-name/no/nomacs/package.nix
> @@ -32,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
>      cmake
>      libsForQt5.wrapQtAppsHook
>      pkg-config
> -  ];
> +  ] ++ lib.optional cudaSupport [ cudaPackages.cuda_nvcc ];

s/`optional`/`optionals`/

(`Bool -> a -> List a` vs `Bool -> List a -> List a`)
