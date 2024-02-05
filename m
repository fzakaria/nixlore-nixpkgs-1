From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/espanso: add wayland and package option
Date: Mon, 05 Feb 2024 14:44:37 +0000
Message-ID: <285138.rc1478366575@nixpkgs.nixlore.dev>
In-Reply-To: <285138.patch.2c9c781478b0@nixpkgs.nixlore.dev>
References: <285138@nixpkgs.nixlore.dev> <285138.patch.2c9c781478b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285138#discussion_r1478366575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
> @@ -6,19 +6,28 @@ in {
> [...]
>  
>    config = mkIf cfg.enable {
> +    services.espanso.package = mkIf cfg.wayland pkgs.espanso-wayland;
>      systemd.user.services.espanso = {
>        description = "Espanso daemon";
>        serviceConfig = {
> -        ExecStart = "${pkgs.espanso}/bin/espanso daemon";
> +        ExecStart = "${cfg.package}/bin/espanso daemon";

```suggestion
        ExecStart = "${lib.getExe cfg.package} daemon";
```
would be nice if that would work
