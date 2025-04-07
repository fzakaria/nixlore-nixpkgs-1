From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Mon, 07 Apr 2025 09:41:29 +0000
Message-ID: <375846.rc2030870698@nixpkgs.nixlore.dev>
In-Reply-To: <375846.patch.ea9083e1572b@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev> <375846.patch.ea9083e1572b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#discussion_r2030870698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rundeck.nix b/nixos/modules/services/web-apps/rundeck.nix
> @@ -0,0 +1,640 @@
> [...]
> +        LimitNOFILE = 65536;
> +        ReadWritePaths = [
> +          cfg.dataDir
> +          cfg.configDir
> +        ];
> +        RestartSec = "10s";
> +        Restart = "always";
> +        TimeoutStartSec = "3min";

That's pretty long and I could imagine that it might not be enough on machines which are under a bit of load. Is there a better alternative?
