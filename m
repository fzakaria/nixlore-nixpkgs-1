From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbcsr: fix libxsmm discovery
Date: Fri, 30 Aug 2024 11:51:32 +0000
Message-ID: <337940.rc1738489308@nixpkgs.nixlore.dev>
In-Reply-To: <337940.rc1737156889@nixpkgs.nixlore.dev>
References: <337940@nixpkgs.nixlore.dev> <337940.rc1737156889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337940#discussion_r1738489308
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxsmm/default.nix b/pkgs/development/libraries/libxsmm/default.nix
> @@ -35,10 +35,23 @@ stdenv.mkDerivation rec {
> [...]
>      mkdir -p $dev/lib/pkgconfig
>      mv $out/lib/*.pc $dev/lib/pkgconfig
>  
> +    # Set rpath for all binaries and shared libraries explicitly.
> +    # Otherwise the rpath contains /build/source/lib paths
> +    for F in $out/bin/* $out/lib/*.so*; do
> +      patchelf --set-rpath ${rpath} $F
> +    done

Yes that one works and finds all libraries. The patched line in `Makefile` does not exist on 1.17. But admittetdly, when playing around with that Git Repo, it behaved somewhat weird. Had problems checking out tags.
