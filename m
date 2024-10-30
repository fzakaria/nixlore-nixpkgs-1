From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmware-guest: allow the user to override the open-vm-tools package
Date: Wed, 30 Oct 2024 14:12:14 +0000
Message-ID: <347939.rc1822728667@nixpkgs.nixlore.dev>
In-Reply-To: <347939.patch.c756281b2e98@nixpkgs.nixlore.dev>
References: <347939@nixpkgs.nixlore.dev> <347939.patch.c756281b2e98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347939#discussion_r1822728667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
> @@ -1,70 +1,78 @@
> [...]
> -    enable = lib.mkEnableOption "VMWare Guest Support";
> -    headless = lib.mkOption {
> -      type = lib.types.bool;
> +    enable = mkEnableOption "VMWare Guest Support";
> +    headless = mkOption {
> +      type = types.bool;
>        default = !config.services.xserver.enable;
>        defaultText = "!config.services.xserver.enable";

```suggestion
      defaultText = literalExpression "!config.services.xserver.enable";
```
