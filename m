From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asusd: Support for multiple aura device configs
Date: Sun, 22 Dec 2024 16:57:55 +0000
Message-ID: <348226.rc1894994885@nixpkgs.nixlore.dev>
In-Reply-To: <348226.rc1894932707@nixpkgs.nixlore.dev>
References: <348226@nixpkgs.nixlore.dev> <348226.rc1894932707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348226#discussion_r1894994885
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/asusd.nix b/nixos/modules/services/hardware/asusd.nix
> @@ -87,18 +101,20 @@ in
>          maybeConfig =
>            name: cfg:
>            lib.mkIf (cfg != null) {
> -            source = pkgs.writeText name cfg;
> +            source = if builtins.isPath cfg || lib.isStorePath cfg then cfg else pkgs.writeText name cfg;

Done
