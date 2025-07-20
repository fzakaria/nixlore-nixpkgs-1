From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Sun, 20 Jul 2025 16:52:45 +0000
Message-ID: <420888.rc2217885752@nixpkgs.nixlore.dev>
In-Reply-To: <420888.rc2217871118@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev> <420888.rc2217871118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#discussion_r2217885752
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 udev/80-m1n1.rules -t $out/lib/udev/rules.d/
> +    install -Dm644 build/m1n1.{bin,macho} -t $out/lib/m1n1/

It seems macho is used for older versions of MacOS though:

https://asahilinux.org/docs/sw/m1n1-user-guide/#installation

> To install on an OS container based on macOS <12.1, use `m1n1.macho`:
>
> ```shell
> kmutil configure-boot -c m1n1.macho -v <path to your OS volume>
> ```
So I think it's okay to remove it.
