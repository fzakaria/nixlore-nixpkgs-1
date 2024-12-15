From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussing the legality/viability of using the Wayback Machine to freeze proprietary download links
Date: Sun, 15 Dec 2024 23:07:30 +0000
Message-ID: <359366.c2544157413@nixpkgs.nixlore.dev>
In-Reply-To: <359366@nixpkgs.nixlore.dev>
References: <359366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359366#issuecomment-2544157413
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IANAL but have an interest in copyright law.

> The Wayback Machine, [as it has been proven](https://blog.archive.org/2024/10/18/internet-archive-services-update-2024-10-17/), is not impervious to extended periods of unavailability, nor does it offer any guarantees that snapshots of download pages won't ever be taken down or replaced

The same is true for most of our regular upstream sources. I consider that to be a relatively low risk.

> Additionally, it works by caching the download results on their servers which is then consumed by Nixpkgs, which might violate licenses behind non-redistributable proprietary software.

The entity in violation is the IA, not us.

The thing with most proprietary gratis software is though that most upstreams don't really care if you merely redistribute it unmodified; it doesn't hurt them in any way. They have the right to ask the IA to take it down but simply no reason or incentive to do so.

I could see them going after rehosters who profit off of it (i.e. ads) or would otherwise reflect negatively upon the copyright holder (i.e. installers who install bundleware/malware) but the IA doesn't do any such things. It's just a snapshot of the original data, unmodified, with no intention to profit off of it. 

Another important aspect to consider is that our packaging scripts technically modify the software and thereby produce a derivative work. This technically isn't allowed because the user does not have the right to produce derivative works in most proprietary licenses. It's the user who is in violation though, not us; it happens on their machine only.  

Providing a script to perform a copyright violation is not a copyright violation in and of itself and therefore not an issue for us as Nixpkgs AFAIK. Where it can get hairy though is aiding users in circumventing DRM through a packaging script as that would get us in trouble with the DMCA.

Additionally, this is merely done to make it compatible with NixOS/Nixpkgs and that's a very different kind of modification than changing its behaviour. Technically, even loading the binary into memory and linking it against the host libraries is a derivative work but this is almost always permitted and i.e. patchelfing is not very different from that.

In practice though, I doubt any company is going to litigate its users for modifying their gratis software for the sole purpose of making it compatible with the users' systems; again, there's no incentive to do that.

> is it really that great of an idea to say "we don't cache unfree software in Hydra", just to have it be cached on the Wayback Machine's servers instead?

What we'd cache would be derivative works and we'd produce them too. That's a much greater degree of copyright violation than
merely rehosting it unmodified which is a much greater degree of liability than not hosting anything which we currently do.

Additionally, we are not the IA. As mentioned, it's them who are liable if a copyright holder were to actually sue, not us.

You could have an ethical debate whether it's okay for us to do that. I personally think while it's not great to do this, it's also their one and only purpose to collect and host a bunch of unmodified copyrighted works without explicit permission from their respective copyright holders, so they're not assuming any significant *additional* liability here than they already are.  
I could absolutely see a different stance being argued for here too though.

What I find a lot less okay though is that we abuse the IA as a CDN as each and every user necessarily hits their servers to download dozens of megabytes, producing bandwidth and server load costs for them. They're simply not set up to serve large files to great numbers of users. I know that they've been abused as a CDN of JS libraries before and publicly complained about that and implemented counter-measures IIRC.

Unless the IA explicitly says it's okay for us to do this (we don't know whether this actually produces significant cost for them, I just assumed it does), I'd be in favour of not relying on them for this reason alone and I weigh it much greater than any copyright considerations.
