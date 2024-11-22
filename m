From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-postfix-exporter: add package option and format
Date: Fri, 22 Nov 2024 21:45:13 +0000
Message-ID: <356564.rc1854760384@nixpkgs.nixlore.dev>
In-Reply-To: <356564.rc1853895492@nixpkgs.nixlore.dev>
References: <356564@nixpkgs.nixlore.dev> <356564.rc1853895492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356564#discussion_r1854760384
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/postfix.nix b/nixos/modules/services/monitoring/prometheus/exporters/postfix.nix
> @@ -88,18 +94,26 @@ in
>        RestrictAddressFamilies = [ "AF_UNIX" ];
>        SupplementaryGroups = mkIf cfg.systemd.enable [ "systemd-journal" ];
>        ExecStart = ''
> -        ${pkgs.prometheus-postfix-exporter}/bin/postfix_exporter \
> +        ${cfg.package}/bin/postfix_exporter \

Oh yeah, I forget that exists.
