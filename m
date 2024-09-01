From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{mautrix,matrix-nio}: add `withOlm` flags
Date: Sun, 01 Sep 2024 14:15:08 +0000
Message-ID: <336901.rc1740115441@nixpkgs.nixlore.dev>
In-Reply-To: <336901.rc1740103906@nixpkgs.nixlore.dev>
References: <336901@nixpkgs.nixlore.dev> <336901.rc1740103906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336901#discussion_r1740115441
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mautrix/default.nix b/pkgs/development/python-modules/mautrix/default.nix
> @@ -34,13 +37,15 @@ buildPythonPackage rec {
> [...]
>      aiohttp
>      attrs
>      yarl
> -  ];
> +  ] ++ lib.optionals withOlm optional-dependencies.encryption;
>  
> -  passthru.optional-dependencies = {
> +  optional-dependencies = {

Sandro [told me to change it](https://github.com/NixOS/nixpkgs/pull/336901#discussion_r1731098403). I guess this way is new?
