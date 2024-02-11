From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Sun, 11 Feb 2024 23:43:30 +0000
Message-ID: <284507.rc1485690762@nixpkgs.nixlore.dev>
In-Reply-To: <284507@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1485690762
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
> @@ -0,0 +1,37 @@
> [...]
> +    { hostPath = "/run/current-system/sw/bin/nvidia-powerd";
> +      containerPath = "/usr/bin/nvidia-powerd"; }
> +    { hostPath = "/run/current-system/sw/bin/nvidia-smi";
> +      containerPath = "/usr/bin/nvidia-smi"; }
> +    { hostPath = "${pkgs.nvidia-container-toolkit}/bin/nvidia-ctk";
> +      containerPath = "/usr/bin/nvidia-ctk"; }
> +    { hostPath = "${pkgs.glibc}/lib";
> +      containerPath = "${pkgs.glibc}/lib"; }

(not a blocker/not actionable) Not sure if indirection (`/run`) is useful here, it's the (userspace) drivers that we use indirection for, mostly. And for some of those, it's the `booted-system` rather than `current-system` that we'd need: https://github.com/NixOS/nixpkgs/issues/255070.
