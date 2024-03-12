From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: add more systemd service hardening; move state dir in 24.05
Date: Tue, 12 Mar 2024 07:06:39 +0000
Message-ID: <292485.rc1520950718@nixpkgs.nixlore.dev>
In-Reply-To: <292485.rc1519911084@nixpkgs.nixlore.dev>
References: <292485@nixpkgs.nixlore.dev> <292485.rc1519911084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292485#discussion_r1520950718
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -1,11 +1,27 @@
> [...]
>  
> -with lib;
> -
>  let
>    cfg = config.services.vaultwarden;
>    user = config.users.users.vaultwarden.name;
>    group = config.users.groups.vaultwarden.name;
> +  inherit (lib)

While I can't say I understand the perspective of not wanting to use inherits here, I'm just happy to see such wide `with lib;` scopes removed, thanks.
Will drop the relevant commit from this PR.
