From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: add protontricks submodule
Date: Thu, 23 May 2024 10:50:10 +0000
Message-ID: <309585.rc1611459776@nixpkgs.nixlore.dev>
In-Reply-To: <309585.patch.fcaec6bdf72d@nixpkgs.nixlore.dev>
References: <309585@nixpkgs.nixlore.dev> <309585.patch.fcaec6bdf72d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309585#discussion_r1611459776
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -139,6 +146,11 @@ in {
>        Load the extest library into Steam, to translate X11 input events to
>        uinput events (e.g. for using Steam Input on Wayland)
>      '';
> +
> +    protontricks = {
> +      enable = lib.mkEnableOption "Protontricks";

Please consider users who may not know what protontricks is. The option to enable it should offer at least a little information on it.

We could also pull it from the package's meta like this: 

```suggestion
      enable = lib.mkEnableOption "protontricks, ${cfg.protontricks.package.meta.description}";
```
