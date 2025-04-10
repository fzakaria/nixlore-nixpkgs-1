From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xivlauncher: init module, add gamemode support
Date: Thu, 10 Apr 2025 17:00:51 +0000
Message-ID: <396815.rc2037881481@nixpkgs.nixlore.dev>
In-Reply-To: <396815.rc2031992564@nixpkgs.nixlore.dev>
References: <396815@nixpkgs.nixlore.dev> <396815.rc2031992564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396815#discussion_r2037881481
X-GitHub-Login: keysmashes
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

seems to me like you'd want to do something like is done here:

https://github.com/NixOS/nixpkgs/blob/0b02ccf1e1336d6db1f52ce10ae2032ed147810c/nixos/modules/config/fonts/fontdir.nix#L57-L60

e.g.

```suggestion
      default = config.programs.gamemode.enable;
      defaultText = lib.literalExpression "config.programs.gamemode.enable";
```

(have not checked if this evaluates)
