From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Wed, 04 Jun 2025 16:45:40 +0000
Message-ID: <361571.rc2127032158@nixpkgs.nixlore.dev>
In-Reply-To: <361571.patch.4bdf75f1cb5c@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.patch.4bdf75f1cb5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2127032158
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
> @@ -172,7 +178,7 @@ in
>        serviceConfig = {
>          Type = "dbus";
>          BusName = "uk.org.thekelleys.dnsmasq";
> -        ExecStart = "${dnsmasq}/bin/dnsmasq -k --enable-dbus --user=dnsmasq -C ${dnsmasqConf}";
> +        ExecStart = "${dnsmasq}/bin/dnsmasq -k --enable-dbus --user=dnsmasq -C ${cfg.configFile}";

```suggestion
        ExecStart = "${lib.getExe dnsmasq} -k --enable-dbus --user=dnsmasq -C ${cfg.configFile}";
