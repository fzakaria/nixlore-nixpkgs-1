From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctr: init at 0.7.0. Also dependencies mplcursors and pypdfium2
Date: Sun, 19 Nov 2023 18:12:31 +0000
Message-ID: <265735.rc1398469527@nixpkgs.nixlore.dev>
In-Reply-To: <265735.patch.a21d9b3da0b6@nixpkgs.nixlore.dev>
References: <265735@nixpkgs.nixlore.dev> <265735.patch.a21d9b3da0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265735#discussion_r1398469527
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/bin.nix b/pkgs/development/python-modules/pypdfium2/bin.nix
> @@ -0,0 +1,147 @@
> [...]
> +    url = "https://github.com/bblanchon/pdfium-binaries/releases/download/chromium/${toString pdfiumVersion_build}/pdfium-${pdfium.platformFileInfix}.tgz";
> +    hash = pdfium.hash;
> +  });
> +
> +  pdfium-bin = runCommand "pdfium-bin" {} ''
> +    mkdir "$out"
> +    tar xf "${pdfiumPrebuiltTar}" --directory "$out"
> +  '';

```suggestion
  pdfiumPrebuiltTar = (fetchzip {
    url = "https://github.com/bblanchon/pdfium-binaries/releases/download/chromium/${toString pdfiumVersion_build}/pdfium-${pdfium.platformFileInfix}.tgz";
    hash = pdfium.hash;
    stripRoot = false;
  };
```
