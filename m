From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/selinux: init
Date: Mon, 23 Jun 2025 02:26:14 +0000
Message-ID: <396177.rc2160611284@nixpkgs.nixlore.dev>
In-Reply-To: <396177.rc2160412104@nixpkgs.nixlore.dev>
References: <396177@nixpkgs.nixlore.dev> <396177.rc2160412104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396177#discussion_r2160611284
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

Removed
