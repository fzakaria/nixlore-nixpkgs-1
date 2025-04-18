From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] olivetin: init at 2025.4.22
Date: Fri, 18 Apr 2025 22:49:36 +0000
Message-ID: <395047.rc2051217192@nixpkgs.nixlore.dev>
In-Reply-To: <395047.rc2050707743@nixpkgs.nixlore.dev>
References: <395047@nixpkgs.nixlore.dev> <395047.rc2050707743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395047#discussion_r2051217192
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/olivetin.nix b/nixos/modules/services/web-apps/olivetin.nix
> @@ -0,0 +1,152 @@
> [...]
> +          i: path: "config-${toString i}.yaml:${path}"
> +        ) cfg.extraConfigFiles;
> +      };
> +    };
> +
> +    users.users = lib.mkIf (cfg.user == "olivetin") {
> +      olivetin = {
> +        home = "/run/olivetin";

Doesn't seem to be needed anyway, not sure why I added it in the first place
