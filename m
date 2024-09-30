From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: set up sandboxing
Date: Mon, 30 Sep 2024 20:45:08 +0000
Message-ID: <344925.rc1781714424@nixpkgs.nixlore.dev>
In-Reply-To: <344925.patch.0f1e2a1cd804@nixpkgs.nixlore.dev>
References: <344925@nixpkgs.nixlore.dev> <344925.patch.0f1e2a1cd804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344925#discussion_r1781714424
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -622,7 +622,46 @@ in
> [...]
> +            DevicePolicy = "closed";
> +            PrivateTmp = true;
> +            ProtectHome = true;
> +            ProtectSystem = "strict";
> +            MemoryDenyWriteExecute = true;
> +            NoNewPrivileges = true;
> +            LockPersonality = true;
> +            PrivateDevices = true;

I believe pg-strom might need access to devices: https://heterodb.github.io/pg-strom/ssd2gpu/. Maybe this one could get a `lib.mkDefault` as well? Not sure about `DevicePolicy`
