From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openctm: fix darwin support
Date: Sun, 27 Oct 2024 12:30:31 +0000
Message-ID: <351642.rc1818078973@nixpkgs.nixlore.dev>
In-Reply-To: <351642.patch.f9081aa62253@nixpkgs.nixlore.dev>
References: <351642@nixpkgs.nixlore.dev> <351642.patch.f9081aa62253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351642#discussion_r1818078973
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

I'm not sure whether this patch will work on Linux with GCC. Any help would be appreciated!
