From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Sun, 24 Mar 2024 16:59:02 +0000
Message-ID: <296284.rc1536862971@nixpkgs.nixlore.dev>
In-Reply-To: <296284.rc1536830583@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.rc1536830583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1536862971
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/18/lld/default.nix b/pkgs/development/compilers/llvm/18/lld/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
> +    "-DLLVM_TABLEGEN_EXE=${buildLlvmTools.llvm}/bin/llvm-tblgen"
> +  ];
> +
> +  # Musl's default stack size is too small for lld to be able to link Firefox.
> +  LDFLAGS = lib.optionalString stdenv.hostPlatform.isMusl "-Wl,-z,stack-size=2097152";
> +
> +  outputs = [ "out" "lib" "dev" ];

Done
