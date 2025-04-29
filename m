From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Tue, 29 Apr 2025 01:07:34 +0000
Message-ID: <401798.rc2065170620@nixpkgs.nixlore.dev>
In-Reply-To: <401798.rc2060595468@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev> <401798.rc2060595468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#discussion_r2065170620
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

What I mean here is: Don't comment it out, set it to true or false (with a comment), or remove it entirely if it cannot be shared.
