From: "ahbrosha" <ahbrosha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable Virtualbox guest additions for AARCH64
Date: Thu, 24 Jul 2025 14:04:37 +0000
Message-ID: <420556.rc2228624284@nixpkgs.nixlore.dev>
In-Reply-To: <420556.rc2209178100@nixpkgs.nixlore.dev>
References: <420556@nixpkgs.nixlore.dev> <420556.rc2209178100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420556#discussion_r2228624284
X-GitHub-Login: ahbrosha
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

I am not sure if we were discussing the same point. Are you referring to the `lib.optional` for the patches, or do you want an if statement for the postPatch?
