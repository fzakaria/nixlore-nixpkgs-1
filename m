From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certspotter: init at 0.17.0; nixos/certspotter: init
Date: Tue, 24 Oct 2023 08:57:44 +0000
Message-ID: <262915.rc1369836379@nixpkgs.nixlore.dev>
In-Reply-To: <262915.rc1369096638@nixpkgs.nixlore.dev>
References: <262915@nixpkgs.nixlore.dev> <262915.rc1369096638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262915#discussion_r1369836379
X-GitHub-Login: chayleaf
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

You're right, but not exactly - it matters when initializing *each CT log*. CT logs are added every year, so this can still make CT spotter miss some logs.

It may be a good idea to make it run with `-start_at_end` on first launch though (as it saves many TBs of traffic).
