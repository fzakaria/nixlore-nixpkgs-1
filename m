From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sword: fix crossbuild
Date: Thu, 24 Oct 2024 15:21:25 +0000
Message-ID: <350817.rc1815220483@nixpkgs.nixlore.dev>
In-Reply-To: <350817.rc1814557900@nixpkgs.nixlore.dev>
References: <350817@nixpkgs.nixlore.dev> <350817.rc1814557900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350817#discussion_r1815220483
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sword/package.nix b/pkgs/by-name/sw/sword/package.nix
> @@ -17,12 +24,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    curl
> -  ];
> +  nativeBuildInputs =
> +    [
> +      pkg-config
> +    ]
> +    ++ (lib.optionals isWindows [
> +      cmake

Autotools is the better supported build system for Sword (I'm the upstream maintainer of the CMake toolchain, and I've never been able to achieve 100% parity with the autotools setup). I only maintained it to do cross-builds for Windows rather than needing to maintain MSVC project files.

However, I believe I've cracked the code and almost gotten to the point where I can cross build with autotools now. So I'm fixing up this PR to just use autotools instead of using CMake for Windows.
