From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ldc: 1.36.0 -> 1.38.0, clean up
Date: Thu, 06 Jun 2024 03:18:46 +0000
Message-ID: <293417.rc1628724850@nixpkgs.nixlore.dev>
In-Reply-To: <293417.rc1628602305@nixpkgs.nixlore.dev>
References: <293417@nixpkgs.nixlore.dev> <293417.rc1628602305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293417#discussion_r1628724850
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ldc/package.nix b/pkgs/by-name/ld/ldc/package.nix
> @@ -14,52 +29,44 @@ let
> [...]
> -  + lib.optionalString stdenv.hostPlatform.isLinux ''
> -      substituteInPlace runtime/phobos/std/socket.d --replace "assert(ih.addrList[0] == 0x7F_00_00_01);" ""
> -  ''
> -  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> -      substituteInPlace runtime/phobos/std/socket.d --replace "foreach (name; names)" "names = []; foreach (name; names)"
> +    rm tests/dmd/fail_compilation/mixin_gc.d
> +    rm tests/dmd/runnable/xtest46_gc.d
> +    rm tests/dmd/runnable/testptrref_gc.d

After a lot of digging I found that these lines were introduced in 31fe00df8ac21c1594448a82cd95d7c69d014b60 without reason (nothing given in #59197 either). Often there are some tests for LDC which fail when running under Nix.
