From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {llvm,triton-llvm}: fix nondeterministic hang
Date: Tue, 25 Mar 2025 03:29:33 +0000
Message-ID: <392651.rc2011233229@nixpkgs.nixlore.dev>
In-Reply-To: <392651.patch.b2be4d482b24@nixpkgs.nixlore.dev>
References: <392651@nixpkgs.nixlore.dev> <392651.patch.b2be4d482b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392651#discussion_r2011233229
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -123,6 +123,8 @@ stdenv.mkDerivation (finalAttrs: {
>          stripLen = 1;
>        })
>      ]
> +    # Fix tests nondeterministically hanging: https://github.com/llvm/llvm-project/pull/132861
> +    ++ [ (getVersionFile "llvm/llvm-exegesis-timeout.patch") ]

Missing conditional for LLVM 17
