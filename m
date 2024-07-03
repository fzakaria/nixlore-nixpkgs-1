From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/espanso: fix wayland option
Date: Wed, 03 Jul 2024 15:05:19 +0000
Message-ID: <317457.rc1664353463@nixpkgs.nixlore.dev>
In-Reply-To: <317457.patch.f13e08ac0e69@nixpkgs.nixlore.dev>
References: <317457@nixpkgs.nixlore.dev> <317457.patch.f13e08ac0e69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317457#discussion_r1664353463
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
> @@ -8,6 +8,7 @@ in {
>    options = {
>      services.espanso = {
>        enable = mkEnableOption "Espanso";
> +      wayland = mkEnableOption "Use the Wayland compatible espanso package";

```suggestion
      wayland = mkEnableOption "use the Wayland compatible espanso package";
```

```nix
  mkEnableOption =
    # Name for the created option
    name: mkOption {
    default = false;
    example = true;
    description = "Whether to enable ${name}.";
    type = lib.types.bool;
  };
```
