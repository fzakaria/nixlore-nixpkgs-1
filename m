From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdftowrite: init at 2021.05.03
Date: Wed, 12 Mar 2025 21:49:14 +0000
Message-ID: <377379.rc1992343550@nixpkgs.nixlore.dev>
In-Reply-To: <377379.patch.722d3cb4a8a0@nixpkgs.nixlore.dev>
References: <377379@nixpkgs.nixlore.dev> <377379.patch.722d3cb4a8a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377379#discussion_r1992343550
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdftowrite/package.nix b/pkgs/by-name/pd/pdftowrite/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  # fix inkscape flag (see https://gitlab.com/inkscape/inkscape/-/issues/4536)
> +  patches = [
> +    ./inkscape-unknown-option-pdf-page.patch
> +  ];
> +
> +  # prevent inkscape shananigans (see https://gitlab.com/inkscape/inkscape/-/issues/4716)
> +  postInstall = ''
> +    wrapProgram $out/bin/pdftowrite --set SELF_CALL=xxx

```suggestion
    wrapProgram $out/bin/pdftowrite --set SELF_CALL=xxx \
      --prefix PATH : '${lib.makeBinPath [ # shared
    gzip
    # pdftowrite
    poppler-utils
    inkscape
    ghostscript
    imagemagick
    libxml2
    libxslt
    ] }'
```
And similar for the other program. (make sure to run nixfmt again)
