From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Sat, 14 Dec 2024 19:21:20 +0000
Message-ID: <365218.rc1885363152@nixpkgs.nixlore.dev>
In-Reply-To: <365218.patch.5f7664a53b51@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.patch.5f7664a53b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1885363152
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/archtika.nix b/nixos/modules/services/web-apps/archtika.nix
> @@ -0,0 +1,312 @@
> [...]
> +      type = types.str;
> +      default = null;
> +      description = "DNS provider for the DNS-01 challenge (required for wildcard domains).";
> +    };
> +
> +    dnsEnvironmentFile = mkOption {
> +      type = types.path;
> +      default = null;

Ditto. The `default` value for an option should always concur with the option's `type`, otherwise all NixOS users will need to change this option for their system to build. (Even if they don't use Archtika)
