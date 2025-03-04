From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hddfancontrol: 1.5.1->2.0.1
Date: Tue, 04 Mar 2025 17:50:52 +0000
Message-ID: <387029.rc1979940820@nixpkgs.nixlore.dev>
In-Reply-To: <387029.patch.6a791193b65a@nixpkgs.nixlore.dev>
References: <387029@nixpkgs.nixlore.dev> <387029.patch.6a791193b65a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387029#discussion_r1979940820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/hddfancontrol.nix b/nixos/modules/services/hardware/hddfancontrol.nix
> @@ -62,19 +73,20 @@ in
> [...]
>          cfg.extraArgs
>        ];
>      in
>      {
>        systemd.packages = [ pkgs.hddfancontrol ];
>  
> +      hardware.sensor.hddtemp.enable = true;
> +      hardware.sensor.hddtemp.drives = cfg.disks;

```suggestion
      hardware.sensor.hddtemp = {
        enable = true;
      	drives = cfg.disks;
      };
```
