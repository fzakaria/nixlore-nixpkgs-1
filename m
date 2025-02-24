From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ufbt: init at 0.2.5, flipperzero-toolchain: init at 39
Date: Mon, 24 Feb 2025 12:30:40 +0000
Message-ID: <381255.rc1967556426@nixpkgs.nixlore.dev>
In-Reply-To: <381255.patch.a9c2521b79fd@nixpkgs.nixlore.dev>
References: <381255@nixpkgs.nixlore.dev> <381255.patch.a9c2521b79fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381255#discussion_r1967556426
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flipperzero-toolchain/package.nix b/pkgs/by-name/fl/flipperzero-toolchain/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    export FBT_TOOLCHAIN_PATH=$out/opt/flipperzero-toolchain
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/opt/flipperzero-toolchain/toolchain/x86_64-linux
> +    cp -r gcc-arm-none-eabi-12.3-x86_64-linux-flipper/* $out/opt/flipperzero-toolchain/toolchain/x86_64-linux
> +    cp -L ${libnsl}/lib/libnsl.so.3 $out/opt/flipperzero-toolchain/toolchain/x86_64-linux/lib/libnsl.so.2
> +    cp -L ${libxcrypt}/lib/libcrypt.so.2 $out/opt/flipperzero-toolchain/toolchain/x86_64-linux/lib/libcrypt.so.1

Would symlinking work in these cases?
