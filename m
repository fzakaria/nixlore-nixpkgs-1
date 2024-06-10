From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_kminion:_2.2.7_=E2=86=92_2.2.13,_init_module?=
Date: Mon, 10 Jun 2024 13:34:41 +0000
Message-ID: <318792.rc1633264080@nixpkgs.nixlore.dev>
In-Reply-To: <318792.patch.8373b658567f@nixpkgs.nixlore.dev>
References: <318792@nixpkgs.nixlore.dev> <318792.patch.8373b658567f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318792#discussion_r1633264080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/kafka.nix b/nixos/modules/services/monitoring/prometheus/exporters/kafka.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +  serviceOpts = mkMerge ([{
> +    serviceConfig = {
> +      ExecStart = ''
> +        ${cfg.package}/bin/kminion
> +      '';
> +      EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +      RestartSec = "3s";

I think we should keep the default 5s or is there a strong reason?
