From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igir: 2.11.0 -> 3.0.2, adding support for darwin
Date: Wed, 08 Jan 2025 20:43:12 +0000
Message-ID: <372184.rc1907844845@nixpkgs.nixlore.dev>
In-Reply-To: <372184.rc1907831714@nixpkgs.nixlore.dev>
References: <372184@nixpkgs.nixlore.dev> <372184.rc1907831714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372184#discussion_r1907844845
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igir/package.nix b/pkgs/by-name/ig/igir/package.nix
> @@ -2,46 +2,47 @@
> [...]
>    postPatch = ''
>      patchShebangs scripts/update-readme-help.sh
>    '';
>  
> -  nativeBuildInputs = [ autoPatchelfHook ];
> +  buildInputs = [
> +    (lib.getLib stdenv.cc.cc)
> +    SDL2

Because the build failed without these for me (I'm on x86_64-Linux):

```
       > auto-patchelf: 2 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libuv.so.1 wanted by /nix/store/4gfk8cs4gaiz19dsw7wsbwbyjarmrz59-igir-3.0.1/lib/node_modules/igir/node_modules/@emmercm/maxcso-linux-x64/dist/maxcso
       > error: auto-patchelf could not satisfy dependency liblz4.so.1 wanted by /nix/store/4gfk8cs4gaiz19dsw7wsbwbyjarmrz59-igir-3.0.1/lib/node_modules/igir/node_modules/@emmercm/maxcso-linux-x64/dist/maxcso
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/03jy5h6r00zjffq29xgn2qy5dksp3mjs-igir-3.0.1.drv'.
```
