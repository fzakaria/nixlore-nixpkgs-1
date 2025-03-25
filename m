From: "Tenshou170" <Tenshou170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: timeout
Date: Tue, 25 Mar 2025 19:41:21 +0000
Message-ID: <307462.c2752340008@nixpkgs.nixlore.dev>
In-Reply-To: <307462@nixpkgs.nixlore.dev>
References: <307462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307462#issuecomment-2752340008
X-GitHub-Login: Tenshou170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > > I wasn't able to resolve that issue but switching to WireGuard with [#343204](https://github.com/NixOS/nixpkgs/pull/343204) did it and it works now.
> > > > 
> > > > 
> > > > I'm also able to connect with wireguard _but_ I can't access anything, even though there seem to be no exceptions in the logs.
> > > 
> > > 
> > > Just chiming in that I had this same issue (with a nixconfig I had copy pasted), and it turns out I needed to disable a couple things.
> > > setting `networking.firewall.enable=false` and `networking.useDHCP = false` finally allowed traffic to go through.
> > 
> > 
> > Can you share your networking config? Mine's look like this:
> > ```
> > # Networking
> >   networking = {
> >     hostName = "X1-Yoga-2nd";
> >     firewall.enable = false;
> >     useDHCP = false;
> >     networkmanager = {
> >       enable = true;
> >     };
> >     resolvconf.enable = false;
> >   };
> >   services.resolved.enable = true;
> > ```
> 
> I think you'll want to disable systemd-resolved (by removing `services.resolved.enable = true`, and removing ` resolvconf.enable = false` or setting it to true), or see if you can configure NetworkManager to use systemd-resolved as the DNS backend.
> 
> By default NetworkManager uses /etc/resolv.conf to manage DNS, this is the file ProtonVPN will mutate when you turn on the VPN (to support its DNS leak prevention feature). If you have another separate DNS management system like resolved in play, it would cause a conflict.
> 
> Let me know how that goes.

Yep, your suggestions worked, I can finally use wireguard 🙏 I used a VM just in case.

![Image](https://github.com/user-attachments/assets/458d4f20-0f95-406a-8f7b-e739d7eae268)
