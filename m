From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cross-seed: init module
Date: Wed, 19 Feb 2025 15:33:40 +0000
Message-ID: <383409.rc1961905263@nixpkgs.nixlore.dev>
In-Reply-To: <383409.patch.3b3bced9c5da@nixpkgs.nixlore.dev>
References: <383409@nixpkgs.nixlore.dev> <383409.patch.3b3bced9c5da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383409#discussion_r1961905263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/cross-seed.nix b/nixos/modules/services/torrent/cross-seed.nix
> @@ -0,0 +1,220 @@
> [...]
> +        environment.CONFIG_DIR = cfg.configDir;
> +        serviceConfig = {
> +          ExecStartPre = [
> +            (pkgs.writeShellScript "cross-seed-prestart" ''
> +              set -eux
> +              install -D -m 600 -o '${cfg.user}' -g '${cfg.group}' '${javascriptConfig}' '${cfg.configDir}/config.js'
> +            '')
> +          ];

Just use preScript
