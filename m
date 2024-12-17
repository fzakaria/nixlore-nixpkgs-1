From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-vm-tools: Fix PAM
Date: Tue, 17 Dec 2024 16:49:31 +0000
Message-ID: <365854.rc1888874465@nixpkgs.nixlore.dev>
In-Reply-To: <365854.rc1888811118@nixpkgs.nixlore.dev>
References: <365854@nixpkgs.nixlore.dev> <365854.rc1888811118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365854#discussion_r1888874465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
> @@ -59,6 +59,26 @@ in
>  
>      environment.systemPackages = [ cfg.package ];
>  
> +    security.pam.services.vmtoolsd = {
> +      text = ''
> +        # Account management.
> +        account required ${pkgs.pam}/lib/security/pam_unix.so

We definitely should not use pkgs.pam here but config.security.pam.package like https://github.com/NixOS/nixpkgs/blob/e6914ee14cc9ef2221e9ac323c59cab1ae029684/nixos/modules/security/pam.nix#L672
