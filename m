From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/forgejo: Small cleanups and service capability changes
Date: Sun, 12 May 2024 19:49:51 +0000
Message-ID: <306457.rc1597703525@nixpkgs.nixlore.dev>
In-Reply-To: <306457.rc1593259330@nixpkgs.nixlore.dev>
References: <306457@nixpkgs.nixlore.dev> <306457.rc1593259330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306457#discussion_r1597703525
X-GitHub-Login: pyrox0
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

> > This was discussed previously
>
> Oh, sorry, I was out of the loop for that.
>
> > What do you think
>
> Note that I'm not necessarily against just granting the CAP, as previously asked by @emilylange. I agree that the security implications are minimal (though not zero), since CI runners are part of a different service def.
>
> What I don't like is tacking a change like this on a PR of unrelated description. But since all the current maintainers are here now, I won't block it.
>
> I like the separate option. It has the advantage of being explicit over an automatic detection of `port < 1024` and breaking a security boundary should always be as explicit as conveniently possible. Maybe `services.forgejo.allowBindPrivilegedPort`?

So again, as mentioned, I think that a separate option would be good, but we would need to always make sure that we check all options taking a port to ensure all of them are above 1024 before surfacing this warning. As also discussed, this is a very small security decrease, and going from my experience, it doesn't really change the attack surface much at all. Therefore, I think unconditionally enabling this is fine, especially if you are running the service behind a reverse proxy, as is generally suggested.
