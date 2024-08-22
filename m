From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.amneziawg: init at 1.0.20240711
Date: Thu, 22 Aug 2024 09:54:21 +0000
Message-ID: <331598.rc1726741389@nixpkgs.nixlore.dev>
In-Reply-To: <331598.patch.45c4b954aff0@nixpkgs.nixlore.dev>
References: <331598@nixpkgs.nixlore.dev> <331598.patch.45c4b954aff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331598#discussion_r1726741389
X-GitHub-Login: SuperSandro2000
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

Are those really ordering dependent? If not please move the optional to the end.
