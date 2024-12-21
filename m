From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdkafka: switch to cmake, split outputs, remove static library from non-static targets, fix static build
Date: Sat, 21 Dec 2024 13:37:36 +0000
Message-ID: <349725.rc1894630318@nixpkgs.nixlore.dev>
In-Reply-To: <349725.rc1891000973@nixpkgs.nixlore.dev>
References: <349725@nixpkgs.nixlore.dev> <349725.rc1891000973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349725#discussion_r1894630318
X-GitHub-Login: jcaesar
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

So [`LIBRDKAFKA_LIBRARY_DIR`](https://github.com/morganstanley/modern-cpp-kafka/blob/122678e881de94721458fd948f38e65366b68689/CMakeLists.txt#L69) only checks for the static library name on macos, which worked so far, since both were built and in the same folder. Meh. I'll make a PR with the patch later, but can somebody tell me what the library is even named on macos?

(modern-cpp-kafka is a header only library, it has no business doing these checks. And things that do actually need to find the library should use pkg-config. I'm tempted to set `sourceRoot = "${src}/include";` or rip out that CMakeLists otherwise. :/ [Edit:] Not possible, it's not a header-only library, it has some bins in `tools/` which I overlooked.)
