From: "RCoeurjoly" <RCoeurjoly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librandombytes: init at 20240318
Date: Tue, 25 Jun 2024 14:43:42 +0000
Message-ID: <317781.rc1652971592@nixpkgs.nixlore.dev>
In-Reply-To: <317781.rc1647823310@nixpkgs.nixlore.dev>
References: <317781@nixpkgs.nixlore.dev> <317781.rc1647823310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317781#discussion_r1652971592
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librandombytes/package.nix b/pkgs/by-name/li/librandombytes/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      # powerpc-linux (32 bits) is supported by upstream project but not by nix
> +      "powerpc64-linux"
> +      "powerpc64le-linux"
> +      "riscv32-linux"
> +      "riscv64-linux"
> +      "s390x-linux"
> +      # Upstream package supports sparc, but nix does not
> +    ] ++ lib.platforms.darwin; # Work on MacOS X mentioned: https://randombytes.cr.yp.to/download.html

The upstream project specifically mentions support for these platforms, and there is platform specific code with assembly for example.
On the other hand, it is true that maybe the upstream authors are conservative about the number of supported platforms, so putting lib.platforms.unix would discover some platforms that are not explicitly mentions but that actually work.
Looking into the unix list, we see cygwin and upstream does not mention anywhere support for this platform.
How about instead lib.platforms.linux ++ lib.platforms.darwin, and then setting badPlatforms with the explicitly unsupported platforms?
