From: "Tenshou170" <Tenshou170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: timeout
Date: Mon, 24 Mar 2025 09:48:35 +0000
Message-ID: <307462.c2747506784@nixpkgs.nixlore.dev>
In-Reply-To: <307462@nixpkgs.nixlore.dev>
References: <307462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307462#issuecomment-2747506784
X-GitHub-Login: Tenshou170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I wasn't able to resolve that issue but switching to WireGuard with [#343204](https://github.com/NixOS/nixpkgs/pull/343204) did it and it works now.
> > 
> > 
> > I'm also able to connect with wireguard _but_ I can't access anything, even though there seem to be no exceptions in the logs.
> 
> Just chiming in that I had this same issue (with a nixconfig I had copy pasted), and it turns out I needed to disable a couple things.
> 
> setting `networking.firewall.enable=false` and `networking.useDHCP = false` finally allowed traffic to go through.

Can you share your networking config? Mine's look like this:

```
# Networking
  networking = {
    hostName = "X1-Yoga-2nd";
    firewall.enable = false;
    useDHCP = false;
    networkmanager = {
      enable = true;
    };
    resolvconf.enable = false;
  };
  services.resolved.enable = true;
```
