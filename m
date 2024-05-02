From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yofi: init at 0.2.2
Date: Thu, 02 May 2024 21:32:27 +0000
Message-ID: <308481.rc1588433609@nixpkgs.nixlore.dev>
In-Reply-To: <308481.patch.7147b6bc2744@nixpkgs.nixlore.dev>
References: <308481@nixpkgs.nixlore.dev> <308481.patch.7147b6bc2744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308481#discussion_r1588433609
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yofi/package.nix b/pkgs/by-name/yo/yofi/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  cargoHash = "sha256-iSy/y1iwhR8x3wDIfazMeROSrJ8uRyA10hoNo6y2OQc=";
> +  buildInputs = buildDeps;
> +  nativeBuildInputs = buildDeps;
> +
> +  postFixup = ''
> +    patchelf $out/bin/yofi --add-rpath ${lib.makeLibraryPath buildDeps}
> +  '';

There should usually be no overlap between `buildInputs`, `nativeBuildInputs`, and  manually adding to `RPATH`/`RUNPATH`, except for some really exceptional cases. Also `autoPatchelfHook` wasn't getting used at all, so added that in.

```suggestion
  nativeBuildInputs = [
    autoPatchelfHook
    pkg-config
  ];

  buildInputs = [
    libgcc
    libxkbcommon
  ];

  appendRunpaths = [
    (lib.makeLibraryPath [ fontconfig ])
  ];
```
