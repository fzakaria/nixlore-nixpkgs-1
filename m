From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: set up sandboxing
Date: Mon, 30 Sep 2024 15:17:46 +0000
Message-ID: <344925.rc1781331999@nixpkgs.nixlore.dev>
In-Reply-To: <344925.rc1780003185@nixpkgs.nixlore.dev>
References: <344925@nixpkgs.nixlore.dev> <344925.rc1780003185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344925#discussion_r1781331999
X-GitHub-Login: Ma27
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

I don't think so, the temp dir gets recreated on stop/start which is done in the test.
