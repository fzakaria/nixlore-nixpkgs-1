From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wamrc: init at 2.3.1
Date: Sat, 27 Sep 2025 14:12:39 +0000
Message-ID: <418214.rc2384182603@nixpkgs.nixlore.dev>
In-Reply-To: <418214.patch.2e6b49810147@nixpkgs.nixlore.dev>
References: <418214@nixpkgs.nixlore.dev> <418214.patch.2e6b49810147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418214#discussion_r2384182603
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wamrc/package.nix b/pkgs/by-name/wa/wamrc/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    lib.optionals stdenv.hostPlatform.isDarwin [
> +      "-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinSdkVersion}"
> +    ]
> +    ++ [
> +      "-DWAMR_BUILD_WITH_CUSTOM_LLVM=ON"
> +      "-DLLVM_DIR=${llvmPackages.llvm.dev}/lib/cmake/llvm"
> +    ];
> +

Nit: add nix-update-script, for how to overcome tag version see #432501
LGTM otherwise
