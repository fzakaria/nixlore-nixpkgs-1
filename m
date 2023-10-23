From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certspotter: init at 0.17.0; nixos/certspotter: init
Date: Mon, 23 Oct 2023 18:32:21 +0000
Message-ID: <262915.rc1369096638@nixpkgs.nixlore.dev>
In-Reply-To: <262915.patch.f4aeeb9e81cc@nixpkgs.nixlore.dev>
References: <262915@nixpkgs.nixlore.dev> <262915.patch.f4aeeb9e81cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262915#discussion_r1369096638
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/certspotter.nix b/nixos/modules/services/monitoring/certspotter.nix
> @@ -0,0 +1,126 @@
> [...]
> +      '';
> +    };
> +
> +    extraFlags = lib.mkOption {
> +      type = with lib.types; listOf str;
> +      description = "Extra command-line arguments to pass to Cert Spotter";
> +      example = [ "-start_at_end" ];
> +      default = [ ];

I'd suggest passing `-start_at_end` by default. The reason for that is that adding entries to the watchlist causes certspotter to watch those from the current point in time anyway, so not having start_at_end gives a false sense of security for people who build the watchlist in a way that allows it to grow.
