From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fan2go: init
Date: Fri, 07 Mar 2025 22:23:19 +0000
Message-ID: <387908.rc1985788668@nixpkgs.nixlore.dev>
In-Reply-To: <387908.patch.9a6f315cae08@nixpkgs.nixlore.dev>
References: <387908@nixpkgs.nixlore.dev> <387908.patch.9a6f315cae08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387908#discussion_r1985788668
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fan2go.nix b/nixos/modules/services/hardware/fan2go.nix
> @@ -0,0 +1,80 @@
> [...]
> +          ${cfg.package}/bin/fan2go -c ${configFile}
> +        '';
> +
> +        User = "root";
> +        Group = "root";
> +
> +        Restart = "on-failure";
> +        RestartSec = "30s";

Upstream uses Restart=always and RestartSec=1s, 30s feels a bit much for a service controlling fans?
https://github.com/markusressel/fan2go/blob/5228f54477425b8c9667760994549953a0f0177f/fan2go.service#L9-L10
