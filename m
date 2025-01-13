From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Mon, 13 Jan 2025 07:27:05 +0000
Message-ID: <373201.rc1912763407@nixpkgs.nixlore.dev>
In-Reply-To: <373201.rc1912497863@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.rc1912497863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1912763407
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -359,6 +383,16 @@ in
> [...]
> +    system.extraSystemBuilderCmds = lib.mkIf (
> +      config.nixpkgs ? source
> +    ) "ln -s ${config.nixpkgs.source} $out/nixpkgs";
> +
> +    # Set nixpkgs in NIX_PATH if nix-channel is disabled
> +    nix.nixPath = lib.optional (
> +      config.nixpkgs ? source && !config.nix.channel.enable
> +    ) "nixpkgs=/run/current-system/nixpkgs";

> I don't think it is necessary to link nixpkgs to system derivation.

Wouldn't it be garbage collected otherwise?

> You can directly use config.nixpkgs.source in config.nix.nixPath option definition.

Uhm, that's true.
