From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/samba: migrate to structural settings (RFC42)
Date: Thu, 06 Jun 2024 14:18:28 +0000
Message-ID: <302681.rc1629646593@nixpkgs.nixlore.dev>
In-Reply-To: <302681.patch.5eace9419485@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev> <302681.patch.5eace9419485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681#discussion_r1629646593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
> @@ -191,6 +176,100 @@ in
> [...]
> +
> +          environment.LD_LIBRARY_PATH = config.system.nssModules.path;
> +
> +          serviceConfig = {
> +            ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +            ExecStart = "${cfg.package}/sbin/nmbd --foreground --no-process-group ${lib.escapeShellArgs cfg.nmbd.extraArgs}";
> +            LimitCORE = "infinity";
> +            PIDFile = "/run/nmbd.pid";

```suggestion
            PIDFile = "/run/samba/nmbd.pid";
```
We should also try to add some hardening
