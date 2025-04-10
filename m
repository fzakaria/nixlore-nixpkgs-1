From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xivlauncher: init module, add gamemode support
Date: Thu, 10 Apr 2025 19:58:22 +0000
Message-ID: <396815.rc2038222244@nixpkgs.nixlore.dev>
In-Reply-To: <396815.rc2031992564@nixpkgs.nixlore.dev>
References: <396815@nixpkgs.nixlore.dev> <396815.rc2031992564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396815#discussion_r2038222244
X-GitHub-Login: drakon64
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

For some reason adding

```nix
defaultText = lib.literalExpression "config.programs.gamemode.enable";
```

seems to fix this. No idea why, but thank you.
