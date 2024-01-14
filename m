From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avidemux: fix missing libraries at startup
Date: Sun, 14 Jan 2024 19:09:10 +0000
Message-ID: <265545.rc1451787453@nixpkgs.nixlore.dev>
In-Reply-To: <265545.patch.fa1e6b8f4570@nixpkgs.nixlore.dev>
References: <265545@nixpkgs.nixlore.dev> <265545.patch.fa1e6b8f4570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265545#discussion_r1451787453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/avidemux/default.nix b/pkgs/applications/video/avidemux/default.nix
> @@ -57,7 +57,12 @@ stdenv.mkDerivation rec {
> [...]
>    buildCommand = let
>      wrapWith = makeWrapper: filename:
> -      "${makeWrapper} ${filename} --set ADM_ROOT_DIR $out --prefix LD_LIBRARY_PATH : ${libXext}/lib";
> +      ''
> +        ${makeWrapper} ${filename} \
> +          --set ADM_ROOT_DIR $out \
> +          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libXext (placeholder "out") ]} \
> +          --prefix LD_LIBRARY_PATH : $out/lib

```suggestion
          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libXext (placeholder "out") "${placeholder "out"}/lib"]}
```
