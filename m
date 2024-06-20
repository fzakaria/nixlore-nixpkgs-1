From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTest: Introduce IPv6
Date: Thu, 20 Jun 2024 12:00:43 +0000
Message-ID: <319308.rc1647462979@nixpkgs.nixlore.dev>
In-Reply-To: <319308.patch.c6f6c282181d@nixpkgs.nixlore.dev>
References: <319308@nixpkgs.nixlore.dev> <319308.patch.c6f6c282181d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319308#discussion_r1647462979
X-GitHub-Login: SuperSandro2000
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

Can we somehow wait or check something? one second might not be enough for the hydra builders
