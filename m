From: "AveryanAlex" <AveryanAlex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.amneziawg: init at 1.0.20240711
Date: Tue, 10 Sep 2024 10:21:51 +0000
Message-ID: <331598.rc1751684729@nixpkgs.nixlore.dev>
In-Reply-To: <331598.rc1748823954@nixpkgs.nixlore.dev>
References: <331598@nixpkgs.nixlore.dev> <331598.rc1748823954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331598#discussion_r1751684729
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/amneziawg/default.nix b/pkgs/os-specific/linux/amneziawg/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    "apply-patches"
> +    "module"
> +  ];
> +
> +  makeFlags =
> +    kernel.makeFlags
> +    ++ [ "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" ]
> +    ++ lib.optional (lib.versionAtLeast kernel.version "5.6") "KERNEL_SOURCE_DIR=${kernel.src}";

@nikitax44 are your issue resolved?
