From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable Virtualbox guest additions for AARCH64
Date: Wed, 16 Jul 2025 04:21:43 +0000
Message-ID: <420556.rc2209178100@nixpkgs.nixlore.dev>
In-Reply-To: <420556.patch.081fb2099338@nixpkgs.nixlore.dev>
References: <420556@nixpkgs.nixlore.dev> <420556.patch.081fb2099338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420556#discussion_r2209178100
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
> @@ -76,13 +77,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  patches = [ ./guest-additions-aarch64-fix.patch ];
> +
>    postPatch = ''
>      set -x
>      sed -e 's@MKISOFS --version@MKISOFS -version@' \
>          -e 's@CXX_FLAGS="\(.*\)"@CXX_FLAGS="-std=c++17 \1"@' \
>          -i configure
>      ls kBuild/bin/linux.x86/k* tools/linux.x86/bin/* | xargs -n 1 patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux.so.2

I think these lines should be separated using an if-statement ensuring that they are only set if required for the desired platform
