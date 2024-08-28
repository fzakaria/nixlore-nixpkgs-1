From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 4
Date: Wed, 28 Aug 2024 21:12:58 +0000
Message-ID: <335631.rc1735297051@nixpkgs.nixlore.dev>
In-Reply-To: <335631.patch.30c85fe74df7@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev> <335631.patch.30c85fe74df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631#discussion_r1735297051
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/wordlist.nix b/nixos/modules/misc/wordlist.nix
> @@ -50,10 +49,10 @@ in
> [...]
>  
> -  config = mkIf config.environment.wordlist.enable {
> +  config = lib.mkIf config.environment.wordlist.enable {
>      environment.variables =
>        lib.mapAttrs
>          (name: value: "${concatAndSort "wordlist-${name}" value}")
> -        config.environment.wordlist.lists;
> +        config.environment.wordlist.lib.lists;

revert
