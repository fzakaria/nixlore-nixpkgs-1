From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Sun, 23 Nov 2025 20:03:40 +0000
Message-ID: <345652.rc2554292454@nixpkgs.nixlore.dev>
In-Reply-To: <345652.patch.fd8063113788@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev> <345652.patch.fd8063113788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#discussion_r2554292454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/omada.nix b/nixos/modules/services/networking/omada.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +      preStart = ''
> +        mkdir -p ${cfg.dataDir}/{data,logs,properties,work}
> +      '';
> +
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/omada start";
> +        ExecStop = "${cfg.package}/bin/omada stop";

```suggestion
        ExecStart = "${lib.getExe cfg.package} start";
        ExecStop = "${lib.getExe cfg.package} stop";
```
