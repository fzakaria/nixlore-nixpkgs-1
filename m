From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "spirv-llvm-translator: move spirv-tools to nativeBuildInputs"
Date: Fri, 03 Nov 2023 00:06:33 +0000
Message-ID: <265107.rc1380907668@nixpkgs.nixlore.dev>
In-Reply-To: <265107.rc1380886480@nixpkgs.nixlore.dev>
References: <265107@nixpkgs.nixlore.dev> <265107.rc1380886480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265107#discussion_r1380907668
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/spirv-llvm-translator/default.nix b/pkgs/development/compilers/spirv-llvm-translator/default.nix
> @@ -55,10 +55,10 @@ stdenv.mkDerivation {
> [...]
>    ];
>  
> -  nativeBuildInputs = [ pkg-config cmake spirv-tools ]
> +  nativeBuildInputs = [ pkg-config cmake ]
>      ++ (if isROCm then [ llvm ] else [ llvm.dev ]);
>  
> -  buildInputs = [ spirv-headers ]
> +  buildInputs = [ spirv-headers spirv-tools ]

I don't think that'll actually do anything, because (ugh, CMake) it just uses a single pkg-config invocation to find spirv-tools.  (If we hacked around that to remove it from the pkg-config search path, we could possibly get CMake to find the two different CMake modules in different places, but as I said in the PR body, I don't think there'd be any actual gain from that.)
