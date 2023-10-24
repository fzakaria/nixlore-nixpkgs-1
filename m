From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certspotter: init at 0.17.0; nixos/certspotter: init
Date: Tue, 24 Oct 2023 08:56:58 +0000
Message-ID: <262915.rc1369835365@nixpkgs.nixlore.dev>
In-Reply-To: <262915.rc1369099762@nixpkgs.nixlore.dev>
References: <262915@nixpkgs.nixlore.dev> <262915.rc1369099762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262915#discussion_r1369835365
X-GitHub-Login: chayleaf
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

I don't think it's a good idea to enable certspotter if the watchlist is empty, so the special handling has to be *somewhere*. Of course, it's possible to remove `enable` (or default it to true) and only use `watchlist` for checking whether certspotter should run, but that goes against the norm.
