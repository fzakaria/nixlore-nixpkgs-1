From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Wed, 27 Nov 2024 16:17:32 +0000
Message-ID: <350645.rc1860942755@nixpkgs.nixlore.dev>
In-Reply-To: <350645.rc1860370678@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev> <350645.rc1860370678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#discussion_r1860942755
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pds.nix b/nixos/modules/services/web-apps/pds.nix
> @@ -0,0 +1,232 @@
> [...]
> +    users = {
> +      users.pds = {
> +        group = "pds";
> +        createHome = false;
> +        isSystemUser = true;
> +      };
> +      groups.pds = { };
> +    };

systemd has some special handling when using `DynamicUser` and one of the `*Directory` options:

> If DynamicUser= is used, the logic for CacheDirectory=, LogsDirectory= and StateDirectory= is slightly altered: the directories are created below /var/cache/private, /var/log/private and /var/lib/private, respectively, which are host directories made inaccessible to unprivileged users, which ensures that access to these directories cannot be gained through dynamic user ID recycling. Symbolic links are created to hide this difference in behaviour. Both from perspective of the host and from inside the unit, the relevant directories hence always appear directly below /var/cache, /var/log and /var/lib.
