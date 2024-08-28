From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 4
Date: Wed, 28 Aug 2024 21:17:36 +0000
Message-ID: <335631.rc1735301325@nixpkgs.nixlore.dev>
In-Reply-To: <335631.patch.4682ba9d881f@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev> <335631.patch.4682ba9d881f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631#discussion_r1735301325
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -88,36 +85,36 @@ let
> [...]
>    ];
>  
>    configFile =
>      let
>        mkValueString = v:
> -        if builtins.isList v then concatStringsSep "," v
> -        else generators.mkValueStringDefault { } v;
> +        if builtins.lib.isList v then lib.concatStringsSep "," v

remove `builtins.` here
