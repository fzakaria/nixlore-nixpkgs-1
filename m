From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autobrr: init at 1.57.0
Date: Mon, 06 Jan 2025 10:04:02 +0000
Message-ID: <287593.rc1903952163@nixpkgs.nixlore.dev>
In-Reply-To: <287593.patch.445d7f2f8252@nixpkgs.nixlore.dev>
References: <287593@nixpkgs.nixlore.dev> <287593.patch.445d7f2f8252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287593#discussion_r1903952163
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    maintainers = with lib.maintainers; [ av-gal ];
> +    mainProgram = "autobrr";
> +    platforms = with lib.platforms; [
> +      darwin
> +      freebsd
> +      linux
> +      windows
> +    ];

Trying to build the package fails this way:
eval log
```console
error: Package ‘autobrr-1.56.1’ in /nix/store/4vpb2ky00pl6l7kz5wmhnh0bcpms786a-source/pkgs/by-name/au/autobrr/package.nix:80 is not available on the requested hostPlatform:
  hostPlatform.config = "x86_64-unknown-linux-gnu"
  package.meta.platforms = [
    [
      "x86_64-darwin"
      "i686-darwin"
      "aarch64-darwin"
      "armv7a-darwin"
    ]
    [
      "i686-freebsd"
      "x86_64-freebsd"
      "aarch64-freebsd"
    ]
    [
      "aarch64-linux"
      "armv5tel-linux"
      "armv6l-linux"
      "armv7a-linux"
      "armv7l-linux"
      "i686-linux"
      "loongarch64-linux"
      "m68k-linux"
      "microblaze-linux"
      "microblazeel-linux"
      "mips-linux"
      "mips64-linux"
      "mips64el-linux"
      "mipsel-linux"
      "powerpc64-linux"
      "powerpc64le-linux"
      "riscv32-linux"
      "riscv64-linux"
      "s390-linux"
      "s390x-linux"
      "x86_64-linux"
    ]
    [
      "i686-cygwin"
      "x86_64-cygwin"
      "aarch64-windows"
      "x86_64-windows"
      "i686-windows"
    ]
  ]
```
Because for example `lib.platforms.linux` is already a list (`[ "x86_64-linux" "aarch64-linux" ... ]`), you need to concatenate these lists
```suggestion
    platforms = with lib.platforms; darwin ++ freebsd ++ linux ++ windows;
```
