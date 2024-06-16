From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/hardware/undervolt: Fix several issues
Date: Sun, 16 Jun 2024 15:20:45 +0000
Message-ID: <320288.rc1641904191@nixpkgs.nixlore.dev>
In-Reply-To: <320288.patch.a9507243728e@nixpkgs.nixlore.dev>
References: <320288@nixpkgs.nixlore.dev> <320288.patch.a9507243728e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320288#discussion_r1641904191
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
> @@ -165,7 +177,7 @@ in
>  
>      environment.systemPackages = [ cfg.package ];
>  
> -    systemd.services.undervolt = {
> +    systemd.services.undervolt = mkIf hasCliArgs {

```suggestion
    systemd.services.undervolt = mkIf (cliArgs != [ ]) {
```
