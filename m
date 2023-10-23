From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certspotter: init at 0.17.0; nixos/certspotter: init
Date: Mon, 23 Oct 2023 18:35:31 +0000
Message-ID: <262915.rc1369099762@nixpkgs.nixlore.dev>
In-Reply-To: <262915.patch.f4aeeb9e81cc@nixpkgs.nixlore.dev>
References: <262915@nixpkgs.nixlore.dev> <262915.patch.f4aeeb9e81cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262915#discussion_r1369099762
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/certspotter.nix b/nixos/modules/services/monitoring/certspotter.nix
> @@ -0,0 +1,126 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = cfg.watchlist != [ ];
> +        message = "You must specify at least one domain for Cert Spotter to watch";

I think it makes sense to describe why this is an assertion. (The only reason I can come up with is that, for people who will ever use only a single-item watchlist, this prevents the mistake where one first starts certspotter without `start_at_end` with an empty watchlist, and then adds the singular watchlist entry once it has caught up. However, that doesn't help people who want more than one entry.)
