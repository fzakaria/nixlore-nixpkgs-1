From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nix-gc: Minor module fixups
Date: Sat, 20 Jan 2024 22:04:02 +0000
Message-ID: <282320.rc1460675279@nixpkgs.nixlore.dev>
In-Reply-To: <282320.patch.e04524a93176@nixpkgs.nixlore.dev>
References: <282320@nixpkgs.nixlore.dev> <282320.patch.e04524a93176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282320#discussion_r1460675279
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
> @@ -61,10 +59,10 @@ in
> [...]
>        };
>  
> -      options = mkOption {
> +      options = lib.mkOption {
>          default = "";
>          example = "--max-freed $((64 * 1024**3))";
> -        type = types.str;
> +        type = lib.types.singleLineStr;

Doesn't it also make sense to supply multiple options via a multiline string? Even if it doesn't, I have a feeling that this might break some peoples config.
