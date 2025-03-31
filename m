From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: 1.7.7 -> 2.0.0
Date: Mon, 31 Mar 2025 13:18:29 +0000
Message-ID: <354002.rc2021031543@nixpkgs.nixlore.dev>
In-Reply-To: <354002.rc1843846895@nixpkgs.nixlore.dev>
References: <354002@nixpkgs.nixlore.dev> <354002.rc1843846895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354002#discussion_r2021031543
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerdctl/package.nix b/pkgs/by-name/ne/nerdctl/package.nix
> @@ -54,7 +68,22 @@ buildGoModule rec {
> [...]
> +      "armv7l-linux"
> +
> +      "powerpc64le-linux"
> +      "riscv64-linux"
> +      "s390x-linux"
> +
> +      "x86_64-freebsd"
> +    ];

`lib.platforms.linux` is **much** broader than the linux platforms listed

```
nix-repl> legacyPackages.x86_64-linux.lib.platforms.linux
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

The change uses only platforms which the upstream project builds releases for

https://github.com/containerd/nerdctl/blob/14c10b1fb961b1040075b54948f964876ce31179/Makefile#L256-L280

Since it should mostly be interacting with `containerd` maybe `nerdctl` itself doesn't need as much restriction, but equally anyone who really wants `nerdctl` on `loongarch64-linux` or `riscv32-linux` will also be capable of doing nix overrides.

IMO platforms for the `containerd` package itself should be limited because I very much doubt it works for `microblazeel-linux`and at the very least doesn't have much confidence/support upstream.

I understand the catch-all `lib.platforms.linux` for most programs because they're using APIs which for the most part should just work (whether the nix definitions or downstream deps work or not). But these are very platform sensitive programs. We can go outside of upstream supported platforms if we're confident it should work and that loads of unwelcome bug reports aren't posted upstream but otherwise IMO we should be a bit more strict on `platform`.
