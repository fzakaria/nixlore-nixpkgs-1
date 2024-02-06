From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetragon: init at 0.11.0
Date: Tue, 06 Feb 2024 07:11:47 +0000
Message-ID: <286147.rc1479309794@nixpkgs.nixlore.dev>
In-Reply-To: <286147.patch.507aa326d57a@nixpkgs.nixlore.dev>
References: <286147@nixpkgs.nixlore.dev> <286147.patch.507aa326d57a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286147#discussion_r1479309794
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetragon/package.nix b/pkgs/by-name/te/tetragon/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    runHook preBuild
> +    export HOME=$TMP
> +    export LOCAL_CLANG=1
> +    export LOCAL_CLANG_FORMAT=1
> +    make tetragon
> +    make tetragon-operator
> +    make tetra
> +    NIX_CFLAGS_COMPILE="-fno-stack-protector -Qunused-arguments" make tetragon-bpf

I think this should be at the root of the attribute set, as such:

`env.NIX_CFLAGS_COMPILE = "-fno-stack-protector -Qunused-arguments";`
