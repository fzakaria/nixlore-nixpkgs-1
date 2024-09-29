From: "damccull" <damccull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Filebot: replace libmediainfo with working version
Date: Sun, 29 Sep 2024 10:27:49 +0000
Message-ID: <345071.rc1780009192@nixpkgs.nixlore.dev>
In-Reply-To: <345071.rc1779665220@nixpkgs.nixlore.dev>
References: <345071@nixpkgs.nixlore.dev> <345071.rc1779665220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345071#discussion_r1780009192
X-GitHub-Login: damccull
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

I did try to learn about patchelf and the rpath, but then it occurred to me: this is a java program, and patchelf patches, well, elf files. It shouldn't work on this, right? I see there's an autopatchelfhook in the file already that contains the libmediainfo, but it doesn't actually make it work without the symlinks. I tried removing them and just leaving the 'rm' to remove the broken lin, but it fails to load a lib at all, stating that it's missing. Thoughts?
