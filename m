From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: harden systemd unit, add more options.
Date: Thu, 24 Oct 2024 09:06:49 +0000
Message-ID: <350737.rc1814589083@nixpkgs.nixlore.dev>
In-Reply-To: <350737.rc1813754242@nixpkgs.nixlore.dev>
References: <350737@nixpkgs.nixlore.dev> <350737.rc1813754242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350737#discussion_r1814589083
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -355,6 +355,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> +      victoriametrics = 328;

> However, as a time-series database, the data it holds is valuable and not suited for arbitrary changes to the uid/gid

Not specifying a UID means that the data is still available on the system. You just have to chown it when moving to another system (or back up `/var/lib/nixos` along the way).

The behavior for DynamicUser is similar. With `StateDirectory` a chown is ensured if necessary.

And I think we prefer DynamicUser where possible anyways?
