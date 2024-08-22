From: "AveryanAlex" <AveryanAlex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.amneziawg: init at 1.0.20240711
Date: Thu, 22 Aug 2024 10:41:46 +0000
Message-ID: <331598.rc1726815995@nixpkgs.nixlore.dev>
In-Reply-To: <331598.rc1726741389@nixpkgs.nixlore.dev>
References: <331598@nixpkgs.nixlore.dev> <331598.rc1726741389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331598#discussion_r1726815995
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
> +    ++ lib.optional (lib.versionAtLeast kernel.version "5.6") "KERNEL_SOURCE_DIR=${kernel.src}"
> +    ++ [ "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" ];

Thanks, options are order independent. Also, can you please help with understanding nixpkgs conventions?
When it is advised to use `refs/tags/v{version}`, and when just `v{version}`? Was it worth combining all the PR about amneziawg into one?
