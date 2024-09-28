From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Filebot: replace libmediainfo with working version
Date: Sat, 28 Sep 2024 16:03:49 +0000
Message-ID: <345071.rc1779665220@nixpkgs.nixlore.dev>
In-Reply-To: <345071.patch.75db040a5553@nixpkgs.nixlore.dev>
References: <345071@nixpkgs.nixlore.dev> <345071.patch.75db040a5553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345071#discussion_r1779665220
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filebot/package.nix b/pkgs/by-name/fi/filebot/package.nix
> @@ -63,9 +70,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      # Expose the binary in bin to make runnable.
>      ln -s $out/opt/filebot.sh $out/bin/filebot
> +
> +    # Delete the built-in libmediainfo so the program has to use the nixpkgs version
> +    rm $out/opt/lib/**/libmediainfo.so
> +    ln -s ${libmediainfo.outPath}/lib/libmediainfo.so $out/opt/lib/Linux-aarch64/libmediainfo.so
> +    ln -s ${libmediainfo.outPath}/lib/libmediainfo.so $out/opt/lib/Linux-armv7l/libmediainfo.so
> +    ln -s ${libmediainfo.outPath}/lib/libmediainfo.so $out/opt/lib/Linux-x86_64/libmediainfo.so

It's a bit hacky but not *too* bad.

Have you tried only removing that file and adding `lib.getLib libmediainfo` to the rpath via patchelf instead? That'd strike me as cleaner.
