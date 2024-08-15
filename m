From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] canaille: init at 0.0.56, add module
Date: Thu, 15 Aug 2024 16:01:04 +0000
Message-ID: <333225.rc1718617042@nixpkgs.nixlore.dev>
In-Reply-To: <333225.rc1718556294@nixpkgs.nixlore.dev>
References: <333225@nixpkgs.nixlore.dev> <333225.rc1718556294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333225#discussion_r1718617042
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/canaille.nix b/nixos/modules/services/security/canaille.nix
> @@ -0,0 +1,391 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    # We can use some kind of fix point for the config anyways, and
> +    # /etc/canaille is recommended by upstream. The alternative would be to use
> +    # a double wrapped canaille executable, to avoid having to rebuild Canaille
> +    # on every config change.

Not really, and this is quite the nice solution already. Many webservices have the problem that the config file needs to be independent of the package (to avoid rebuilding the package on config change), but also the config needs to be available to both the executable and the service at runtime. Having a fixpoint (/etc/canaille) solves this.
