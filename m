From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Mon, 03 Mar 2025 21:36:42 +0000
Message-ID: <367695.rc1978274064@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1978274064
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
> @@ -1,142 +1,527 @@
> [...]
> +        rm -rf $out/{bin,libexec,nix-support,lib64,share,etc}
> +        rm $out/lib/gcc/x86_64-unknown-linux-gnu/*/plugin/include/auto-host.h
> +
> +        mkdir /build/tmpout
> +        mv $out/* /build/tmpout
> +        cp -Lr --no-preserve=mode /build/tmpout/* $out/
> +        set -x
> +        ls $out/include/c++

leftover debug `ls`
