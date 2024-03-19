From: "biggaeh" <biggaeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: guest additions resize & clipboard fixes
Date: Tue, 19 Mar 2024 15:36:13 +0000
Message-ID: <290122.rc1530629001@nixpkgs.nixlore.dev>
In-Reply-To: <290122.rc1530116364@nixpkgs.nixlore.dev>
References: <290122@nixpkgs.nixlore.dev> <290122.rc1530116364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290122#discussion_r1530629001
X-GitHub-Login: biggaeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
> @@ -27,6 +49,33 @@ in
> [...]
>      };
> +
> +    conditionVirtualization = mkOption {
> +      default = "oracle";
> +      type = types.str;
> +      description = lib.mdDoc ''
> +        The virtualized environment in which the guest additions should be started.
> +        E.g., "oracle" or "kvm"

I use a security focused, commercial system with Virtualbox as hypervisor on top of a custom Linux. Inside the VM 'systemd-detect-virt' returns: kvm. Maybe the revival of a very old systemd-bug? Anyway, the VBguest-service won't start with ConditionVirtualization="oracle". Being able to change the ConditionVirtualization-parameter would help me here.

off topic: I could not reproduce the detection error with a regular VB7 on Linux. Systemd detects "oracle" with all  paravirtualization interfaces in VB: kvm, hyper-v, minimal...
