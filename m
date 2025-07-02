From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.tt-kmd: init at 2.0.0
Date: Wed, 02 Jul 2025 12:50:53 +0000
Message-ID: <421385.rc2179974049@nixpkgs.nixlore.dev>
In-Reply-To: <421385.rc2179437892@nixpkgs.nixlore.dev>
References: <421385@nixpkgs.nixlore.dev> <421385.rc2179437892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421385#discussion_r2179974049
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

I'm not sure, I saw the System76 package doing the same thing:
https://github.com/NixOS/nixpkgs/blob/a19cd4ffb1f4b953a76f3ac29c6520d0b1877108/pkgs/os-specific/linux/system76/default.nix#L32
