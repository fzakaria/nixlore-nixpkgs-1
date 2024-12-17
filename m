From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-vm-tools: Fix PAM
Date: Tue, 17 Dec 2024 16:11:27 +0000
Message-ID: <365854.rc1888811118@nixpkgs.nixlore.dev>
In-Reply-To: <365854.patch.821ccf64d568@nixpkgs.nixlore.dev>
References: <365854@nixpkgs.nixlore.dev> <365854.patch.821ccf64d568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365854#discussion_r1888811118
X-GitHub-Login: kjeremy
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

In looking at other usages of `security.pam.services` in the tree we shouldn't have to pass `pkgs.pam` around. I think we might be missing something but I'm not familiar with pam.
