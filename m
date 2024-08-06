From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Tue, 06 Aug 2024 10:27:55 +0000
Message-ID: <325541.rc1705298669@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1704049724@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1704049724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1705298669
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -0,0 +1,422 @@
> [...]
> +    workers = 8;
> +    enable-threads = true;
> +    close-on-exec = true;
> +    umask = "0022";
> +    ignore-sigpipe = true;
> +    ignore-write-errors = true;
> +    disable-write-exception = true;
> +  };

Actually only the lower part after the comment are actual recommendations by upstream, the upper part is mostly stuff that I set and then forgot about why I did it :see_no_evil: 

I agree with your concerns about overridability. I also looked a bit into uwsgi and realised the project is in maintenance mode for some time now. Maybe it just makes sense to switch to gunicorn, as you proposed [here](https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1695185961).
