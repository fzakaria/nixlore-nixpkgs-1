From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Sat, 30 Nov 2024 11:47:11 +0000
Message-ID: <354535.rc1864229454@nixpkgs.nixlore.dev>
In-Reply-To: <354535.rc1863892997@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev> <354535.rc1863892997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#discussion_r1864229454
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -223,11 +229,12 @@ rec {
>        -nographic -no-reboot \
>        -device virtio-rng-pci \
>        -virtfs local,path=${storeDir},security_model=none,mount_tag=store \
> +      -virtfs local,path=/build,security_model=none,mount_tag=sa \

I'm currently looking into this.
