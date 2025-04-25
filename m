From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Fri, 25 Apr 2025 17:03:39 +0000
Message-ID: <401798.rc2060595468@nixpkgs.nixlore.dev>
In-Reply-To: <401798.patch.f3120f071074@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev> <401798.patch.f3120f071074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#discussion_r2060595468
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -0,0 +1,473 @@
> [...]
> +    DynamicUser = true;
> +    SupplementaryGroups = mkIf cfg.redis.createLocally [ "redis-lasuite-docs" ];
> +    # hardening
> +    AmbientCapabilities = "";
> +    CapabilityBoundingSet = [ "" ];
> +    DevicePolicy = "closed";
> +    LockPersonality = true;
> +    # MemoryDenyWriteExecute = true;

If w+x is needed, set this explicitly to false and add a comment.

I don't think the python bits require w+x though, the nodejs bits might, so the option might not be suitable for commonServiceConfig.
