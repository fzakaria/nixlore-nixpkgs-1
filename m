From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: add shared libs and split llvm
Date: Thu, 07 Dec 2023 04:19:23 +0000
Message-ID: <271379.rc1418315629@nixpkgs.nixlore.dev>
In-Reply-To: <271379.rc1418308485@nixpkgs.nixlore.dev>
References: <271379@nixpkgs.nixlore.dev> <271379.rc1418308485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271379#discussion_r1418315629
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/circt/default.nix b/pkgs/development/compilers/circt/default.nix
> @@ -60,18 +61,21 @@ stdenv.mkDerivation rec {
> [...]
> -  installPhase = ''
> -    runHook preInstall
> -    mkdir -p $out/bin
> -    mv bin/{{fir,hls}tool,circt-{as,dis,lsp-server,opt,reduce,translate}} $out/bin
> -    runHook postInstall
> -  '';
> -
> +  # temporary disable check because we cannot use llvm-lit.

Thanks! forgot about this.
