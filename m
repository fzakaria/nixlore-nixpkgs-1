From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openctm: fix darwin support
Date: Sun, 27 Oct 2024 12:52:06 +0000
Message-ID: <351642.rc1818083474@nixpkgs.nixlore.dev>
In-Reply-To: <351642.rc1818078973@nixpkgs.nixlore.dev>
References: <351642@nixpkgs.nixlore.dev> <351642.rc1818078973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351642#discussion_r1818083474
X-GitHub-Login: Aleksanaa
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

You may want to use `gccStdenv`, since we don't know whether the author write this for a particular reason or not, and whether they will test building with clang on macOS.
