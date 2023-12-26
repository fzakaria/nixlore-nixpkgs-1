From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu: add rutabaga-gfx-ffi support (aka wayland/vulkan forwarding)
Date: Tue, 26 Dec 2023 16:31:03 +0000
Message-ID: <275820.rc1436529612@nixpkgs.nixlore.dev>
In-Reply-To: <275820.rc1434253653@nixpkgs.nixlore.dev>
References: <275820@nixpkgs.nixlore.dev> <275820.rc1434253653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275820#discussion_r1436529612
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rutabaga-gfx-ffi/package.nix b/pkgs/by-name/ru/rutabaga-gfx-ffi/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  patches = [
> +    ./0001-rutabaga_gfx-don-t-clone-wayland-memfd-file-descript.patch
> +    ./0002-rutabaga_gfx-super-ugly-workaround-to-get-private-ke.patch
> +    ./0003-rutabaga_gfx-fix-stale-cross-domain-keymap-resources.patch
> +  ];
> +
> +  buildPhase = ''
> +    cd rutabaga_gfx/ffi

But then we're bypassing upstream's build system.  They're expecting us to build from the Makefile — what if there are important flags etc. in there?  Plus, we wouldn't need the custom phases, so all round less complex.
