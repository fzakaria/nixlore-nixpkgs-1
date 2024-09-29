From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: set up sandboxing
Date: Sun, 29 Sep 2024 11:29:09 +0000
Message-ID: <344925.rc1780020883@nixpkgs.nixlore.dev>
In-Reply-To: <344925.rc1780003185@nixpkgs.nixlore.dev>
References: <344925@nixpkgs.nixlore.dev> <344925.rc1780003185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344925#discussion_r1780020883
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -622,6 +622,41 @@ in
>              TimeoutSec = 120;
>  
>              ExecStart = "${postgresql}/bin/postgres";
> +
> +            # Hardening
> +            CapabilityBoundingSet = [ "" ];
> +            DevicePolicy = "closed";
> +            PrivateTmp = false; #breaks wal-receiver test

We could reach a shared private /tmp through `JoinsNamespaceOf=`, which would be in line with the review comment in https://github.com/NixOS/nixpkgs/pull/113100/files#r576321178
