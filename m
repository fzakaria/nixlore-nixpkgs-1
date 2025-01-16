From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/realmd: init
Date: Thu, 16 Jan 2025 09:39:16 +0000
Message-ID: <372318.rc1918132480@nixpkgs.nixlore.dev>
In-Reply-To: <372318.patch.04e79697fa77@nixpkgs.nixlore.dev>
References: <372318@nixpkgs.nixlore.dev> <372318.patch.04e79697fa77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372318#discussion_r1918132480
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/realmd.nix b/nixos/modules/services/misc/realmd.nix
> @@ -0,0 +1,42 @@
> [...]
> +let
> +  inherit (lib) mkEnableOption mkIf;
> +  cfg = config.services.realmd;
> +in
> +{
> +  options.services.realmd = {
> +    enable = mkEnableOption "realmd service for managing system enrollment in Active Directory domains";
> +  };

```suggestion
    enable = mkEnableOption "realmd service for managing system enrollment in Active Directory domains";
    
    package = mkPackageOption pkgs "realmd" { };
  };
```
Also `inherit` `mkPackageOption` at the top of the file.
