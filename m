From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unilang: init at 0.13
Date: Fri, 12 Jul 2024 13:17:08 +0000
Message-ID: <326527.rc1675883412@nixpkgs.nixlore.dev>
In-Reply-To: <326527.patch.f4dc4ddaa805@nixpkgs.nixlore.dev>
References: <326527@nixpkgs.nixlore.dev> <326527.patch.f4dc4ddaa805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326527#discussion_r1675883412
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unilang/package.nix b/pkgs/by-name/un/unilang/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    export Unilang_Output=$out/bin/unilang
> +    export Unilang_BuildDir=$(pwd)/build/
> +    export UNILANG_NO_LLVM=0;
> +    export LDFLAGS=-fuse-ld=lld
> +    bash ./build.sh

```suggestion
    chmod +x ./build.sh
    ./build.sh
```
