From: "Lilacious" <Lilacious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endless-sky: 0.10.12 -> 0.10.14
Date: Fri, 10 Oct 2025 08:50:56 +0000
Message-ID: <421085.rc2418976859@nixpkgs.nixlore.dev>
In-Reply-To: <421085.rc2284310216@nixpkgs.nixlore.dev>
References: <421085@nixpkgs.nixlore.dev> <421085.rc2284310216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421085#discussion_r2418976859
X-GitHub-Login: Lilacious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/endless-sky/package.nix b/pkgs/by-name/en/endless-sky/package.nix
> @@ -33,17 +35,14 @@ stdenv.mkDerivation rec {
> [...]
>      # so it's essential that there be a trailing slash on the resources path
>      substituteInPlace source/Files.cpp \
> -      --replace '%NIXPKGS_RESOURCES_PATH%' "$out/share/games/endless-sky/"
> -  '';
> -
> -  preBuild = ''
> -    export AR="${stdenv.cc.targetPrefix}gcc-ar"
> +      --replace-fail '%NIXPKGS_RESOURCES_PATH%' "$out/share/games/endless-sky/"

Unfortunately it cannot find the resource directory using 
```
patches = [
    (replaceVars ./fixes.patch {
      NIXPKGS_RESOURCES_PATH = "${placeholder "out"}/share/games/endless-sky";
    })
];
```
Am I doing it wrong?
