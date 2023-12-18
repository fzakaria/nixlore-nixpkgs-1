From: "Avimitin" <Avimitin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: link circt-llvm headers and libs to circt install dir
Date: Mon, 18 Dec 2023 09:35:29 +0000
Message-ID: <274755.rc1429787014@nixpkgs.nixlore.dev>
In-Reply-To: <274755.rc1429229416@nixpkgs.nixlore.dev>
References: <274755@nixpkgs.nixlore.dev> <274755.rc1429229416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274755#discussion_r1429787014
X-GitHub-Login: Avimitin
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

Yes it might cause unexpected behaviour....I misuse the find util.
