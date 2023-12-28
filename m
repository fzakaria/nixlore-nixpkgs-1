From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.grpc: use shared system grpc
Date: Thu, 28 Dec 2023 13:48:23 +0000
Message-ID: <277292.rc1437679189@nixpkgs.nixlore.dev>
In-Reply-To: <277292.rc1437652245@nixpkgs.nixlore.dev>
References: <277292@nixpkgs.nixlore.dev> <277292.rc1437652245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277292#discussion_r1437679189
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/grpc/default.nix b/pkgs/development/php-packages/grpc/default.nix
> @@ -1,19 +1,38 @@
> [...]
> +, pkg-config
> +, php
>  , lib
> +, grpc
>  }:
>  
> -buildPecl {
> +stdenv.mkDerivation rec {

Ahh yea, we can still use it :)
