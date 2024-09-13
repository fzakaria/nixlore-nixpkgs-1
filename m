From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Fri, 13 Sep 2024 14:58:03 +0000
Message-ID: <341596.rc1759024961@nixpkgs.nixlore.dev>
In-Reply-To: <341596.rc1758990165@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev> <341596.rc1758990165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#discussion_r1759024961
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -206,6 +206,7 @@ let
>          (builtins.filter (kPkgs: (builtins.tryEval kPkgs).success && kPkgs ? kernel && kPkgs.kernel.pname == "linux" && kernelCompatible kPkgs.kernel))
>          (builtins.sort (a: b: (lib.versionOlder a.kernel.version b.kernel.version)))
>          lib.last
> +        (lib.warn "zfs.latestCompatibleLinuxPackages is deprecated and will be removed prior to 25.05. If using the stable LTS kernel is not possible then you should explicitly pin a specific kernel release. For example, `boot.kernelPackages = pkgs.linuxPackages_6_6`.")

Latest LTS is usually the default, so for people who can use that they don't need to specify kernel at all. I'll update the wording.
