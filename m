From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Sun, 07 Sep 2025 20:30:17 +0000
Message-ID: <419487.rc2328834104@nixpkgs.nixlore.dev>
In-Reply-To: <419487.rc2163255020@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev> <419487.rc2163255020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#discussion_r2328834104
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/timekpr.nix b/nixos/modules/services/security/timekpr.nix
> @@ -0,0 +1,44 @@
> +{ pkgs, lib, config, ... }:
> +let
> +  cfg = config.services.timekpr;
> +  targetBaseDir = "/var/lib/timekpr";
> +  timekprUser = "root";
> +  timekprGroup = "root";

> Whatever, man. You seem like a nice guy lol
> 
> ```
> Please note that CLI usage follows the same security principles as graphical application - either you have to be in the timekpr group, execute it as root or use sudo to access its functionality even in CLI mode.
> ```
> 
> https://mjasnik.gitlab.io/timekpr-next/ - so seems like you could make a timekpr group and user, no? I mean, who cares anyway in the end...

The timekpr daemon is supposed to be ran by `root`, while users in the `timekpr` group are considered timekpr admin users, able to communicate with the daemon via dbus.

I added the `timekpr` group and introduced an option `adminUsers` to add users into that group. I tested and comfirmed that users added `adminUsers` can use timekpr's GUI admin tool to modify the configuration.
