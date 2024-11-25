From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tiddit: init at 3.6.1
Date: Mon, 25 Nov 2024 21:09:40 +0000
Message-ID: <312995.rc1857349525@nixpkgs.nixlore.dev>
In-Reply-To: <312995.patch.602605237b42@nixpkgs.nixlore.dev>
References: <312995@nixpkgs.nixlore.dev> <312995.patch.602605237b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312995#discussion_r1857349525
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fermi2/package.nix b/pkgs/by-name/fe/fermi2/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 fermi2 -t $out/bin
> +
> +    runHook postInstall
> +  '';
> +  meta = {

Please mark as broken for aarch64-linux or fix
```
gcc -c -g -Wall -O2 -Wno-unused-function    ksw.c -o ksw.o
ksw.c:28:10: fatal error: emmintrin.h: No such file or directory
   28 | #include <emmintrin.h>
      |          ^~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:13: ksw.o] Error 1
```
