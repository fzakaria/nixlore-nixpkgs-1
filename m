From: "PhilippWendler" <PhilippWendler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Thu, 02 Nov 2023 07:06:46 +0000
Message-ID: <263375.rc1379672811@nixpkgs.nixlore.dev>
In-Reply-To: <263375.rc1378174742@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.rc1378174742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1379672811
X-GitHub-Login: PhilippWendler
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

Good question! I think I kept this requirement from the code base from Intel on which cpu-energy-meter was originally based. I don't even know exactly what the cpuid module does. [`cpuid(4)`](https://man7.org/linux/man-pages/man4/cpuid.4.html) says it provides `/dev/cpu/*/cpuid`, but we do not use this, we execute the `cpuid` instruction. So as long as there is no implicit requirement somewhere hidden (which I don't think there is), the module should not be necessary.

I will update our readme accordingly.
