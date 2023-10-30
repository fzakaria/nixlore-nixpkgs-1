From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazymc: init at 0.2.10
Date: Mon, 30 Oct 2023 22:00:32 +0000
Message-ID: <263005.rc1376845909@nixpkgs.nixlore.dev>
In-Reply-To: <263005.rc1376266754@nixpkgs.nixlore.dev>
References: <263005@nixpkgs.nixlore.dev> <263005.rc1376266754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263005#discussion_r1376845909
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazymc/package.nix b/pkgs/by-name/la/lazymc/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "Remote wake-up daemon for minecraft servers";
> +    homepage = "https://github.com/timvisee/lazymc";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ h7x4 dandellion ];
> +    platforms = platforms.unix;

Your understanding is correct, exa does not have platforms set and this is what it gets set to:

```
nix-repl> exa.meta.platforms
[ "x86_64-darwin" "i686-darwin" "aarch64-darwin" "i686-freebsd13" "x86_64-freebsd13" "x86_64-solaris" "aarch64-linux" "armv7l-linux" "i686-linux" "mipsel-linux" "mips64el-linux" "powerpc64-linux" "powerpc64le-linux" "riscv64-linux" "s390x-linux" "x86_64-linux" "aarch64-netbsd" "armv7l-netbsd" "i686-netbsd" "powerpc-netbsd" "x86_64-netbsd" "i686-openbsd" "x86_64-openbsd" "i686-windows" "x86_64-windows" "armv7a-darwin" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "m68k-linux" "riscv32-linux" "armv6l-netbsd" "x86_64-redox" "wasm32-wasi" ]
```
