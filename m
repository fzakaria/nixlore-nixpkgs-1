From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Mon, 28 Apr 2025 08:16:19 +0000
Message-ID: <401798.rc2063145181@nixpkgs.nixlore.dev>
In-Reply-To: <401798.rc2060595468@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev> <401798.rc2060595468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#discussion_r2063145181
X-GitHub-Login: soyouzpanda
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

Yes, I forgot to reactivate it for python service. The nodejs service definitely requires r+w
