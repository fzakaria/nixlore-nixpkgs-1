From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Tue, 03 Sep 2024 15:30:18 +0000
Message-ID: <336983.rc1742273313@nixpkgs.nixlore.dev>
In-Reply-To: <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1742273313
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -218,7 +218,7 @@ in {
>      };
>  
>      root = lib.mkOption {
> -      type = lib.types.enum [ "fstab" "gpt-auto" ];
> +      type = lib.types.enum [ "fstab" "gpt-auto" "custom" ];

I feel sort of bad about "custom" longer-term. When @ElvishJerricco introduced this setting in #282022, [he said](https://github.com/NixOS/nixpkgs/pull/282022#issuecomment-1922624037):

> The only thing that gives me pause is the handling of root=, and how it relates to #285254. I think we might instead want something like
>
> ```
> options.boot.initrd.rootFS = mkOption {
>  type = types.enum [ "fstab" "gpt-auto" ];
> };
> ```
>
> so that it can be extended with the other options that systemd supports in the future, rather than having this boot.initrd.gptAutoRoot.enable option.

This choice of "custom" as the option throws its hands up and says "you gotta figure it out man". That's OK and even needed as an escape valve. However.

I see a future where `dm-verity` is turned on for the vast majority of production NixOS server instances. If they all specify `custom` for this option, that doesn't sit right with me.

------

If this is an escape valve, I would rather have `types.nullOr` as the "none-of-the-above" option, rather than a hand-crafted "custom" enum option.
