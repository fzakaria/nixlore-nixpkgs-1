From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11: install libraries with correct sonames
Date: Tue, 24 Sep 2024 11:33:45 +0000
Message-ID: <343706.rc1773166212@nixpkgs.nixlore.dev>
In-Reply-To: <343706.rc1773162542@nixpkgs.nixlore.dev>
References: <343706@nixpkgs.nixlore.dev> <343706.rc1773162542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343706#discussion_r1773166212
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
> @@ -185,20 +185,27 @@ installPhase() {
> [...]
> +      # Also, the symlink chain must be libfoo.so -> libfoo.so.1 -> libfoo.so.123.45,
> +      # or ldconfig will explode.
> +      # See: https://github.com/bminor/glibc/blob/6f3f6c506cdaf981a4374f1f12863b98ac7fea1a/elf/ldconfig.c#L854-L877
> +
> +      libbase=$(basename "$libname")
> +      libdir=$(dirname "$libname")
> +      soname=$(patchelf --print-soname "$libname")
> +      unversioned=${libbase/\.so\.[0-9\.]*/.so}

I suspect I see why, and I can't say I like that 🙃
