From: "imlonghao" <imlonghao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgmatic: added test
Date: Sat, 24 Feb 2024 04:27:46 +0000
Message-ID: <290913.rc1501341848@nixpkgs.nixlore.dev>
In-Reply-To: <290913.patch.9d94b98e46f8@nixpkgs.nixlore.dev>
References: <290913@nixpkgs.nixlore.dev> <290913.patch.9d94b98e46f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290913#discussion_r1501341848
X-GitHub-Login: imlonghao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
> @@ -100,5 +100,10 @@ in
>  
>      # Workaround: https://github.com/NixOS/nixpkgs/issues/81138
>      systemd.timers.borgmatic.wantedBy = [ "timers.target" ];
> +
> +    system.checks = singleton (pkgs.runCommandCC "config validation" { } ''
> +        ${pkgs.borgmatic}/bin/borgmatic -c ${cfgfile} config validate

`cfgfile` could be empty if using another type of format, see line L92-L97

Can `system.checks` inherit `systemd.services.borgmatic.serviceConfig.EnvironmentFile`? Because I save the `encryption_passphrase` in environment.
