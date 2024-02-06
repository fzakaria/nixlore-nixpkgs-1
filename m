From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/armagetronad: Add module with NixOS tests
Date: Tue, 06 Feb 2024 16:22:12 +0000
Message-ID: <263765.rc1480156615@nixpkgs.nixlore.dev>
In-Reply-To: <263765.patch.a5c305d170fa@nixpkgs.nixlore.dev>
References: <263765@nixpkgs.nixlore.dev> <263765.patch.a5c305d170fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263765#discussion_r1480156615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/armagetronad.nix b/nixos/modules/services/games/armagetronad.nix
> @@ -0,0 +1,221 @@
> [...]
> +          serverId = nameToId serverName;
> +          serverInfo = (
> +            {
> +              SERVER_IP = serverCfg.host;
> +              SERVER_PORT = serverCfg.port;
> +              SERVER_NAME = serverCfg.name;
> +            } // (
> +              if serverCfg.dns != null then { SERVER_DNS = serverCfg.dns; }

We could use lib.optionalAttrs here
