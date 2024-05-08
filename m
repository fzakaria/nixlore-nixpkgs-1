From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/forgejo: Small cleanups and service capability changes
Date: Wed, 08 May 2024 15:08:58 +0000
Message-ID: <306457.rc1594205714@nixpkgs.nixlore.dev>
In-Reply-To: <306457.rc1593259330@nixpkgs.nixlore.dev>
References: <306457@nixpkgs.nixlore.dev> <306457.rc1593259330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306457#discussion_r1594205714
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

> This was discussed previously

Oh, sorry, I was out of the loop for that.

> What do you think

Note that I'm not necessarily against just granting the CAP, as previously asked by @emilylange. I agree that the security implications are minimal (though not zero), since CI runners are part of a different service def.

What I don't like is tacking a change like this on a PR of unrelated description. But since all the current maintainers are here now, I won't block it.

I like the separate option. It has the advantage of being explicit over an automatic detection of `port < 1024` and breaking a security boundary should always be as explicit as conveniently possible. Maybe `services.forgejo.allowBindPrivilegedPort`?
