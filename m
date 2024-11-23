From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Sat, 23 Nov 2024 08:03:04 +0000
Message-ID: <331011.rc1855145978@nixpkgs.nixlore.dev>
In-Reply-To: <331011.patch.2ca29c56efb8@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.patch.2ca29c56efb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1855145978
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/bintools.nix b/pkgs/development/compilers/zig/bintools.nix
> @@ -0,0 +1,34 @@
> [...]
> +      inherit targetPrefix;
> +    };
> +
> +    inherit zig;
> +  }
> +  ''
> +    mkdir -p $out/bin
> +    for tool in ar objcopy; do

```suggestion
    for tool in ar objcopy ranlib; do
```

Those are the only 3 bintools available as zig subcommands though, so some packages fail to build with zigStdenv because they rely on other tools like `strip`.
