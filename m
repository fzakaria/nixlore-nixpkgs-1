From: "FlyingWombat" <FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nftables firewall blocks requests to dnsmasq DHCP
Date: Tue, 31 Oct 2023 18:09:22 +0000
Message-ID: <263359.c1787731524@nixpkgs.nixlore.dev>
In-Reply-To: <263359@nixpkgs.nixlore.dev>
References: <263359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263359#issuecomment-1787731524
X-GitHub-Login: FlyingWombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@khaled Instead of `networking.firewall.trustedInterfaces = [ "lxdbr0" "virbr0" ];` I've recently found that it also works with allowing only the dnsmasq ports 53 and 67, similar to how @duament  suggested.
```
  networking.firewall.interfaces.lxdbr0.allowedTCPPorts = [ 53 ];
  networking.firewall.interfaces.virbr0.allowedTCPPorts = [ 53 ];
  networking.firewall.interfaces.lxdbr0.allowedUDPPorts = [ 53 67 ];
  networking.firewall.interfaces.virbr0.allowedUDPPorts = [ 53 67 ];
```

I think, before this issue can be closed, we need to discuss how we can fix this automatically, instead of users unwittingly breaking their guest networking.

> But perplexingly, nixosConfigurations.myhost.config.networking.nftables.enable evaluates to false in nix repl.

False is the default value. Someone more knowledgeable may have to correct me, but Nixos some time ago switched to the iptables-nft backend, which is why `iptables` is reporting that. The `networking.nftables` option (I'm assuming) configures Nixos firewall rules directly with nftables, instead of using the legacy iptables interface (with nftables backend), and changes the systemd firewall unit to `nftables.service` instead of `firewall.service`.

Turns out, with `networking.nftables = false;` I run into this issue only with LXD, not libvirt, but with `true` it happens for both. Are you seeing the issue with LXD or libvirt or both?
