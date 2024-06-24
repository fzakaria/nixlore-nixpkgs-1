From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rtorrent: add systemd hardening configuration
Date: Mon, 24 Jun 2024 01:54:29 +0000
Message-ID: <321987.rc1650252044@nixpkgs.nixlore.dev>
In-Reply-To: <321987.patch.b8cd02c34f1f@nixpkgs.nixlore.dev>
References: <321987@nixpkgs.nixlore.dev> <321987.patch.b8cd02c34f1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321987#discussion_r1650252044
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rtorrent.nix b/nixos/tests/rtorrent.nix
> @@ -0,0 +1,26 @@
> [...]
> +    maintainers = with pkgs.lib.maintainers; [ thiagokokada ];
> +  };
> +
> +  nodes.machine = { pkgs, ... }: {
> +    services.rtorrent = {
> +      inherit port;
> +      enable = true;
> +      openFirewall = true;

redundant for connections on localhost
