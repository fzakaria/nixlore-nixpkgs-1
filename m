From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fancy-cat: init at 0.4.0
Date: Sun, 04 May 2025 13:22:22 +0000
Message-ID: <390759.rc2072617318@nixpkgs.nixlore.dev>
In-Reply-To: <390759.patch.b8bb358026f6@nixpkgs.nixlore.dev>
References: <390759@nixpkgs.nixlore.dev> <390759.patch.b8bb358026f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390759#discussion_r2072617318
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fancy-cat/package.nix b/pkgs/by-name/fa/fancy-cat/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    description = "PDF viewer for terminals using the Kitty image protocol";
> +    homepage = "https://github.com/freref/fancy-cat";
> +    license = lib.licenses.agpl3Plus;
> +    maintainers = with lib.maintainers; [ ciflire ];
> +    mainProgram = "fancy-cat";
> +    inherit (zig.meta) platforms;
> +  };
> +}

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "fancy-cat";
  version = "0.4.0";

  src = fetchFromGitHub {
    owner = "freref";
    repo = "fancy-cat";
    tag = "v${finalAttrs.version}";
    hash = "sha256-ziHtPfK9GOxKF800kk+kh12Fwh91xbjDYx9wv2pLZWI=";
  };

  patches = [ ./0001-changes.patch ];

  nativeBuildInputs = [
    zig.hook
  ];

  zigBuildFlags = [ "--release=fast" ];

  buildInputs = [
    mupdf
    harfbuzz
    freetype
    jbig2dec
    libjpeg
    openjpeg
    gumbo
    mujs
    libz
  ];

  postPatch = ''
    ln -s ${callPackage ./build.zig.zon.nix { }} $ZIG_GLOBAL_CACHE_DIR/p
  '';

  meta = {
    description = "PDF viewer for terminals using the Kitty image protocol";
    homepage = "https://github.com/freref/fancy-cat";
    license = lib.licenses.agpl3Plus;
    maintainers = with lib.maintainers; [ ciflire ];
    mainProgram = "fancy-cat";
    inherit (zig.meta) platforms;
  };
})
```
