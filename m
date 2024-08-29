From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 1
Date: Thu, 29 Aug 2024 03:42:02 +0000
Message-ID: <335603.rc1735527173@nixpkgs.nixlore.dev>
In-Reply-To: <335603.patch.2d4f871b1a95@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev> <335603.patch.2d4f871b1a95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603#discussion_r1735527173
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/amqp/rabbitmq.nix b/nixos/modules/services/amqp/rabbitmq.nix
> @@ -52,30 +49,30 @@ in
> [...]
> -      unsafeCookie = mkOption {
> +      unsafeCookie = lib.mkOption {
>          default = "";
> -        type = types.str;
> +        type = lib.types.str;
>          description = ''
> -          Erlang cookie is a string of arbitrary length which must
> +          Erlang cookie is a string of arbitrary lib.length which must

revert
