From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.grpc: use shared system grpc
Date: Thu, 28 Dec 2023 10:09:26 +0000
Message-ID: <277292.rc1437534302@nixpkgs.nixlore.dev>
In-Reply-To: <277292.patch.4be58c5f975a@nixpkgs.nixlore.dev>
References: <277292@nixpkgs.nixlore.dev> <277292.patch.4be58c5f975a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277292#discussion_r1437534302
X-GitHub-Login: jtojnar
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

Ideally, we would use pkg-config like other extensions since PHP 7.4/8. That should make the patch more upstreamable.
