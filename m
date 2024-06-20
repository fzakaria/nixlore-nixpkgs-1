From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librandombytes: init at 20240318
Date: Thu, 20 Jun 2024 16:10:02 +0000
Message-ID: <317781.rc1647823310@nixpkgs.nixlore.dev>
In-Reply-To: <317781.patch.2bc864f50e5b@nixpkgs.nixlore.dev>
References: <317781@nixpkgs.nixlore.dev> <317781.patch.2bc864f50e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317781#discussion_r1647823310
X-GitHub-Login: Janik-Haag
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

I like the enthusiasm, but it should be simple enough to just do:

```suggestion
    platforms = lib.platforms.unix;
```

and call it a day, this also makes sure that we didn't miss any platform.
