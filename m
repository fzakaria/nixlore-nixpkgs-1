From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: fix runtime dependencies
Date: Wed, 14 Aug 2024 14:22:17 +0000
Message-ID: <334633.rc1717031113@nixpkgs.nixlore.dev>
In-Reply-To: <334633.patch.c53178613a94@nixpkgs.nixlore.dev>
References: <334633@nixpkgs.nixlore.dev> <334633.patch.c53178613a94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334633#discussion_r1717031113
X-GitHub-Login: Mic92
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
> +    substituteInPlace src/hd/hd_int.h --replace "/sbin/" ""
> +    substituteInPlace src/hd/hd_int.h --replace "/usr/bin/" ""

```suggestion
    substituteInPlace src/hd/hd_int.h \
      --replace-fail "/sbin/" "" --replace-fail "/usr/bin/" ""
```
