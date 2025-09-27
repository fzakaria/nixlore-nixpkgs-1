From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Sat, 27 Sep 2025 10:47:33 +0000
Message-ID: <411771.rc2384056771@nixpkgs.nixlore.dev>
In-Reply-To: <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev> <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#discussion_r2384056771
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/perses.nix b/nixos/modules/services/monitoring/perses.nix
> @@ -0,0 +1,105 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.services.perses = {
> +      description = "Perses Daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "networking.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/perses -config '${configFile}' -web.listen-address '${cfg.listenAddress}:${toString cfg.port}'";

Maybe add some `extraOptions` to be able to add more parameters to this call. e.g. I think `web.telemetry-path` and some other options are only exposed here
