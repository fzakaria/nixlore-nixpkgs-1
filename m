From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Filebot: replace libmediainfo with working version
Date: Thu, 16 Jan 2025 15:30:13 +0000
Message-ID: <345071.rc1918763705@nixpkgs.nixlore.dev>
In-Reply-To: <345071.rc1918761864@nixpkgs.nixlore.dev>
References: <345071@nixpkgs.nixlore.dev> <345071.rc1918761864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345071#discussion_r1918763705
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filebot/package.nix b/pkgs/by-name/fi/filebot/package.nix
> @@ -63,9 +66,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      ln -s $out/opt/filebot.sh $out/bin/filebot
> +
> +    # Delete the built-in libmediainfo so the program has to use the symlinked nixpkgs version
> +    rm $out/opt/lib/**/libmediainfo.so
> +    ln -s ${libmediainfo.outPath}/lib/libmediainfo.so $out/opt/lib/Linux-aarch64/libmediainfo.so
> +    ln -s ${libmediainfo.outPath}/lib/libmediainfo.so $out/opt/lib/Linux-armv7l/libmediainfo.so
> +    ln -s ${libmediainfo.outPath}/lib/libmediainfo.so $out/opt/lib/Linux-x86_64/libmediainfo.so
>    '';

Also, we should add `preInstall` & `postInstall` hooks to `installPhase` as well.
