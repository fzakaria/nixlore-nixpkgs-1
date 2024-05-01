From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plex: Harden plex service
Date: Wed, 01 May 2024 15:08:54 +0000
Message-ID: <293118.rc1586405117@nixpkgs.nixlore.dev>
In-Reply-To: <293118.rc1582425704@nixpkgs.nixlore.dev>
References: <293118@nixpkgs.nixlore.dev> <293118.rc1582425704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293118#discussion_r1586405117
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/plex.nix b/nixos/modules/services/misc/plex.nix
> @@ -133,6 +133,23 @@ in
>          KillSignal = "SIGQUIT";
>          PIDFile = "${cfg.dataDir}/Plex Media Server/plexmediaserver.pid";
>          Restart = "on-failure";
> +
> +        # Hardening
> +        NoNewPrivileges = true;
> +        PrivateTmp = true;
> +        PrivateDevices = true;

OK. I think I the best option is to add another option, one which allows people to enable those options with a flag. So `enableCuda`, `enableVAAPI`, `enableDarwin`, and `enableAMD`. It could also be a list, but separate enables have advantages. I can only test with VAAPI and CUDA, so I would need help with the others.
