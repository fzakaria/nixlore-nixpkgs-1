From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: add `hostPkgs`
Date: Tue, 17 Dec 2024 20:03:27 +0000
Message-ID: <352946.rc1889144221@nixpkgs.nixlore.dev>
In-Reply-To: <352946.rc1888702191@nixpkgs.nixlore.dev>
References: <352946@nixpkgs.nixlore.dev> <352946.rc1888702191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352946#discussion_r1889144221
X-GitHub-Login: Mic92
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

@felixscheinost Would be cool if we could only add to the list, rather having to overwrite it, yes.
