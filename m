From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/earlyoom: apply upstream security recommendations
Date: Wed, 11 Dec 2024 12:13:09 +0000
Message-ID: <363918.rc1880090836@nixpkgs.nixlore.dev>
In-Reply-To: <363918.patch.12fb93f6c189@nixpkgs.nixlore.dev>
References: <363918@nixpkgs.nixlore.dev> <363918.patch.12fb93f6c189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363918#discussion_r1880090836
X-GitHub-Login: 06kellyjac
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

this changes indentation from 4 spaces to 2 spaces.

The code has gone from

* main
  * middle
    * inner

to

* main
  * middle
  * inner
