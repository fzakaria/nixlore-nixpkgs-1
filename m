From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: guest additions resize & clipboard fixes
Date: Tue, 19 Mar 2024 14:08:20 +0000
Message-ID: <290122.rc1530446527@nixpkgs.nixlore.dev>
In-Reply-To: <290122.rc1530116364@nixpkgs.nixlore.dev>
References: <290122@nixpkgs.nixlore.dev> <290122.rc1530116364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290122#discussion_r1530446527
X-GitHub-Login: blitz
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

I'm also not sure why you would want to use this with KVM or Qemu I suppose.
