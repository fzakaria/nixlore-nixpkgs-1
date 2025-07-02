From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.tt-kmd: init at 2.0.0
Date: Wed, 02 Jul 2025 08:21:42 +0000
Message-ID: <421385.rc2179436307@nixpkgs.nixlore.dev>
In-Reply-To: <421385.patch.37f9f51c1071@nixpkgs.nixlore.dev>
References: <421385@nixpkgs.nixlore.dev> <421385.patch.37f9f51c1071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421385#discussion_r2179436307
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tt-kmd/default.nix b/pkgs/os-specific/linux/tt-kmd/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    install -D tenstorrent.ko $out/lib/modules/${kernel.modDirVersion}/extra/tensorrent.ko
> +    mkdir -p $out/lib/udev/rules.d
> +    cp udev-50-tenstorrent.rules $out/lib/udev/rules.d/50-tenstorrent.rules
> +  '';
> +
> +  meta = {
> +    description = "Tenstorrent Kernel Module";
> +    homepage = "https://tenstorrent.com";

Repository might be a better homepage, since this one doesn't seem to be specific to the kernel driver? Your call though.
