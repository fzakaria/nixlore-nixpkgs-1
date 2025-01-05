From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.librem-ec-acpi: init
Date: Sun, 05 Jan 2025 22:08:39 +0000
Message-ID: <352070.rc1903348427@nixpkgs.nixlore.dev>
In-Reply-To: <352070.patch.7350882f54f3@nixpkgs.nixlore.dev>
References: <352070@nixpkgs.nixlore.dev> <352070.patch.7350882f54f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352070#discussion_r1903348427
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/purism/librem-ec-acpi/default.nix b/pkgs/os-specific/linux/purism/librem-ec-acpi/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  hardeningDisable = [ "pic" ];
> +
> +  KERNEL_DIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
> +  INSTALL_MOD_PATH = placeholder "out";
> +
> +  nativeBuildInputs = kernel.moduleBuildDependencies;
> +
> +  buildFlags = [ "all" ];

Nit: this seems unnecessary, as `all` is the default build target already.
