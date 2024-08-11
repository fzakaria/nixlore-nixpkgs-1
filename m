From: "mzacho" <mzacho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/services/mail: add protonmail-bridge service
Date: Sun, 11 Aug 2024 10:07:35 +0000
Message-ID: <332593.rc1712953656@nixpkgs.nixlore.dev>
In-Reply-To: <332593.rc1712746958@nixpkgs.nixlore.dev>
References: <332593@nixpkgs.nixlore.dev> <332593.rc1712746958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332593#discussion_r1712953656
X-GitHub-Login: mzacho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/protonmail-bridge.nix b/nixos/modules/services/mail/protonmail-bridge.nix
> @@ -0,0 +1,42 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    systemd.user.services.protonmail-bridge = {
> +      description = "protonmail bridge";
> +      wantedBy = [ "graphical-session.target" ];
> +      after = [ "graphical-session.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/protonmail-bridge --noninteractive --log-level debug";

Added `logLevel` option which defaults to null, in which case `--log-level` is not appended to the arguments when starting the service. Otherwise, if `logLevel != null`, then the service is started with `--log-level ${cfg.logLevel}`.
