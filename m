From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doh-server: init
Date: Sun, 05 Jan 2025 10:35:27 +0000
Message-ID: <371075.rc1903242561@nixpkgs.nixlore.dev>
In-Reply-To: <371075.rc1903231489@nixpkgs.nixlore.dev>
References: <371075@nixpkgs.nixlore.dev> <371075.rc1903231489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371075#discussion_r1903242561
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/doh-server.nix b/nixos/modules/services/networking/doh-server.nix
> @@ -0,0 +1,168 @@
> [...]
> +with lib;
> +let
> +  cfg = config.services.doh-server;
> +  configFile =
> +    let
> +      quoteList = (l: concatStringsSep ", " (map (x: ''"${x}"'') l));
> +    in
> +    pkgs.writeText "doh-server.conf" ''

It's toml https://github.com/m13253/dns-over-https/blob/c5a06988d5f2756c14c0c655c8d1f6526790e47e/doh-server/config.go#L30
