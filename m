From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium-next: init at 0.90.4
Date: Mon, 21 Oct 2024 14:49:20 +0000
Message-ID: <348144.rc1808976504@nixpkgs.nixlore.dev>
In-Reply-To: <348144.patch.25e3c4437b79@nixpkgs.nixlore.dev>
References: <348144@nixpkgs.nixlore.dev> <348144.patch.25e3c4437b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348144#discussion_r1808976504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/trilium.nix b/nixos/modules/services/web-apps/trilium.nix
> @@ -117,7 +119,7 @@ in
>        wantedBy = [ "multi-user.target" ];
>        environment.TRILIUM_DATA_DIR = cfg.dataDir;
>        serviceConfig = {
> -        ExecStart = "${pkgs.trilium-server}/bin/trilium-server";
> +        ExecStart = "${cfg.package}/bin/trilium-server";

```suggestion
        ExecStart = lib.getExe cfg.package;
```
