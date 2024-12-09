From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Mon, 09 Dec 2024 20:04:57 +0000
Message-ID: <347797.rc1876687915@nixpkgs.nixlore.dev>
In-Reply-To: <347797.rc1876299775@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.rc1876299775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r1876687915
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
> @@ -0,0 +1,543 @@
> [...]
> +        example = true;
> +        description = ''
> +          Whether to automatically setup hugepages for use with FD.io's Vector Packet Processor.
> +
> +          If any programs other than VPP use hugepages or you want to use 1GB hugepages, it's recommended
> +          to keep this `false` and set them up manually using {option}`boot.kernel.sysctl` or {option}`boot.kernelParams`.
> +        '';
> +      };

That I don't know, depends on how exactly VPP and redis use explicit hugepages. The autosetup is only here since VPP *requires* hugepages to even start up properly, and using it is significantly easier than having to add all the sysctls for a trivial deployment. More complicated setups like having 2 services that use hugepages are out of scope for this option & indicated as such in the description.
