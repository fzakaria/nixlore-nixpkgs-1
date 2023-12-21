From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu: add rutabaga-gfx-ffi support (aka wayland/vulkan forwarding)
Date: Thu, 21 Dec 2023 17:23:00 +0000
Message-ID: <275820.rc1434330995@nixpkgs.nixlore.dev>
In-Reply-To: <275820.patch.a99a9a52eb56@nixpkgs.nixlore.dev>
References: <275820@nixpkgs.nixlore.dev> <275820.patch.a99a9a52eb56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275820#discussion_r1434330995
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gf/gfxstream/package.nix b/pkgs/by-name/gf/gfxstream/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  };
> +  postPatch = ''
> +    ln -s common/etc/etc.cpp host/compressedTextureFormats/etc.cpp
> +    ln -s common/etc/etc.cpp host/gl/glestranslator/GLcommon/etc.cpp
> +  '';
> +  preConfigure = ''
> +    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I$(pwd)/common/etc/include"
> +  '';

Why is all this stuff necessary?  It wasn't for my builds…
