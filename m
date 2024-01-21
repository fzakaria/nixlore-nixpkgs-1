From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nix-gc: Minor module fixups
Date: Sun, 21 Jan 2024 13:16:54 +0000
Message-ID: <282320.rc1460872353@nixpkgs.nixlore.dev>
In-Reply-To: <282320.rc1460675279@nixpkgs.nixlore.dev>
References: <282320@nixpkgs.nixlore.dev> <282320.rc1460675279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282320#discussion_r1460872353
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

Yeah right.
