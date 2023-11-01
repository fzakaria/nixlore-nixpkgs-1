From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Wed, 01 Nov 2023 19:19:21 +0000
Message-ID: <263375.rc1379210210@nixpkgs.nixlore.dev>
In-Reply-To: <263375.rc1378174742@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.rc1378174742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1379210210
X-GitHub-Login: lorenzleutgeb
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

It does, but on my machine I could not verify that it is required:

```
$ sudo lsmod | grep -E "^(msr|cpuid)"
msr                    16384  0
$ cpu-energy-meter -d
[DEBUG] GenuineIntel processor found.
[DEBUG] Processor is from family 6 and uses model 0xA0650.
[DEBUG] Using /dev/cpu/0/msr for accessing MSR of socket 0.
[DEBUG] Domain Package is supported.
[DEBUG] Domain Core is supported.
[DEBUG] Domain Uncore is supported.
[DEBUG] Domain DRAM is supported.
[DEBUG] Domain PSYS is supported.
[DEBUG] Measured the following unit multipliers:   RAPL_ENERGY_UNIT=6.103516e-05J   RAPL_DRAM_ENERGY_UNIT=6.103516e-05J
[DEBUG] Not changing UID because not running as root (uid=1000 gid=100).
[DEBUG] Max power consumption of node 0 is 125.000000W.
[DEBUG] Interval time of msr probes set to 1047s, 0ns.
^C
[DEBUG] Received signal 2.
+--------------------------------------+
| CPU Energy Meter            Socket 0 |
+--------------------------------------+
Duration                  7.913466 sec
Package                 169.754578 Joule
Core                    163.473511 Joule
DRAM                     11.148376 Joule
$ sudo modprobe cpuid
$ sudo lsmod | grep -E "^(msr|cpuid)"
cpuid                  16384  0
msr                    16384  0
$ gunzip --stdout /proc/config.gz | grep -s 'CONFIG_X86_CPUID'
CONFIG_X86_CPUID=m
```

@PhilippWendler is loading `cpuid` stricly required? Can you comment in which cases it is required?
