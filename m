From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multipass: 1.12.2 -> 1.13.0
Date: Thu, 11 Jan 2024 21:06:29 +0000
Message-ID: <280234.rc1449394052@nixpkgs.nixlore.dev>
In-Reply-To: <280234.patch.577cf0f895fb@nixpkgs.nixlore.dev>
References: <280234@nixpkgs.nixlore.dev> <280234.patch.577cf0f895fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280234#discussion_r1449394052
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/multipass/default.nix b/pkgs/tools/virtualization/multipass/default.nix
> @@ -103,16 +101,19 @@ stdenv.mkDerivation
> [...]
>      slang
> -    wrapQtAppsHook
> +    qt6.wrapQtAppsHook
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_PREFIX_PATH=${qt6.qtbase};"
>    ];

This is likely redundant.
