From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Mon, 17 Mar 2025 18:57:42 +0000
Message-ID: <388463.rc1999430944@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r1999430944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -623,6 +746,21 @@ in
> [...]
>  
>    config = mkIf cfg.enable {
> +    services.dovecot2 = {
> +      package = lib.mkDefault (
> +        if versionAtLeast config.system.stateVersion "25.05" then # TODO adjust this if we don't get in in time for 25.05
> +          pkgs.dovecot_2_4
> +        else
> +          warn ''

This should be a warning, not an inline warning.
