From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: Missing forward rules for custom bridge network
Date: Wed, 18 Jun 2025 14:34:52 +0000
Message-ID: <417641.c2984475281@nixpkgs.nixlore.dev>
In-Reply-To: <417641@nixpkgs.nixlore.dev>
References: <417641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417641#issuecomment-2984475281
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar (the same?) issue with processes within the container unable to access services on the host. My NixOS `stateVersion` is `23.11`, and I am using `iptables` instead of `nftables` (`networking.nftables.enable = false;`).

The following was enough to allow processes within my docker containers to once again contact services on the host (i.e. `curl http://host.docker.internal:3377`):

```nix
networking.firewall.extraCommands = "
  iptables -I nixos-fw 1 -i br+ -j ACCEPT
";
networking.firewall.extraStopCommands = "
  iptables -D nixos-fw -i br+ -j ACCEPT
";
```

and then restarting the docker service: `sudo systemctl restart docker.service`

I was initially able to fix it by adding `networking.firewall.trustedInterfaces = [ "br-31d68a239df7" ];` to my configuration. But given the network name was randomly generated in my setup, I needed to use pattern-based config, hence the above.
