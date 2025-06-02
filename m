From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: systemd-resolved Detected conflict on hostname
Date: Mon, 02 Jun 2025 23:16:36 +0000
Message-ID: <412777.c2932840991@nixpkgs.nixlore.dev>
In-Reply-To: <412777@nixpkgs.nixlore.dev>
References: <412777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412777#issuecomment-2932840991
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> systemd-resolved with MulticastDNS=yes is aiming to provide support for host résolution also accessible via its NSS module. This only works for lookups, I think for discovery avahi still needs to be used. At least that's what I've been thinking, someone correct me if I'm wrong.

I found that:

* Docs say MulticastDNS should be true/false/resolve not yes or no. https://man.archlinux.org/man/resolved.conf.5#OPTIONS - but maybe both work.
* with MulticastDNS=true we conflict with avahi-daemon, as per this issue.
* avahi-daemon is currently a requirement for cups autodiscovery to work properly. systemd-resolved won't work.
* So I tried MulticastDNS=false and using avahi-daemon but resolving doesn't work. LATER: This was my fault, I didn't configure avahi-deamon correctly.
* So I ended up using MulticastDNS=resolv.

The reason I went down this rabbit hole in the first place in because my WireGuard setup appears to require systemd-resolved (I haven't investigated this in any detail).

My current iteration of my config is:

```nix
  services.resolved.enable = true;
  services.resolved.extraConfig = ''
    MulticastDNS = off
  '';

  # List services that you want to enable:
  services.avahi = {
    enable = true;
    publish = {
      enable = true;
      addresses = true;
      workstation = true;
    };
    # see https://nixos.wiki/wiki/Printing
    # see https://github.com/NixOS/nixpkgs/issues/118628
    nssmdns4 = true;
    nssmdns6 = false;
    ipv6 = false;
  };
```

Cups is bahaving a bit differently now, not sure if this is good or bad yet.
