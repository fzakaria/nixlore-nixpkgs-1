From: "twoolie" <twoolie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/selinux: init
Date: Thu, 10 Apr 2025 13:11:56 +0000
Message-ID: <396177.rc2037348432@nixpkgs.nixlore.dev>
In-Reply-To: <396177.rc2030513160@nixpkgs.nixlore.dev>
References: <396177@nixpkgs.nixlore.dev> <396177.rc2030513160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396177#discussion_r2037348432
X-GitHub-Login: twoolie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/selinux.nix b/nixos/modules/security/selinux.nix
> @@ -0,0 +1,106 @@
> [...]
> +{
> +  meta.maintainers = with lib.maintainers; [
> +    RossComputerGuy
> +  ];
> +
> +  options.security.selinux = {
> +    enable = lib.mkEnableOption "SELinux";
> +    policy = lib.mkOption {

>Afaik, no. SELINUXTYPE can only load 1 policy which gets pulled in via this option.

The `type` option is fed to `SELINUXTYPE`, this option is for policy packages. Afaik this should be able to take multiple policy package paths.
