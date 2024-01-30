From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/keepalived: support reload
Date: Tue, 30 Jan 2024 15:28:23 +0000
Message-ID: <285017.rc1471443954@nixpkgs.nixlore.dev>
In-Reply-To: <285017.patch.3f1aa4fdc646@nixpkgs.nixlore.dev>
References: <285017@nixpkgs.nixlore.dev> <285017.patch.3f1aa4fdc646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285017#discussion_r1471443954
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/keepalived/default.nix b/nixos/modules/services/networking/keepalived/default.nix
> @@ -318,27 +318,32 @@ in
> [...]
> +        ${pkgs.envsubst}/bin/envsubst -i "${keepalivedConf}" > ${finalConfigFile}
> +      '';
>      in {
>        description = "Keepalive Daemon (LVS and VRRP)";
>        after = [ "network.target" "network-online.target" "syslog.target" ];
>        wants = [ "network-online.target" ];
> +      reloadIfChanged = true;
> +      restartTriggers = [ pkgs.keepalived cfg.snmp.enable ];

The configuration file in general is also target for reloading no?
