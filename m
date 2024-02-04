From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetragon: init at 0.11.0
Date: Sun, 04 Feb 2024 03:34:47 +0000
Message-ID: <286147.rc1477170720@nixpkgs.nixlore.dev>
In-Reply-To: <286147.patch.507aa326d57a@nixpkgs.nixlore.dev>
References: <286147@nixpkgs.nixlore.dev> <286147.patch.507aa326d57a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286147#discussion_r1477170720
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetragon/package.nix b/pkgs/by-name/te/tetragon/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    export HOME=$TMP
> +    export LOCAL_CLANG=1
> +    export LOCAL_CLANG_FORMAT=1
> +    make tetragon
> +    make tetragon-operator
> +    make tetra
> +    NIX_CFLAGS_COMPILE="-fno-stack-protector -Qunused-arguments" make tetragon-bpf
> +  '';

runHook postBuild
