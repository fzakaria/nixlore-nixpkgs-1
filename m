From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/hysteria: init
Date: Tue, 09 Jul 2024 19:42:20 +0000
Message-ID: <307601.rc1671089829@nixpkgs.nixlore.dev>
In-Reply-To: <307601.patch.81568e78ed84@nixpkgs.nixlore.dev>
References: <307601@nixpkgs.nixlore.dev> <307601.patch.81568e78ed84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307601#discussion_r1671089829
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hysteria.nix b/nixos/modules/services/networking/hysteria.nix
> @@ -0,0 +1,92 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.hysteria = {
> +      description = "Hysteria daemon, a powerful, lightning fast and censorship resistant proxy.";
> +      documentation = [ "https://hysteria.network/" ];
> +      wantedBy = [ "multi-user.target" ];
> +      after = if cfg.mode == "client" then [ "network.target" ] else [ "network-online.target" ];
> +      wants = lib.optional (cfg.mode == "server") "network-online.target";
> +      preStart = utils.genJqSecretsReplacementSnippet cfg.settings "/var/lib/private/hysteria/config.json";

Why `/var/lib/private/hysteria/config.json`, it's a persist dir.
