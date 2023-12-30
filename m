From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.graphene: fix build
Date: Sat, 30 Dec 2023 13:24:32 +0000
Message-ID: <275856.rc1438598433@nixpkgs.nixlore.dev>
In-Reply-To: <275856.rc1438460703@nixpkgs.nixlore.dev>
References: <275856@nixpkgs.nixlore.dev> <275856.rc1438460703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275856#discussion_r1438598433
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/graphene/default.nix b/pkgs/development/libraries/graphene/default.nix
> @@ -11,18 +11,22 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "graphene";
>    version = "1.10.8";
>  
> -  outputs = [ "out" "dev" "devdoc" ]
> +  outputs = [ "out" "dev" ]
> +    ++ lib.optionals withDocumentation [ "devdoc" ]
>      ++ lib.optionals (stdenv.hostPlatform == stdenv.buildPlatform) [ "installedTests" ];

I ran them with introspection disabled and they seem fine?
