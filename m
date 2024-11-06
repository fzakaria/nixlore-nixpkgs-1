From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add support for building fully dm-verity protected images with systemd-repart
Date: Wed, 06 Nov 2024 12:14:01 +0000
Message-ID: <343252.rc1830918322@nixpkgs.nixlore.dev>
In-Reply-To: <343252.rc1793647926@nixpkgs.nixlore.dev>
References: <343252@nixpkgs.nixlore.dev> <343252.rc1793647926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343252#discussion_r1830918322
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-verity-store.nix b/nixos/modules/image/repart-verity-store.nix
> @@ -0,0 +1,209 @@
> [...]
> +                # copy the uncompressed intermediate image, so that systemd-repart picks it up
> +                cp -v ${config.system.build.intermediateImage}/${config.image.repart.imageFileBasename}.raw .
> +                chmod +w ${config.image.repart.imageFileBasename}.raw
> +              '';
> +
> +              # the image will be self-contained so we can drop references
> +              # to the closure that was used to build it
> +              unsafeDiscardReferences.out = true;

#347702
