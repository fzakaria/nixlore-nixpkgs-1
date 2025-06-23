From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/selinux: init
Date: Mon, 23 Jun 2025 03:28:22 +0000
Message-ID: <396177.rc2160650975@nixpkgs.nixlore.dev>
In-Reply-To: <396177.rc2160412104@nixpkgs.nixlore.dev>
References: <396177@nixpkgs.nixlore.dev> <396177.rc2160412104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396177#discussion_r2160650975
X-GitHub-Login: RossComputerGuy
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

Ok, turns out `CONFIG_SECURITY_SELINUX` was needed for the tests to pass weirdly.
