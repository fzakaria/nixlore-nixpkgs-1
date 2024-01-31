From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/keepalived: support reload
Date: Wed, 31 Jan 2024 12:03:32 +0000
Message-ID: <285017.rc1472727048@nixpkgs.nixlore.dev>
In-Reply-To: <285017.rc1471443954@nixpkgs.nixlore.dev>
References: <285017@nixpkgs.nixlore.dev> <285017.rc1471443954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285017#discussion_r1472727048
X-GitHub-Login: Sohalt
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

I'm a bit confused by the behavior of `reloadIfChanged` together with `restartTriggers`. My understanding was, that `reloadIfChanged` would reload the service instead of restarting it (the default), when any part of the service changes. `restartTriggers` then provide a way to override this behavior and force a restart nonetheless, if the contents of restartTriggers changes.

This doesn't seem to be the case however, since the restart test that I added also does a reload and thus fails.
