From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openctm: fix darwin support
Date: Sun, 27 Oct 2024 12:49:32 +0000
Message-ID: <351642.rc1818082927@nixpkgs.nixlore.dev>
In-Reply-To: <351642.rc1818078973@nixpkgs.nixlore.dev>
References: <351642@nixpkgs.nixlore.dev> <351642.rc1818078973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351642#discussion_r1818082927
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openctm/package.nix b/pkgs/by-name/op/openctm/package.nix
> @@ -32,12 +32,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      substituteInPlace "lib/Makefile.linux" "tools/Makefile.linux" \
> +        --replace-warn "gcc" "${stdenv.cc.targetPrefix}cc"
> +    ''
> +    + lib.optionalString stdenv.isDarwin ''
> +      substituteInPlace "lib/Makefile.macosx" "tools/Makefile.macosx" \
> +        --replace-warn "gcc" "${stdenv.cc.targetPrefix}cc"
> +      substituteInPlace "lib/Makefile.macosx" "tools/Makefile.macosx" "tools/tinyxml/Makefile.macosx" \
> +        --replace-warn "g++" "${stdenv.cc.targetPrefix}c++"

Yes, this should be fine since it is gated. However, I’m uncertain whether we should patch it in Linux when the user switches stdenv to LLVM. If we proceed with that change, will C++ still remain available in GCC?

The script has been updated to `stdenv.hostPlatform.is{Linux,Darwin}`
