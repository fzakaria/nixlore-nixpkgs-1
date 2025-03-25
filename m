From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fan2go: init
Date: Tue, 25 Mar 2025 21:47:05 +0000
Message-ID: <387908.rc2012985787@nixpkgs.nixlore.dev>
In-Reply-To: <387908.rc1985788668@nixpkgs.nixlore.dev>
References: <387908@nixpkgs.nixlore.dev> <387908.rc1985788668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387908#discussion_r2012985787
X-GitHub-Login: BonusPlay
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

`Restart=always` combined with `RestartSec=1s` is a great way to spam your logs. But ok, I'll copy upstream defaults.
