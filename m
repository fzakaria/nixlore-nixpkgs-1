From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: link circt-llvm headers and libs to circt install dir
Date: Sun, 17 Dec 2023 18:13:21 +0000
Message-ID: <274755.rc1429229593@nixpkgs.nixlore.dev>
In-Reply-To: <274755.patch.45c9efed5454@nixpkgs.nixlore.dev>
References: <274755@nixpkgs.nixlore.dev> <274755.patch.45c9efed5454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274755#discussion_r1429229593
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/circt/default.nix b/pkgs/development/compilers/circt/default.nix
> @@ -67,6 +67,11 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" "lib" "dev" ];
>  
>    postInstall = ''
> +    ln -s ${circt-llvm.dev}/include/* $out/include/
> +
> +    find ${circt-llvm.lib}/lib -type f -exec ln -s '{}' $out/lib/ \;
> +    ln -s ${circt-llvm.lib}/lib/object-Release $out/lib/llvm-object-Release

```suggestion
    ln -s ${circt-llvm.lib}/lib/objects-Release $out/lib/llvm-objects-Release
```

Maybe a typo
