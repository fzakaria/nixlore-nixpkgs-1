From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/upower: fix service not auto-starting
Date: Sun, 01 Mar 2026 02:14:41 +0000
Message-ID: <420045.rc2868218428@nixpkgs.nixlore.dev>
In-Reply-To: <420045.patch.15fe436b5752@nixpkgs.nixlore.dev>
References: <420045@nixpkgs.nixlore.dev> <420045.patch.15fe436b5752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420045#discussion_r2868218428
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/upower.nix b/nixos/modules/services/hardware/upower.nix
> @@ -247,6 +247,8 @@ in
>  
>      systemd.packages = [ cfg.package ];
>  
> +    systemd.services.upower.wantedBy = [ "graphical.target" ];

```suggestion
    systemd.services.upower.wantedBy = [ "default.target" ];
```
in case it is used headless for any reason
