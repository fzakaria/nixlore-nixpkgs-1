From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symcc: init at 1.0-unstable-2024-07-16
Date: Sat, 09 Nov 2024 10:08:07 +0000
Message-ID: <351654.rc1835332840@nixpkgs.nixlore.dev>
In-Reply-To: <351654.patch.92dd7dbb617b@nixpkgs.nixlore.dev>
References: <351654@nixpkgs.nixlore.dev> <351654.patch.92dd7dbb617b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351654#discussion_r1835332840
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/symcc/package.nix b/pkgs/by-name/sy/symcc/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    llvm_17
> +    z3
> +  ];
> +
> +  meta = {

You may want to set platforms = linux, or fix the build error
```
/tmp/nix-build-symcc-1.0-unstable-2024-07-16.drv-0/source/runtime/src/backends/qsym/qsym/qsym/pintool/solver.cpp:2:10: fatal error: 'byteswap.h' file not found
    2 | #include <byteswap.h>
      |          ^~~~~~~~~~~~
1 error generated.
```
