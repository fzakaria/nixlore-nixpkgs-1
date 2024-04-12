From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/samba: migrate to structural settings (RFC42)
Date: Fri, 12 Apr 2024 13:15:53 +0000
Message-ID: <302681.rc1562537634@nixpkgs.nixlore.dev>
In-Reply-To: <302681.patch.5eace9419485@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev> <302681.patch.5eace9419485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681#discussion_r1562537634
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
> @@ -241,6 +176,100 @@ in
> [...]
> +          partOf = [ "samba.target" ];
> +          wantedBy = [ "samba.target" ];
> +
> +          environment.LD_LIBRARY_PATH = config.system.nssModules.path;
> +
> +          serviceConfig = {
> +            ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +            ExecStart = "${cfg.package}/sbin/winbindd --foreground --no-process-group ${escapeShellArgs cfg.winbindd.extraArgs}";

```suggestion
            ExecStart = "${cfg.package}/sbin/winbindd --foreground --no-process-group ${lib.escapeShellArgs cfg.winbindd.extraArgs}";
```
