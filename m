From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTest: Introduce IPv6
Date: Wed, 17 Jul 2024 12:05:12 +0000
Message-ID: <319308.rc1680936165@nixpkgs.nixlore.dev>
In-Reply-To: <319308.rc1647462979@nixpkgs.nixlore.dev>
References: <319308@nixpkgs.nixlore.dev> <319308.rc1647462979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319308#discussion_r1680936165
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/firewall.nix b/nixos/tests/firewall.nix
> @@ -60,7 +60,10 @@ import ./make-test-python.nix ( { pkgs, nftables, ... } : {
>      walled.stop_job("${unit}")
>      attacker.succeed("curl -v http://walled/ >&2")
>  
> -    # Check whether activation of a new configuration reloads the firewall.
> +    # This sleep seems to mitigate some race condition that prevents the firewall being
> +    # reloaded/started as part of the activation of the new config.
> +    walled.sleep(1)

I have no idea what to wait for. The [stop_job](https://github.com/NixOS/nixpkgs/blob/edbebf5ce4cba33e777eb038aa9b95f947bef518/nixos/tests/firewall.nix#L60) blocks until the unit is stopped. Even the subsequent curl request on the previously walled resource finishes.
But this means in fact that the D-Bus response to `switch-to-configuration.pl`'s `get_active_units()` contains an outdated state.

Since it's not related to this PR, I reverted the change, and I'd like to leave it as is.
