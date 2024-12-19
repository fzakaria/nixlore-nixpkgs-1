From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdkafka: switch to cmake, split outputs, remove static library from non-static targets, fix static build
Date: Thu, 19 Dec 2024 00:54:20 +0000
Message-ID: <349725.rc1891000973@nixpkgs.nixlore.dev>
In-Reply-To: <349725.patch.e9c57f8a3105@nixpkgs.nixlore.dev>
References: <349725@nixpkgs.nixlore.dev> <349725.patch.e9c57f8a3105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349725#discussion_r1891000973
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modern-cpp-kafka/package.nix b/pkgs/by-name/mo/modern-cpp-kafka/package.nix
> @@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
>    propagatedBuildInputs = [ rdkafka ];
>  
>    cmakeFlags = [
> -    "-DLIBRDKAFKA_INCLUDE_DIR=${rdkafka.out}/include"
> +    "-DLIBRDKAFKA_INCLUDE_DIR=${rdkafka.dev}/include"

I notice that there is also `LIBRDKAFKA_LIBRARY_DIR`. Would setting it help make it build on Darwin?

BTW, we could use `${lib.getLib rdkafka}/lib` and `${lib.getInclude rdkafka}/include` instead of hard-coding the outputs.
