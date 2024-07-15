From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib25519: init at 20240321
Date: Mon, 15 Jul 2024 15:31:12 +0000
Message-ID: <319618.rc1678020749@nixpkgs.nixlore.dev>
In-Reply-To: <319618.patch.76653abe47ea@nixpkgs.nixlore.dev>
References: <319618@nixpkgs.nixlore.dev> <319618.patch.76653abe47ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319618#discussion_r1678020749
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lib25519/package.nix b/pkgs/by-name/li/lib25519/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +      # powerpc-linux (32 bits) is supported by upstream project but not by nix
> +      "powerpc64-linux"
> +      "powerpc64le-linux"
> +      "riscv32-linux"
> +      "riscv64-linux"
> +      "s390x-linux"
> +      # Upstream package supports sparc, but nix does not
> +    ] ++ lib.platforms.darwin; # Work on MacOS X mentioned: https://randombytes.cr.yp.to/download.html

```suggestion
    inherit (librandombytes.meta) platforms;
```
