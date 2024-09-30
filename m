From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: set up sandboxing
Date: Mon, 30 Sep 2024 20:57:19 +0000
Message-ID: <344925.rc1781726350@nixpkgs.nixlore.dev>
In-Reply-To: <344925.rc1781712143@nixpkgs.nixlore.dev>
References: <344925@nixpkgs.nixlore.dev> <344925.rc1781712143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344925#discussion_r1781726350
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -622,7 +622,46 @@ in
> [...]
> +
> +            # Hardening
> +            CapabilityBoundingSet = [ "" ];
> +            DevicePolicy = "closed";
> +            PrivateTmp = true;
> +            ProtectHome = true;
> +            ProtectSystem = "strict";
> +            MemoryDenyWriteExecute = true;

To the extent tthat the nixos tests cover the JIT package testing has been done.
