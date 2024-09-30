From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: set up sandboxing
Date: Mon, 30 Sep 2024 21:32:30 +0000
Message-ID: <344925.rc1781757334@nixpkgs.nixlore.dev>
In-Reply-To: <344925.rc1781712143@nixpkgs.nixlore.dev>
References: <344925@nixpkgs.nixlore.dev> <344925.rc1781712143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344925#discussion_r1781757334
X-GitHub-Login: h7x4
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

If the nixos JIT tests work, then there's probably nothing to worry about. I'll mark it as resolved.
