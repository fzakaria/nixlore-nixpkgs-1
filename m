From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: init at 0.7.1
Date: Tue, 21 May 2024 12:41:52 +0000
Message-ID: <311593.rc1608260794@nixpkgs.nixlore.dev>
In-Reply-To: <311593.rc1605763425@nixpkgs.nixlore.dev>
References: <311593@nixpkgs.nixlore.dev> <311593.rc1605763425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311593#discussion_r1608260794
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +  meta = with lib; {
> +    description = "A Quickshare client in Rust";
> +    homepage = "https://github.com/Martichou/rquickshare";
> +    changelog = "https://github.com/Martichou/rquickshare/blob/master/CHANGELOG.md#071-2024-05-01"; # edit anker with each release
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ hannesgith ];
> +    mainProgram = "rquickshare";
> +    platforms = platforms.linux;

The hardcoded string is not preferred, but you are using a x86_64(amd64) binary which apparently won't work on other architectures. And

```
nix-repl> lib.platforms.linux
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
```
