From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/draupnir: init, nixosTests.draupnir: init
Date: Thu, 05 Jun 2025 17:00:11 +0000
Message-ID: <400194.rc2129349135@nixpkgs.nixlore.dev>
In-Reply-To: <400194.rc2129179641@nixpkgs.nixlore.dev>
References: <400194@nixpkgs.nixlore.dev> <400194.rc2129179641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400194#discussion_r2129349135
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,210 @@
> [...]
> +        "conduit.service"
> +        "dendrite.service"
> +      ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      startLimitIntervalSec = 0;
> +      serviceConfig = {
> +        ExecStart = toString (

Wait, I didn't know that `toString` on a list would yield similar results as `concatStringsSep` with a single space as a separator. This is probably fine then.
