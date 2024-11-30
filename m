From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Sat, 30 Nov 2024 11:53:47 +0000
Message-ID: <354535.rc1864231020@nixpkgs.nixlore.dev>
In-Reply-To: <354535.rc1863892997@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev> <354535.rc1863892997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#discussion_r1864231020
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -223,11 +229,12 @@ rec {
>        -nographic -no-reboot \
>        -device virtio-rng-pci \
>        -virtfs local,path=${storeDir},security_model=none,mount_tag=store \
> +      -virtfs local,path=/build,security_model=none,mount_tag=sa \

Thank you! I don't have the bandwidth for it this weekend, can take a look at this on ~Monday if needed (please ping me here if that's the case).
