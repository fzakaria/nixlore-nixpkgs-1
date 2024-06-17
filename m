From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/flood: init
Date: Mon, 17 Jun 2024 18:53:26 +0000
Message-ID: <317530.rc1643304532@nixpkgs.nixlore.dev>
In-Reply-To: <317530.rc1643292037@nixpkgs.nixlore.dev>
References: <317530@nixpkgs.nixlore.dev> <317530.rc1643292037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317530#discussion_r1643304532
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/flood.nix b/nixos/modules/services/torrent/flood.nix
> @@ -0,0 +1,115 @@
> [...]
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      unitConfig = {
> +        Documentation = "https://github.com/jesec/flood/wiki";
> +      };
> +      serviceConfig = {
> +        User = cfg.user;
> +        Group = cfg.group;

And actually the project description is

>  A modern web UI for various torrent clients with a Node.js backend and React frontend. 

But I don't think it is relevant for the systemd unit to know that it was written in Node.js and React. :shrug:
