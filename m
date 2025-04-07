From: "twoolie" <twoolie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/selinux: init
Date: Mon, 07 Apr 2025 06:10:07 +0000
Message-ID: <396177.rc2030513160@nixpkgs.nixlore.dev>
In-Reply-To: <396177.patch.394ec3e8b8a6@nixpkgs.nixlore.dev>
References: <396177@nixpkgs.nixlore.dev> <396177.patch.394ec3e8b8a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396177#discussion_r2030513160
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

Should this be `policies`? I imagine people will want to load multiple policies, e.g. refpolicy + mdatp's hardening policies.

Should the type be a list of paths, or an attrset of paths to more easily name the policies being loaded?

Ideally the `refpolicy` options (type, policyVersion) would be sugar over a more general policy loading system
