From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu: add rutabaga-gfx-ffi support (aka wayland/vulkan forwarding)
Date: Thu, 21 Dec 2023 16:31:07 +0000
Message-ID: <275820.rc1434281157@nixpkgs.nixlore.dev>
In-Reply-To: <275820.rc1434253653@nixpkgs.nixlore.dev>
References: <275820@nixpkgs.nixlore.dev> <275820.rc1434253653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275820#discussion_r1434281157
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

We need to point buildRustPackage to the crosvm Cargo.lock or else it won't have all cargo crates fetched. So sourceRoot doesn't work here.
