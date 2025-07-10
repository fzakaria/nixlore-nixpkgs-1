From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Thu, 10 Jul 2025 12:33:32 +0000
Message-ID: <423945.rc2197606873@nixpkgs.nixlore.dev>
In-Reply-To: <423945.rc2196564766@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.rc2196564766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2197606873
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/package.nix b/pkgs/by-name/re/regina-normal/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    patchShebangs utils/testsuite/*.{in,test,sh} python/testsuite/test*.in python/regina-python.in
> +  '';
> +
> +  env = {
> +    PKG_CONFIG_PATH = "${graphviz}/lib/pkgconfig";
> +    PERL_PYLIBDIR = "${placeholder "out"}/${python3.sitePackages}";
> +    NIX_CFLAGS_COMPILE = "-I${graphviz}/include/graphviz";
> +    NIX_LDFLAGS = "-L${graphviz}/lib -lgvc";

Without `NIX_CFLAGS_COMPILE`, compilation fails:

```
/build/source/qtui/src/packets/facetgraphtab.cpp:63:10: fatal error: gvc.h: No such file or directory
   63 | #include "gvc.h"
      |          ^~~~~~~
compilation terminated.
make[2]: *** [qtui/src/CMakeFiles/regina-gui.dir/build.make:393: qtui/src/CMakeFiles/regina-gui.dir/packets/facetgraphtab.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
```
