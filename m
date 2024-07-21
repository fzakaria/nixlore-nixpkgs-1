From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: add x32 subarchitecture for x86_64-linux
Date: Sun, 21 Jul 2024 05:33:36 +0000
Message-ID: <328767.rc1685645770@nixpkgs.nixlore.dev>
In-Reply-To: <328767.patch.b62a08e3c1ce@nixpkgs.nixlore.dev>
References: <328767@nixpkgs.nixlore.dev> <328767.patch.b62a08e3c1ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328767#discussion_r1685645770
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/misc.nix b/nixos/modules/security/misc.nix
> @@ -136,5 +147,9 @@ with lib;
>      (mkIf (config.security.virtualisation.flushL1DataCache != null) {
>        boot.kernelParams = [ "kvm-intel.vmentry_l1d_flush=${config.security.virtualisation.flushL1DataCache}" ];
>      })
> +
> +    (mkIf (!config.security.enableX32Abi) {
> +      boot.kernelParams = [ "syscall.x32=n" ];

Where did you find syscall.x32=n kernel param?

for comparison 32-bit ABI is handled by ia32_emulation= at https://docs.kernel.org/admin-guide/kernel-parameters.html

Glancing at the https://github.com/torvalds/linux/blob/master/arch/x86/entry/common.c I don't see an x32 equivalent.
