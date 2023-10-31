From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Tue, 31 Oct 2023 21:17:30 +0000
Message-ID: <263375.rc1378174742@nixpkgs.nixlore.dev>
In-Reply-To: <263375.patch.c250e8ee9496@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.patch.c250e8ee9496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1378174742
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/cpu-energy-meter.nix b/nixos/modules/programs/cpu-energy-meter.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  config =
> +    let
> +      cfg = config.programs.cpu-energy-meter;
> +    in
> +    lib.mkIf cfg.enable {
> +      hardware.cpu.x86.msr.enable = true;
> +

```suggestion
      boot.kernelModules = [ "cpuid" ];
```
The [readme](https://github.com/sosy-lab/cpu-energy-meter) suggests that cpuid should be loaded I believe.
