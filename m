From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frr: refactor
Date: Wed, 17 Jul 2024 11:54:32 +0000
Message-ID: <327099.rc1680921137@nixpkgs.nixlore.dev>
In-Reply-To: <327099.rc1680733115@nixpkgs.nixlore.dev>
References: <327099@nixpkgs.nixlore.dev> <327099.rc1680733115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327099#discussion_r1680921137
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frr.nix b/nixos/modules/services/networking/frr.nix
> @@ -25,210 +69,260 @@ let
> [...]
> +          Type = "forking";
> +          NotifyAccess = "all";
> +          StartLimitBurst = "3";
> +          TimeoutSec = 120;
> +          WatchdogSec = 60;
> +          RestartSec = 5;
> +          Restart = "always";
> +          LimitNOFILE = 1024;

or even make a `services.frr` option out of this?
