From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/espanso: add wayland and package option
Date: Tue, 06 Feb 2024 07:29:20 +0000
Message-ID: <285138.rc1479324995@nixpkgs.nixlore.dev>
In-Reply-To: <285138.patch.2c9c781478b0@nixpkgs.nixlore.dev>
References: <285138@nixpkgs.nixlore.dev> <285138.patch.2c9c781478b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285138#discussion_r1479324995
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
> @@ -6,19 +6,28 @@ in {
>    meta = { maintainers = with lib.maintainers; [ numkem ]; };
>  
>    options = {
> -    services.espanso = { enable = options.mkEnableOption (lib.mdDoc "Espanso"); };
> +    services.espanso = {
> +      enable = mkEnableOption (lib.mdDoc "Espanso");

`lib.mdDoc` is now just an alias and can be safely removed everywhere.
see https://github.com/NixOS/nixpkgs/commit/d36f950d405369abca5144b14a201bc25c4a080a and https://github.com/NixOS/nixpkgs/pull/237557
