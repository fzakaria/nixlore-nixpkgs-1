From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/amdvlk: init module
Date: Mon, 10 Jun 2024 14:02:23 +0000
Message-ID: <318175.rc1633309754@nixpkgs.nixlore.dev>
In-Reply-To: <318175.rc1633272376@nixpkgs.nixlore.dev>
References: <318175@nixpkgs.nixlore.dev> <318175.rc1633272376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318175#discussion_r1633309754
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdvlk.nix b/nixos/modules/services/hardware/amdvlk.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +    supportExperimental.enable = lib.mkEnableOption "Experimental features support";
> +
> +    support32Bit.enable = lib.mkEnableOption "32-bit driver support";
> +    support32Bit.package = lib.mkPackageOption pkgs.driversi686Linux "amdvlk" { };
> +
> +    settings = lib.mkOption {
> +      type = lib.types.attrs;

Sometimes, the values may contain a string, in particular for `GpuProfilerConfig.LogDirectory` it would be a directory path. See https://github.com/GPUOpen-Drivers/AMDVLK?tab=readme-ov-file#pal-gpuprofiler-layer

Also, should this be in release notes?
