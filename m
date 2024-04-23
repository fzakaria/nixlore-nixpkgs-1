From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Tue, 23 Apr 2024 00:13:12 +0000
Message-ID: <274052.rc1575488999@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r2016000207@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r2016000207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1575488999
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,272 @@
> [...]
> +        "conduit.service"
> +        "dendrite.service"
> +      ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = utils.escapeSystemdExecArgs ([
> +          (lib.getExe pkgs.draupnir)

This needs to have a `.package` option as otherwise one can't override the package without overlay crimes.
