From: "felixscheinost" <felixscheinost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: add `hostPkgs`
Date: Tue, 17 Dec 2024 15:23:48 +0000
Message-ID: <352946.rc1888702191@nixpkgs.nixlore.dev>
In-Reply-To: <352946.patch.5b461936e961@nixpkgs.nixlore.dev>
References: <352946@nixpkgs.nixlore.dev> <352946.patch.5b461936e961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352946#discussion_r1888702191
X-GitHub-Login: felixscheinost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -1,25 +1,72 @@
> [...]
> -    inherit kernel rootModules;
> +    inherit kernel;
> +    rootModules = if rootModules == null then
> +      [ "virtio_pci" "virtio_mmio" "virtio_blk" "virtio_balloon" "virtio_rng" "ext4" "unix" "crc32c_generic" ]
> +        ++ hostSpecifics.defaultFilesystemRootModules
> +    else
> +      rootModules;
>      firmware = kernel;

@Mic92 I see this logic is duplicated in [disko](https://github.com/nix-community/disko/blob/a08bfe06b39e94eec98dd089a2c1b18af01fef19/lib/make-disk-image.nix#L17) as well. Can we do something about that? 

The "root" of having this duplication is that disko definitely needs to be able to set `rootModules`, right? Maybe `runInLinuxVM` should always add the `rootModules` it needs for sharing the store?
