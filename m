From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/draupnir: init, nixosTests.draupnir: init
Date: Thu, 05 Jun 2025 16:42:53 +0000
Message-ID: <400194.rc2129274803@nixpkgs.nixlore.dev>
In-Reply-To: <400194.rc2129179641@nixpkgs.nixlore.dev>
References: <400194@nixpkgs.nixlore.dev> <400194.rc2129179641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400194#discussion_r2129274803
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

Proper tokenization of exec args via a list is preferred, so if not `escapeSystemdExecArgs` and not `escapeShellArgs` then at least `concatStringsSep`.
