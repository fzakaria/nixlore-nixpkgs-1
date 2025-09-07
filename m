From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Sun, 07 Sep 2025 11:41:58 +0000
Message-ID: <293498.rc2328647223@nixpkgs.nixlore.dev>
In-Reply-To: <293498.patch.e47abdbbf6ed@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev> <293498.patch.e47abdbbf6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#discussion_r2328647223
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/install-binary-package/unpack-dmg-pkg.sh b/pkgs/os-specific/darwin/install-binary-package/unpack-dmg-pkg.sh
> @@ -0,0 +1,31 @@
> [...]
> +unpackPkg() {
> +    _unpack "$1" "${2:-$pname}"
> +    pushd "${2:-$pname}"
> +    # Extract files from Payload or Payload~ file contained in given pkg if any
> +    # Depending on how apps are packaged maxdepth might need to be adjusted
> +    # or made adjustable
> +    find . -name 'Payload*' -maxdepth 2 -print0 | xargs -0 -t -I % bsdtar -xf %
> +    popd

I kind of would like to use a sub shell with `cd ...` here to avoid leaking a directory change in case of errors`
