From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/flood: init
Date: Mon, 17 Jun 2024 23:12:01 +0000
Message-ID: <317530.rc1643524746@nixpkgs.nixlore.dev>
In-Reply-To: <317530.rc1643508080@nixpkgs.nixlore.dev>
References: <317530@nixpkgs.nixlore.dev> <317530.rc1643508080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317530#discussion_r1643524746
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/flood.nix b/nixos/modules/services/torrent/flood.nix
> @@ -0,0 +1,86 @@
> [...]
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      unitConfig = {
> +        Documentation = "https://github.com/jesec/flood/wiki";
> +      };
> +      serviceConfig = {
> +        Type = "simple";
> +        KillMode = "process";

Recommendation from upstream: https://github.com/jesec/flood/wiki/Install-Flood-as-a-service-(systemd).

But maybe this is just something random and it doesn't actually need it. I will remove it.
