From: "pizzapim" <pizzapim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gatus: init module
Date: Mon, 18 Mar 2024 18:40:39 +0000
Message-ID: <294469.rc1529069727@nixpkgs.nixlore.dev>
In-Reply-To: <294469.rc1527565847@nixpkgs.nixlore.dev>
References: <294469@nixpkgs.nixlore.dev> <294469.rc1527565847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294469#discussion_r1529069727
X-GitHub-Login: pizzapim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/gatus.nix b/nixos/modules/services/monitoring/gatus.nix
> @@ -0,0 +1,144 @@
> [...]
> +      };
> +    };
> +
> +    users.users.gatus = mkIf (cfg.user == "gatus") {
> +      isSystemUser = true;
> +      group = cfg.group;
> +      home = "/var/lib/${config.systemd.services.gatus.serviceConfig.StateDirectory}";
> +    };

I didn't know of this feature, I think this will work.
