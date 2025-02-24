From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxxopts: set C++ std to 17 to fix building with icu4c-76.1
Date: Mon, 24 Feb 2025 09:10:03 +0000
Message-ID: <384606.rc1967247969@nixpkgs.nixlore.dev>
In-Reply-To: <384606.patch.1f3e2b40ec55@nixpkgs.nixlore.dev>
References: <384606@nixpkgs.nixlore.dev> <384606.patch.1f3e2b40ec55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384606#discussion_r1967247969
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cx/cxxopts/package.nix b/pkgs/by-name/cx/cxxopts/package.nix
> @@ -22,6 +21,7 @@ stdenv.mkDerivation rec {
>    buildInputs = lib.optionals enableUnicodeHelp [ icu74.dev ];
>    cmakeFlags = [
>      "-DCXXOPTS_BUILD_EXAMPLES=OFF"
> +    "-DCMAKE_CXX_STANDARD=17"

I believe this is going to be overwritten: https://github.com/jarro2783/cxxopts/blob/master/cmake/cxxopts.cmake#L61-L69

Use this instead:
```suggestion
    "-DCXXOPTS_CXX_STANDARD=17"
```
