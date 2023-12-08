From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc8: support avr cross compilation on aarch64-darwin, qmk aarch64-darwin support pt. 1
Date: Fri, 08 Dec 2023 06:25:57 +0000
Message-ID: <271919.rc1419977223@nixpkgs.nixlore.dev>
In-Reply-To: <271919.patch.f6e48acfa21b@nixpkgs.nixlore.dev>
References: <271919@nixpkgs.nixlore.dev> <271919.patch.f6e48acfa21b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271919#discussion_r1419977223
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
> @@ -215,6 +215,11 @@ in
>  # which is not supported by the clang integrated assembler used by default on Darwin.
>  ++ optional (is8 && hostPlatform.isDarwin) ./8/gcc8-darwin-as-gstabs.patch
>  
> +# Make avr-gcc8 build on aarch64-darwin
> +# avr-gcc8 is maintained for the `qmk` package
> +# https://github.com/osx-cross/homebrew-avr/blob/main/Formula/avr-gcc%408.rb#L69
> +++ optional (is8 && targetPlatform.isAvr && hostPlatform.isDarwin && hostPlatform.isAarch64) ./8/avr-gcc-8-darwin.patch

Generally I'd say that this should be unconditional, but it will probably prevent a larger rebuild count for now.
