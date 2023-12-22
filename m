From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu: add rutabaga-gfx-ffi support (aka wayland/vulkan forwarding)
Date: Fri, 22 Dec 2023 13:11:25 +0000
Message-ID: <275820.rc1435043830@nixpkgs.nixlore.dev>
In-Reply-To: <275820.rc1434253653@nixpkgs.nixlore.dev>
References: <275820@nixpkgs.nixlore.dev> <275820.rc1434253653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275820#discussion_r1435043830
X-GitHub-Login: Mic92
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

Ok. I would say this sounds like it would be about the same complexity of my current solution. I think buildRustPackage is more commonly tested so I will run into less issues.
