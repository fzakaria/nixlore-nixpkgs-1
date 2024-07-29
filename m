From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add stdenv & CC support for Zig
Date: Mon, 29 Jul 2024 09:22:53 +0000
Message-ID: <318034.rc1694891238@nixpkgs.nixlore.dev>
In-Reply-To: <318034.rc1694889223@nixpkgs.nixlore.dev>
References: <318034@nixpkgs.nixlore.dev> <318034.rc1694889223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318034#discussion_r1694891238
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -90,6 +90,14 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>      # https://github.com/mesonbuild/meson/pull/13038
>      ./007-case-sensitive-fs.patch
> +
> +    # Fix meson's detection for zig's linker
> +    # https://github.com/mesonbuild/meson/pull/12293
> +    (fetchpatch {
> +      name = "linker-support-zig-cc.patch";
> +      url = "https://github.com/mesonbuild/meson/pull/12293/commits/2baae244c995794d9addfe6ed924dfa72f01be82.patch";

This also doesn't look like it's going to be upstream any time soon.  I think this might have been a bit premature…
