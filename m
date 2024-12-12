From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocrodjvu: init at 0.13.2
Date: Thu, 12 Dec 2024 09:07:54 +0000
Message-ID: <277773.rc1881666576@nixpkgs.nixlore.dev>
In-Reply-To: <277773.patch.805d7318fe4a@nixpkgs.nixlore.dev>
References: <277773@nixpkgs.nixlore.dev> <277773.patch.805d7318fe4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277773#discussion_r1881666576
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocrodjvu/package.nix b/pkgs/by-name/oc/ocrodjvu/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    ++ lib.optional withOcrad ocrad;
> +
> +  dependencies = with python3Packages; [
> +    lxml
> +    python-djvulibre
> +  ];
> +
> +  nativeCheckInputs = [ python3Packages.unittestCheckHook ];

```suggestion
  build-system =
    with python3Packages;
    [
      setuptools
    ]
    ++ lib.optional withCuneiform cuneiform
    ++ lib.optional withGocr gocr
    ++ lib.optional withOcrad ocrad;

  dependencies = with python3Packages; [
    lxml
    python-djvulibre
    pyicu
    html5lib
  ];

  nativeCheckInputs = [
    python3Packages.unittestCheckHook
    python3Packages.pillow
    djvulibre
    glibcLocales
    libxml2
    libxml2Python
    tesseract5
  ];
```
Checked again which packages are required to build / test / run.
