From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autotier: init at 1.2.0, lib45d: init at 0.3.6, nixos/autotierfs: init module
Date: Tue, 28 Jan 2025 14:48:43 +0000
Message-ID: <335846.rc1932309209@nixpkgs.nixlore.dev>
In-Reply-To: <335846.rc1902246339@nixpkgs.nixlore.dev>
References: <335846@nixpkgs.nixlore.dev> <335846.rc1902246339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335846#discussion_r1932309209
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/autotierfs.nix b/nixos/modules/services/autotierfs.nix
> @@ -0,0 +1,96 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = cfg.enable -> cfg.settings != null;

I prefer to have OOTB defaults in nix services as well, but for autotier the settings really need to be manually configured to specify your different storage tiers (across different mediums/ storage capacities) for running it to make sense in the first place; there's no point in having caching tiers if they're all on the same underlying disk - you'll just get extra latency and performance overhead with no high speed cache benefit.
