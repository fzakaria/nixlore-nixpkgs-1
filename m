From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add zstd compression support for llvm 15 and above
Date: Fri, 01 Nov 2024 11:18:21 +0000
Message-ID: <274166.rc1825712686@nixpkgs.nixlore.dev>
In-Reply-To: <274166.rc1426759200@nixpkgs.nixlore.dev>
References: <274166@nixpkgs.nixlore.dev> <274166.rc1426759200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274166#discussion_r1825712686
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/git/llvm/default.nix b/pkgs/development/compilers/llvm/git/llvm/default.nix
> @@ -17,6 +17,7 @@
>  , version
>  , release_version
>  , zlib
> +, enableZstd ? true zstd

Also, dependencies like this can often be removed if needed via `.override { zstd = null; }` which has the effect of making `"${zstd}"` expand to an empty string (and therefore disappear from the build system's perspective).
