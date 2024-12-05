From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide/nixos: remove `with lib;` part 5
Date: Thu, 05 Dec 2024 14:01:09 +0000
Message-ID: <335647.rc1871439460@nixpkgs.nixlore.dev>
In-Reply-To: <335647.patch.db321b974ab7@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev> <335647.patch.db321b974ab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647#discussion_r1871439460
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -131,74 +128,74 @@ in {
> [...]
> +              type = with lib.types; listOf (listOf int);
>                default = [ [900 1] [300 10] [60 10000] ];
>                description = ''
> -                The schedule in which data is persisted to disk, represented as a list of lists where the first element represent the amount of seconds and the second the number of changes.
> +                The schedule in which data is persisted to disk, represented as a list of lib.lists where the first lib.element represent the amount of seconds and the second the number of changes.
>  
> -                If set to the empty list (`[]`) then RDB persistence will be disabled (useful if you are using AOF or don't want any persistence).
> +                If set to the empty list (`[]`) then RDB persistence will be disabled (useful if you are using AOF or don't want lib.any persistence).

revert
