From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig_0_13: init
Date: Fri, 07 Jun 2024 00:22:17 +0000
Message-ID: <317861.rc1630440624@nixpkgs.nixlore.dev>
In-Reply-To: <317861.patch.55fcb63b2c3c@nixpkgs.nixlore.dev>
References: <317861@nixpkgs.nixlore.dev> <317861.patch.55fcb63b2c3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317861#discussion_r1630440624
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.13/default.nix b/pkgs/development/compilers/zig/0.13/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    (lib.cmakeBool "ZIG_STATIC_LLVM" true)
> +  ];
> +
> +  env.ZIG_GLOBAL_CACHE_DIR = "$TMPDIR/zig-cache";
> +
> +  doInstallCheck = true;
> +
> +  strictDeps = true;

FWIW `strictDeps = true;` breaks clang build https://github.com/NixOS/nixpkgs/issues/317055#issuecomment-2148438395
