From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.grpc: use shared system grpc
Date: Thu, 28 Dec 2023 12:27:53 +0000
Message-ID: <277292.rc1437607656@nixpkgs.nixlore.dev>
In-Reply-To: <277292.rc1437534302@nixpkgs.nixlore.dev>
References: <277292@nixpkgs.nixlore.dev> <277292.rc1437534302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277292#discussion_r1437607656
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/grpc/default.nix b/pkgs/development/php-packages/grpc/default.nix
> @@ -1,18 +1,40 @@
> [...]
> +  makeFlags = [ "EXTENSION_DIR=$(out)/lib/php/extensions" ];
> +  checkPhase = "NO_INTERACTON=yes make test";
>    doCheck = true;
>    checkTarget = "test";
>  
> -  nativeBuildInputs = [ zlib ];
> +  configureFlags = [
> +    "--with-grpc-dir=${grpc}"

I updated the patch to use pkg-config
