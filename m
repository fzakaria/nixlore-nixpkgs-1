From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Wed, 25 Oct 2023 19:03:38 +0000
Message-ID: <263375.rc1372205359@nixpkgs.nixlore.dev>
In-Reply-To: <263375.patch.c250e8ee9496@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.patch.c250e8ee9496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1372205359
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/cpu-energy-meter.nix b/nixos/modules/programs/cpu-energy-meter.nix
> @@ -0,0 +1,29 @@
> [...]
> +, lib
> +, pkgs
> +, ...
> +}: {
> +  options.programs.cpu-energy-meter = with lib.options; {
> +    enable = mkEnableOption "CPU Energy Meter";
> +    package = mkPackageOption pkgs "cpu-energy-meter" { };
> +  };

```suggestion
  options.programs.cpu-energy-meter = {
    enable = lib.mkEnableOption "CPU Energy Meter";
    package = lib.mkPackageOption pkgs "cpu-energy-meter" { };
  };
```
