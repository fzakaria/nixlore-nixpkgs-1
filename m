From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.amneziawg: init at 1.0.20240711
Date: Sat, 03 Aug 2024 00:48:03 +0000
Message-ID: <331598.rc1702421523@nixpkgs.nixlore.dev>
In-Reply-To: <331598.patch.45c4b954aff0@nixpkgs.nixlore.dev>
References: <331598@nixpkgs.nixlore.dev> <331598.patch.45c4b954aff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331598#discussion_r1702421523
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/amneziawg/default.nix b/pkgs/os-specific/linux/amneziawg/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  makeFlags = kernel.makeFlags ++ [
> +    "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +  ];
> +
> +  INSTALL_MOD_PATH = placeholder "out";
> +  installFlags = [ "DEPMOD=true" ];
> +  enableParallelBuilding = true;

nit: maybe move this before `install` so has it related to building?
