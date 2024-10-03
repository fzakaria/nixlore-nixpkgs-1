From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 13:49:07 +0000
Message-ID: <346043.rc1786262534@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.3e5acdacdd54@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.3e5acdacdd54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786262534
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -81,7 +81,10 @@ stdenv.mkDerivation ({
>      ++ lib.optional stdenv.hostPlatform.isDarwin xcbuild.xcrun;
>    buildInputs =
>      lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isRiscV) linuxHeaders
> -    ++ lib.optional (stdenv.hostPlatform.isFreeBSD) freebsd.include;
> +    ++ lib.optional (stdenv.hostPlatform.isFreeBSD) freebsd.include
> +    # Adding the bootstrap SDK to `buildInputs` on static builds  propagates it, breaking `xcrun`.
> +    # This can be removed once the minimum SDK >10.12 on x86_64-darwin.
> +    ++ lib.optionals (stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isStatic) [ apple-sdk' ];

Another one for my hit list.
