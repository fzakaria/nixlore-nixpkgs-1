From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: update to 50
Date: Sun, 07 Apr 2024 06:47:34 +0000
Message-ID: <300402.rc1554829445@nixpkgs.nixlore.dev>
In-Reply-To: <300402.patch.91899502a0d7@nixpkgs.nixlore.dev>
References: <300402@nixpkgs.nixlore.dev> <300402.patch.91899502a0d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300402#discussion_r1554829445
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/game.nix b/pkgs/games/dwarf-fortress/game.nix
> @@ -118,15 +115,12 @@ stdenv.mkDerivation {
> [...]
>      md5sum $exe | awk '{ print $1 }' > $out/hash.md5.orig
>      echo "Original MD5: $(<$out/hash.md5.orig)" >&2
> -  '' + optionalString (!isV50 && stdenv.isLinux) ''
> -    rm -f $out/libs/*.so
> -    patchelf \
> -      --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) \
> -      --set-rpath "${libpath}" \
> -      $exe

Not needed anymore, autoPatchelf works.
