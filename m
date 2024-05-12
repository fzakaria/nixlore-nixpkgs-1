From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/forgejo: Small cleanups and service capability changes
Date: Sun, 12 May 2024 21:38:01 +0000
Message-ID: <306457.rc1597719964@nixpkgs.nixlore.dev>
In-Reply-To: <306457.rc1593259330@nixpkgs.nixlore.dev>
References: <306457@nixpkgs.nixlore.dev> <306457.rc1593259330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306457#discussion_r1597719964
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
> @@ -590,15 +604,16 @@ in
>          ReadWritePaths = [ cfg.customDir cfg.dump.backupDir cfg.repositoryRoot cfg.stateDir cfg.lfs.contentDir ];
>          UMask = "0027";
>          # Capabilities
> -        CapabilityBoundingSet = "";
> +        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
> +        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];

Yeah, so as I said, I was out of the loop for the initial round of feedback and I'm fine going with what @emilylange already asked of you and I don't think this is worth endlessly nitpicking. Since I already expressed my preference (the capability change in a separate PR), but indicated that I won't block, I'll resolve this thread now.

For posterity, I'll leave the lengthier response in, since I've already typed it out. Beware: Severe nitpicking ahead

---

> very small security decrease

The reason I've flagged this, is less about the absolute amount of security change (in fact, I think linux could do without privileged network ports), but more about default expectations when dealing with a linux system. For example, I could easily see a firewall accepting all privileged ports by default, which could easily "amplify" the small attack surface.

But yeah, much of this is hypothetical, because the capability would only be given to forgejo, and not the CI runner, which seems much more vulnerable than the main forgejo process.

Still, as I said before, the thing that bugs me here is PR hygiene: The title here is still "Cleanup environment settings", where it's not just a cleanup, but also a capability change.

> Therefore, I think unconditionally enabling this is fine, especially if you are running the service behind a reverse proxy

I'm having a little trouble tracking this implication, sorry: Are we talking about a reverse proxy on a different machine?

Even when running a server without a reverse proxy, I prefer binding to high ports and then just redirecting the appropriate low ports via firewall.

And with a reverse proxy (on the same machine), I try to not bind network ports at all, but `+unix` domain sockets, because those can also resist local attackers.
