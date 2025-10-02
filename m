From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Thu, 02 Oct 2025 11:41:15 +0000
Message-ID: <411771.rc2398470862@nixpkgs.nixlore.dev>
In-Reply-To: <411771.rc2384056771@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev> <411771.rc2384056771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#discussion_r2398470862
X-GitHub-Login: fooker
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

Done.
