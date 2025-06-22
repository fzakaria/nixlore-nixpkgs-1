From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/selinux: init
Date: Sun, 22 Jun 2025 17:28:52 +0000
Message-ID: <396177.rc2160412104@nixpkgs.nixlore.dev>
In-Reply-To: <396177.patch.394ec3e8b8a6@nixpkgs.nixlore.dev>
References: <396177@nixpkgs.nixlore.dev> <396177.patch.394ec3e8b8a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396177#discussion_r2160412104
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/selinux.nix b/nixos/modules/security/selinux.nix
> @@ -0,0 +1,119 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    boot = {
> +      kernelPatches = [
> +        {
> +          name = "selinux";
> +          extraStructuredConfig = with lib.kernel; {
> +            SECURITY_SELINUX = yes;
> +            SECURITY_SELINUX_BOOTPARAM = yes;

Hi,
You can also see that, by default, the [x86_64_defconfig](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/arch/x86/configs/x86_64_defconfig?h=v6.16-rc2#n265) file from the kernel tree does indeed configures these options by default. As from what I saw in the [NixOS default configuration flags](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/common-config.nix), it does not modify this behavior, so putting these options in kernelPatches might not be necessary !
Cheers,
