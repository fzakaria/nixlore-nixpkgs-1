From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/proxmoxLXC: Network settings not fully respected
Date: Mon, 01 Sep 2025 09:51:19 +0000
Message-ID: <390932.c3241675298@nixpkgs.nixlore.dev>
In-Reply-To: <390932@nixpkgs.nixlore.dev>
References: <390932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390932#issuecomment-3241675298
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I found a way to respect the resolv.conf file generated from Proxmox. Now I'm using this config (changed only the networking things):
```
networking = {
  resolvconf.enable = false;
  useHostResolvConf = lib.mkForce true;
  enableIPv6 = false;
  dhcpcd.enable = false;
  timeServers = [ "hostNameHere" ];
  firewall = {
    allowedTCPPorts = [];
    allowedUDPPorts = [];
  };
};
services.resolved.enable = false;
```

So networkd is used (not Proxmox default, it uses ifupdown2, not supported by Nix atm). In my case the network settings from Proxmox are nevertheless repected. The interface also got an IPv6 address, I don't know why (see `enableIPv6 = false`).
Also I don't know why I must disable resolved. The default value is false, but when you missed the deactivation, it will be enabled.
