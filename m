From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: fix runtime dependencies
Date: Sun, 18 Aug 2024 13:26:16 +0000
Message-ID: <334633.rc1720976713@nixpkgs.nixlore.dev>
In-Reply-To: <334633.patch.c53178613a94@nixpkgs.nixlore.dev>
References: <334633@nixpkgs.nixlore.dev> <334633.patch.c53178613a94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334633#discussion_r1720976713
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hwinfo/default.nix b/pkgs/tools/system/hwinfo/default.nix
> @@ -37,15 +42,27 @@ stdenv.mkDerivation rec {
>      substituteInPlace Makefile --replace "/sbin" "/bin" --replace "/usr/" "/"
>      substituteInPlace src/isdn/cdb/Makefile --replace "lex isdn_cdb.lex" "flex isdn_cdb.lex"
>      substituteInPlace hwinfo.pc.in --replace "prefix=/usr" "prefix=$out"
> +
> +    # replace absolute paths with relative, we will prefix PATH later
> +    substituteInPlace src/hd/hd_int.h \
> +      --replace-fail "/sbin/" "" --replace-fail "/usr/bin/" ""

It might be nice to avoid `wrapProgram` and adding `PATH` and instead replace `/sbin/modprobe` with `${kmod}/bin/modprobe`, etc.

```suggestion
    # replace absolute paths with relative, we will prefix PATH later
    substituteInPlace src/hd/hd_int.h \
      --replace-fail "/sbin/modprobe" "${kmod}/bin/modprobe" \
      --replace-fail "/sbin/rmmod" "${kmod}/bin/rmmod" \
      --replace-fail "/usr/bin/udevinfo" "${systemdMinimal}/bin/udevinfo" \
      --replace-fail "/usr/bin/udevadm" "${systemdMinimal}/bin/udevadm"

    # check for leftover references to FHS binaries.
    if grep /sbin /usr/bin src/hd/hd_int.h
    then
      echo "Santity check failed. The above lines should be replaced in src/hd/hd_int.h"
      exit 1
    fi
```
