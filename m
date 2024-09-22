From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/darkhttpd: remove `with lib;`
Date: Sun, 22 Sep 2024 10:13:49 +0000
Message-ID: <343441.rc1770433857@nixpkgs.nixlore.dev>
In-Reply-To: <343441.rc1770289021@nixpkgs.nixlore.dev>
References: <343441@nixpkgs.nixlore.dev> <343441.rc1770289021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343441#discussion_r1770433857
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/darkhttpd.nix b/nixos/modules/services/web-servers/darkhttpd.nix
> @@ -1,11 +1,11 @@
> [...]
>  let
> +  inherit (lib) mkIf mkOption optional;
> +  inherit (lib.types) path bool listOf str port;
>    cfg = config.services.darkhttpd;
>  
> -  args = concatStringsSep " " ([
> +  args = lib.concatStringsSep " " ([
>      cfg.rootDir

I usually go by using inherits only when there is more then two occurences. This has only one, therefore the explicit `lib`. But if you want I can change it.
