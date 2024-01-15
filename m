From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avidemux: fix missing libraries at startup
Date: Mon, 15 Jan 2024 00:19:02 +0000
Message-ID: <265545.rc1451833476@nixpkgs.nixlore.dev>
In-Reply-To: <265545.patch.fa1e6b8f4570@nixpkgs.nixlore.dev>
References: <265545@nixpkgs.nixlore.dev> <265545.patch.fa1e6b8f4570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265545#discussion_r1451833476
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/avidemux/default.nix b/pkgs/applications/video/avidemux/default.nix
> @@ -57,7 +57,11 @@ stdenv.mkDerivation rec {
>  
>    buildCommand = let
>      wrapWith = makeWrapper: filename:
> -      "${makeWrapper} ${filename} --set ADM_ROOT_DIR $out --prefix LD_LIBRARY_PATH : ${libXext}/lib";
> +      ''
> +        ${makeWrapper} ${filename} \
> +          --set ADM_ROOT_DIR $out \
> +          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libXext (placeholder "out") ]}

i think i fixed a similar issue https://github.com/NixOS/nixpkgs/pull/272491

what was happening is that cmake is installing the libs in `lib64` but the rpath points to `lib` so fixup strips the rpath because it is invalid. if you add something like.

```sh
    if [[ -d ''${!outputLib}/lib64 ]]; then
      mv ''${!outputLib}/lib64 ''${!outputLib}/lib
      ln -s lib ''${!outputLib}/lib64
    fi
```

just before `fixupPhase` in `buildCommand` then the binaries should end up with the proper rpaths making the LD_LIBRARY_PATH changes unnecessary.

I validated this by just running `ldd result/bin/.*` before and after the change. after the libs are found, before they are not. seems like the binaries are double wrapped tho.
