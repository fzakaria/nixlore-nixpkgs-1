From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/draupnir: init, nixosTests.draupnir: init
Date: Fri, 06 Jun 2025 19:07:09 +0000
Message-ID: <400194.rc2132756528@nixpkgs.nixlore.dev>
In-Reply-To: <400194.rc2129187336@nixpkgs.nixlore.dev>
References: <400194@nixpkgs.nixlore.dev> <400194.rc2129187336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400194#discussion_r2132756528
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,210 @@
> [...]
> +        "network-online.target"
> +        "matrix-synapse.service"
> +        "conduit.service"
> +        "dendrite.service"
> +      ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      startLimitIntervalSec = 0;

Keep in mind Draupnir hardcrashes by design on seemingly benign errors, like being unable to sync due to slow server startup etc.
