From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sat, 20 Sep 2025 06:44:43 +0000
Message-ID: <398587.rc2365359424@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2348890819@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2348890819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2365359424
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/default.nix b/nixos/modules/services/networking/firewalld/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +      FIREWALLD_ARGS=${lib.escapeShellArgs cfg.extraArgs}
> +    '';
> +
> +    systemd.packages = [ cfg.package ];
> +    systemd.services.firewalld = {
> +      aliases = [ "dbus-org.fedoraproject.FirewallD1.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig.ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";

https://github.com/NixOS/nixpkgs/blob/0147c2f1d54b30b5dd6d4a8c8542e8d7edf93b5d/nixos/lib/systemd-unit-options.nix#L138-L140
