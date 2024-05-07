From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Tue, 07 May 2024 09:12:13 +0000
Message-ID: <302136.rc1592091910@nixpkgs.nixlore.dev>
In-Reply-To: <302136.rc1591404448@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.rc1591404448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1592091910
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
> @@ -0,0 +1,367 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    services.firefly-iii = {
> +      settings = {
> +        APP_URL = cfg.virtualHost;

I have another reverse proxy in front of the firefly host, that does a bunch of preprocessing in the request, e.g. ssl termination. So I need the APP_URL to resolve to the first proxy using https while the virtual host itself ist done using plain http.
