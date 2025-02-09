From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: use the non-alias path for dovecot exporter
Date: Sun, 09 Feb 2025 15:33:09 +0000
Message-ID: <380619.rc1948133919@nixpkgs.nixlore.dev>
In-Reply-To: <380619.patch.bb6f723f338b@nixpkgs.nixlore.dev>
References: <380619@nixpkgs.nixlore.dev> <380619.patch.bb6f723f338b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380619#discussion_r1948133919
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/dovecot.nix b/nixos/modules/services/monitoring/prometheus/exporters/dovecot.nix
> @@ -89,7 +89,7 @@ in
>      serviceConfig = {
>        DynamicUser = false;
>        ExecStart = ''
> -        ${pkgs.prometheus-dovecot-exporter}/bin/dovecot_exporter \
> +        ${pkgs.dovecot_exporter}/bin/dovecot_exporter \

```suggestion
        ${lib.getExe pkgs.dovecot_exporter} \
```
