From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Wed, 29 Nov 2023 00:01:52 +0000
Message-ID: <270727.rc1408560309@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1408393409@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1408393409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1408560309
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -685,7 +685,7 @@ in {
>        shadow.gid = ids.gids.shadow;
>      };
>  
> -    system.activationScripts.users = {
> +    system.activationScripts.users = if !config.systemd.sysusers.enable then {

Should be lib.optionalString + a comment about why then.
