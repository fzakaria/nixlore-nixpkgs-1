From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] intel-compute-runtime: 24.52.32224.5 -> 25.09.32961.5
Date: Sat, 22 Mar 2025 11:23:31 +0000
Message-ID: <390376.rc2008751306@nixpkgs.nixlore.dev>
In-Reply-To: <390376.rc1998826413@nixpkgs.nixlore.dev>
References: <390376@nixpkgs.nixlore.dev> <390376.rc1998826413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390376#discussion_r2008751306
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
> @@ -34,11 +35,12 @@ stdenv.mkDerivation rec {
> [...]
> -    "-DOCL_ICD_VENDORDIR=${placeholder "out"}/etc/OpenCL/vendors"
> +    (lib.cmakeBool "SKIP_UNIT_TESTS" true)
> +    (lib.cmakeFeature "IGC_DIR" (builtins.toString intel-graphics-compiler))
> +    (lib.cmakeFeature "OCL_ICD_VENDORDIR" "${placeholder "out"}/etc/OpenCL/vendors")
>      # The install script assumes this path is relative to CMAKE_INSTALL_PREFIX
> -    "-DCMAKE_INSTALL_LIBDIR=lib"
> +    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
> +    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-error=deprecated-declarations")

I don't understand what you're asking me to do.
