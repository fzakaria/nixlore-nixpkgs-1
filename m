From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] freebsd: various improvements and new packages
Date: Mon, 27 May 2024 20:04:48 +0000
Message-ID: <315176.rc1616361158@nixpkgs.nixlore.dev>
In-Reply-To: <315176.patch.41c2bba81ec7@nixpkgs.nixlore.dev>
References: <315176@nixpkgs.nixlore.dev> <315176.patch.41c2bba81ec7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315176#discussion_r1616361158
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/ldd.nix b/pkgs/os-specific/bsd/freebsd/pkgs/ldd.nix
> @@ -0,0 +1,21 @@
> [...]
> +  buildInputs = [ libelf ];
> +
> +  env = {
> +    NIX_CFLAGS_COMPILE = "-D_RTLD_PATH=${lib.getLib stdenv.cc.libc}/libexec/ld-elf.so.1";
> +  };
> +
> +  meta.platforms = lib.platforms.freebsd;
> +})

I think the parens are unnedeed?
