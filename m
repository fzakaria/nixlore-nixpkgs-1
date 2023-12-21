From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu: add rutabaga-gfx-ffi support (aka wayland/vulkan forwarding)
Date: Thu, 21 Dec 2023 16:58:31 +0000
Message-ID: <275820.rc1434307749@nixpkgs.nixlore.dev>
In-Reply-To: <275820.rc1434257270@nixpkgs.nixlore.dev>
References: <275820@nixpkgs.nixlore.dev> <275820.rc1434257270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275820#discussion_r1434307749
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rutabaga-gfx-ffi/0002-rutabaga_gfx-super-ugly-workaround-to-get-private-ke.patch b/pkgs/by-name/ru/rutabaga-gfx-ffi/0002-rutabaga_gfx-super-ugly-workaround-to-get-private-ke.patch
> @@ -0,0 +1,75 @@
> [...]
> +                     prot,
> +                     MapFlags::MAP_SHARED,
> +                     Some(descriptor),
> +                     0,
> +-                )?
> ++                );
> ++                if let Err(Errno::EPERM) = res {
> ++                    if prot == ProtFlags::PROT_READ {

Do you have a nix expression to get all crosvm build dependencies btw? I want to run their linters/tests locally.
