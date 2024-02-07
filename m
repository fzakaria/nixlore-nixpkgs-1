From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/espanso: add wayland and package option
Date: Wed, 07 Feb 2024 01:11:04 +0000
Message-ID: <285138.rc1480762207@nixpkgs.nixlore.dev>
In-Reply-To: <285138.rc1478366575@nixpkgs.nixlore.dev>
References: <285138@nixpkgs.nixlore.dev> <285138.rc1478366575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285138#discussion_r1480762207
X-GitHub-Login: michaelBelsanti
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

I've added meta.mainProgram to the espanso package to make this work.
