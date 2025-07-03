From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.tt-kmd: init at 2.0.0
Date: Thu, 03 Jul 2025 03:36:20 +0000
Message-ID: <421385.rc2181568159@nixpkgs.nixlore.dev>
In-Reply-To: <421385.rc2179437892@nixpkgs.nixlore.dev>
References: <421385@nixpkgs.nixlore.dev> <421385.rc2179437892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421385#discussion_r2181568159
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tt-kmd/default.nix b/pkgs/os-specific/linux/tt-kmd/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  nativeBuildInputs = kernel.moduleBuildDependencies;
> +
> +  buildFlags = [
> +    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +  ];
> +
> +  installPhase = ''
> +    install -D tenstorrent.ko $out/lib/modules/${kernel.modDirVersion}/extra/tensorrent.ko

Tried `modules_install`, not sure if `result/lib/modules/6.12.35/updates/tenstorrent.ko.xz` is the right path.
