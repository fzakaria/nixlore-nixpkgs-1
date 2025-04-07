From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xivlauncher: init module, add gamemode support
Date: Mon, 07 Apr 2025 22:01:56 +0000
Message-ID: <396815.rc2032070931@nixpkgs.nixlore.dev>
In-Reply-To: <396815.rc2031992564@nixpkgs.nixlore.dev>
References: <396815@nixpkgs.nixlore.dev> <396815.rc2031992564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396815#discussion_r2032070931
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xivlauncher.nix b/nixos/modules/programs/xivlauncher.nix
> @@ -0,0 +1,28 @@
> [...]
> +in
> +{
> +  options.programs.xivlauncher = {
> +    enable = lib.mkEnableOption "Custom launcher for FFXIV";
> +
> +    enableGameMode = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;

Not sure exactly how one would write this, but I think the ideal behavior is
> if !programs.gamemode.enable and programs.xivlauncher.enableGameMode, throw a nix error

since i'm not sure if gamemode does much without the daemon
