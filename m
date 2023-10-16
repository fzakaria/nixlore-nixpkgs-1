From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pmix_5: init at 5.0.1, {ucx,ucc,openmpi}: add rocm support
Date: Mon, 16 Oct 2023 15:44:28 +0000
Message-ID: <261315.rc1360882219@nixpkgs.nixlore.dev>
In-Reply-To: <261315.patch.0eff748a72c1@nixpkgs.nixlore.dev>
References: <261315@nixpkgs.nixlore.dev> <261315.patch.0eff748a72c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261315#discussion_r1360882219
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -64,12 +76,20 @@ in stdenv.mkDerivation rec {
> [...]
> +    ++ lib.optionals cudaSupport [
> +      "--with-cuda=${cudatoolkit_joined}"
> +      "--enable-dlopen"
> +    ] ++ lib.optionals rocmSupport [
> +      "--with-rocm=${rocm}"
> +    ] ++ lib.optionals (cudaSupport || rocmSupport) [
> +      "--with-ucx=${lib.getDev ucx}" "--with-ucx-libdir=${ucx}/lib"
> +      "--with-ucc=${lib.getDev ucc}" "--with-ucc-libdir=${ucc}/lib"

This now disables `ucx` on Linux. It show be consistent with `buildInputs`.
The `--with-XXX-libdir` options are not necessary. The cc-wrapper feeds the LD paths to the compiler
