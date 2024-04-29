From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plex: Harden plex service
Date: Mon, 29 Apr 2024 04:38:13 +0000
Message-ID: <293118.rc1582531417@nixpkgs.nixlore.dev>
In-Reply-To: <293118.rc1582425704@nixpkgs.nixlore.dev>
References: <293118@nixpkgs.nixlore.dev> <293118.rc1582425704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293118#discussion_r1582531417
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

So is there a change which can be done to address most use cases? It's trivial doe people override to the options manually, so potentially a note on the service could be sufficient.
