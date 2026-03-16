From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Mon, 16 Mar 2026 03:02:08 +0000
Message-ID: <423945.rc2937915044@nixpkgs.nixlore.dev>
In-Reply-To: <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2937915044
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/package.nix b/pkgs/by-name/re/regina-normal/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace python/regina/CMakeLists.txt \
> +      --replace-fail '$ENV{DESTDIR}''${Python_SITELIB}' "${placeholder "out"}/${python3.sitePackages}"
> +    patchShebangs utils/testsuite/*.{in,test,sh} python/testsuite/test*.in python/regina-python.in
> +  '';
> +
> +  cmakeFlags = [
> +    "-DREGINA_INSTALL_TYPE=XDG"

One more thing:

```suggestion
    "-DREGINA_INSTALL_TYPE=XDG"
    "-DPython_EXECUTABLE=${python3.interpreter}"
```
With `strictDeps = true`, the CMake `configurePhase` can't find the Python interpreter since `python3` is in `buildInputs` but not `nativeBuildInputs`. (This is [unique to](https://github.com/NixOS/nixpkgs/blob/c06b4ae3d6599a672a6210b7021d699c351eebda/pkgs/by-name/cm/cmake/nixpkgs-cmake-prefix-path.patch) Nixpkgs' distribution of CMake.)

But I don't think `python3` belongs in `nativeBuildInputs` (the interpreter is meant to be run by the host machine after all). The right thing to do is probably to manually specify `Python_EXECUTABLE` like this.
