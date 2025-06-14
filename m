From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add PAM support to SLURM
Date: Sat, 14 Jun 2025 21:28:25 +0000
Message-ID: <384285.rc2147340339@nixpkgs.nixlore.dev>
In-Reply-To: <384285.patch.72ec3724b529@nixpkgs.nixlore.dev>
References: <384285@nixpkgs.nixlore.dev> <384285.patch.72ec3724b529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384285#discussion_r2147340339
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -781,6 +898,19 @@ let
>                  control = "sufficient";
>                  modulePath = "${config.systemd.package}/lib/security/pam_systemd_home.so";
>                }
> +              {
> +                name = "slurm";
> +                enable = config.security.pam.services."${name}".slurm.enable;

```suggestion
                enable = cfg.slurm.enable;
```
