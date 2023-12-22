From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu: add rutabaga-gfx-ffi support (aka wayland/vulkan forwarding)
Date: Fri, 22 Dec 2023 13:18:56 +0000
Message-ID: <275820.rc1435049560@nixpkgs.nixlore.dev>
In-Reply-To: <275820.rc1434330995@nixpkgs.nixlore.dev>
References: <275820@nixpkgs.nixlore.dev> <275820.rc1434330995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275820#discussion_r1435049560
X-GitHub-Login: Mic92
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

Looks like they fixed this issue again. It used to not find some header files.
