From: "kaindlnetwork" <kaindlnetwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/earlyoom: apply upstream security recommendations
Date: Wed, 11 Dec 2024 16:35:46 +0000
Message-ID: <363918.rc1880529717@nixpkgs.nixlore.dev>
In-Reply-To: <363918.rc1880090836@nixpkgs.nixlore.dev>
References: <363918@nixpkgs.nixlore.dev> <363918.rc1880090836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363918#discussion_r1880529717
X-GitHub-Login: kaindlnetwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
> @@ -149,25 +149,58 @@ in
> [...]
> -          "-r ${toString cfg.reportInterval}"
> -        ]
> -        ++ optionals cfg.enableDebugInfo [ "-d" ]
> -        ++ optionals cfg.enableNotifications [ "-n" ]
> -        ++ optionals (cfg.killHook != null) [ "-N ${escapeShellArg cfg.killHook}" ]
> -        ++ cfg.extraArgs);
> -      };
> +  systemd.services.earlyoom = {

Strange... I just made copy pasta from the frist commit. I will probably note that i need to check future commits better
