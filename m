From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{mautrix,matrix-nio}: add `withOlm` flags
Date: Sun, 01 Sep 2024 14:21:22 +0000
Message-ID: <336901.rc1740117627@nixpkgs.nixlore.dev>
In-Reply-To: <336901.rc1740103906@nixpkgs.nixlore.dev>
References: <336901@nixpkgs.nixlore.dev> <336901.rc1740103906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336901#discussion_r1740117627
X-GitHub-Login: Ma27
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

Apparently yes, had to look around a bit before I found this pattern elsewhere, sorry!
