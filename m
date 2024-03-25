From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Mon, 25 Mar 2024 09:43:17 +0000
Message-ID: <271342.rc1537310977@nixpkgs.nixlore.dev>
In-Reply-To: <271342.patch.286d741f474e@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.patch.286d741f474e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1537310977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ryzen-monitor-ng.nix b/nixos/modules/programs/ryzen-monitor-ng.nix
> @@ -0,0 +1,44 @@
> [...]
> +  config = mkIf cfg.enable {
> +      environment.systemPackages = [ cfg.package ];
> +      hardware.cpu.amd.ryzen_smu.enable = true;
> +  };
> +
> +  meta.maintainers = with lib.maintainers; [ Cryolitia phdyellow ];
> +
> +}

```suggestion
  config = mkIf cfg.enable {
    environment.systemPackages = [ cfg.package ];
    hardware.cpu.amd.ryzen_smu.enable = true;
  };

  meta.maintainers = with lib.maintainers; [ Cryolitia phdyellow ];
}
```
we use 2 spaces to intend in nix files.
