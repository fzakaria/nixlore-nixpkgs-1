From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yofi: init at 0.2.2
Date: Thu, 02 May 2024 21:55:47 +0000
Message-ID: <308481.rc1588463698@nixpkgs.nixlore.dev>
In-Reply-To: <308481.patch.7147b6bc2744@nixpkgs.nixlore.dev>
References: <308481@nixpkgs.nixlore.dev> <308481.patch.7147b6bc2744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308481#discussion_r1588463698
X-GitHub-Login: TomaSajt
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

```suggestion

  nativeBuildInputs = [ pkg-config makeWrapper ];

  buildInputs = [ libxkbcommon ];
  
  postFixup = ''
    wrapProgram $out/bin/yofi \
        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ fontconfig ]}
  '';
```

`nativeBuildInputs` should contain build-time-only deps, and `buildInputs` should contain deps that will be linked into the final binary

I'm not entirely sure about the `rpath` manipulation, and I can't test it because I don't have wayland
[This is how upstream does it](https://github.com/l4l/yofi/blob/0d7af4653fa8f119a4aee0b7981edc88a6c7e892/flake.nix)

A more popular method in nixpkgs is adding `makeWrapper` to the `nativeBuildInputs` and creating a wrapper for the executable with `wrapProgram` with `LD_LIBRARY_PATH` containing the undeclared dependencies.

Again, I cannot test it, so check out what works for you.
