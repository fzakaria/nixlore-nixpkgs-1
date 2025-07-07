From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gccNGPackages: init
Date: Mon, 07 Jul 2025 21:21:30 +0000
Message-ID: <414299.rc2191029934@nixpkgs.nixlore.dev>
In-Reply-To: <414299.patch.e51bc1ab23bb@nixpkgs.nixlore.dev>
References: <414299@nixpkgs.nixlore.dev> <414299.patch.e51bc1ab23bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414299#discussion_r2191029934
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/ng/common/default.nix b/pkgs/development/compilers/gcc/ng/common/default.nix
> @@ -0,0 +1,236 @@
> [...]
> +          targetGccPackages.libgcc
> +        ];
> +        extraBuildCommands =
> +          ''
> +            echo "-B${targetGccPackages.libgcc}/lib" >> $out/nix-support/cc-cflags
> +            echo "-B${targetGccPackages.libssp}/lib" >> $out/nix-support/cc-cflags
> +            echo "-B${targetGccPackages.libatomic}/lib" >> $out/nix-support/cc-cflags
> +          ''

This should be transitioned to now newer LLVM does it, I think? By setting a list of `nixSupport.cc-cflags`
