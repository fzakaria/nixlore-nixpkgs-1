From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NDI6 SDK + DistroAV obs-studio plugin
Date: Sun, 29 Dec 2024 12:57:25 +0000
Message-ID: <368924.rc1899126651@nixpkgs.nixlore.dev>
In-Reply-To: <368924.patch.92c9f252eb49@nixpkgs.nixlore.dev>
References: <368924@nixpkgs.nixlore.dev> <368924.patch.92c9f252eb49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368924#discussion_r1899126651
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nd/ndi-6/package.nix b/pkgs/by-name/nd/ndi-6/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    mkdir $out
> +    mv bin/${ndiPlatform} $out/bin
> +    for i in $out/bin/*; do
> +      if [ -L "$i" ]; then continue; fi
> +      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$i"
> +    done
> +    patchelf --set-rpath "${avahi}/lib:${stdenv.cc.libc}/lib" $out/bin/ndi-record
> +    patchelf --set-rpath "${avahi}/lib:${stdenv.cc.libc}/lib" $out/bin/ndi-free-audio

You may want to consider using [`lib.makeLibraryPath`](https://noogle.dev/f/lib/strings/makeLibraryPath) for your `rpath` calls, but this is a nitpick; feel free to ignore it.
