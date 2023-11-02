From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "spirv-llvm-translator: move spirv-tools to nativeBuildInputs"
Date: Thu, 02 Nov 2023 23:29:07 +0000
Message-ID: <265107.rc1380886480@nixpkgs.nixlore.dev>
In-Reply-To: <265107.patch.a9fd593f394b@nixpkgs.nixlore.dev>
References: <265107@nixpkgs.nixlore.dev> <265107.patch.a9fd593f394b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265107#discussion_r1380886480
X-GitHub-Login: Artturin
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

Add it to nativeCheckInputs too
