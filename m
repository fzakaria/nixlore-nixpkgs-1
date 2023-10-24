From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certspotter: init at 0.17.0; nixos/certspotter: init
Date: Tue, 24 Oct 2023 21:31:45 +0000
Message-ID: <262915.rc1370839171@nixpkgs.nixlore.dev>
In-Reply-To: <262915.rc1369096638@nixpkgs.nixlore.dev>
References: <262915@nixpkgs.nixlore.dev> <262915.rc1369096638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262915#discussion_r1370839171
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

I've checked in sources: https://github.com/SSLMate/certspotter/blob/master/monitor/monitor.go#L104

It is also indeed per-log, and that makes for a better argument to keep it on by default: otherwise you'll incur the large amount of traffic at apparently random points in time when a new log gets added, for a very small benefit (it only surfaces certificates that were added to the new log before the log's addition and weren't added earlier to any previously-listed logs and will not get added to them momentarily).

In any case, would you mind making start_at_end a separate option instead of requiring it to be specified via generic commandline flags option? That would make for easier overriding in both directions.
