From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Fri, 26 Jan 2024 22:55:29 +0000
Message-ID: <283768.c1912800677@nixpkgs.nixlore.dev>
In-Reply-To: <283768@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#issuecomment-1912800677
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > FYI: I successfully wired up CoreDNS to the public DNS network resolving Netmaker's private instances without any clients-side configuration:
> > ```
> > kdn@krul ~/d/g/n/nix-configs (main)> dig +short wg-0.temporary-network.net.subsidize-stroller.kdn.im.
> > 10.177.68.1
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > seems to fully address #260817
> 
> This works if you don't mind having your private dns exposed to the internet. It's debatable if it's a security risk, but some people might not want to do it. Anyway cool it works and thanks for all the work, I will probably try to deploy this myself over the weekend

Yeah, this is why it won't work unless you wire it up in upper zone and even if you do it is a default that you can set to `[]` to turn off.
