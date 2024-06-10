From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-alloy: add NixOS module
Date: Mon, 10 Jun 2024 10:21:34 +0000
Message-ID: <318306.rc1633012781@nixpkgs.nixlore.dev>
In-Reply-To: <318306.rc1632923436@nixpkgs.nixlore.dev>
References: <318306@nixpkgs.nixlore.dev> <318306.rc1632923436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318306#discussion_r1633012781
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana-alloy.nix b/nixos/modules/services/monitoring/grafana-alloy.nix
> @@ -0,0 +1,80 @@
> [...]
> +      serviceConfig = {
> +        Restart = "always";
> +        DynamicUser = true;
> +        RestartSec = 2;
> +        SupplementaryGroups = [
> +          # allow to read the systemd journal for loki log forwarding
> +          "systemd-journal"
> +        ];

Doesn't this only apply to other distros, which use the `adm` group to provide access to `/var/log`?

As I understood it, grafana-alloy does dlopen libsystemd to then communicate with systemd-journald, rather than accessing these files directly.

Though I also see some tmpfile rules granting `adm` access to these files directly:

```
/etc/tmpfiles.d/systemd.conf:a+ /run/log/journal    - - - - d:group::r-x,d:group:adm:r-x,d:group:wheel:r-x,group::r-x,group:adm:r-x,group:wheel:r-x
/etc/tmpfiles.d/systemd.conf:A+ /run/log/journal/%m - - - - d:group:adm:r-x,d:group:wheel:r-x,group:adm:r-X,group:wheel:r-X
/etc/tmpfiles.d/systemd.conf:a+ /var/log/journal    - - - - d:group::r-x,d:group:adm:r-x,d:group:wheel:r-x,group::r-x,group:adm:r-x,group:wheel:r-x
/etc/tmpfiles.d/systemd.conf:a+ /var/log/journal/%m - - - - d:group:adm:r-x,d:group:wheel:r-x,group:adm:r-x,group:wheel:r-x
/etc/tmpfiles.d/systemd.conf:a+ /var/log/journal/%m/system.journal - - - - group:adm:r--,group:wheel:r--
```

(cc @arianvp)
