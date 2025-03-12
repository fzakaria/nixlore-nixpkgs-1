From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdftowrite: init at 2021.05.03
Date: Wed, 12 Mar 2025 21:47:32 +0000
Message-ID: <377379.rc1992340771@nixpkgs.nixlore.dev>
In-Reply-To: <377379.patch.722d3cb4a8a0@nixpkgs.nixlore.dev>
References: <377379@nixpkgs.nixlore.dev> <377379.patch.722d3cb4a8a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377379#discussion_r1992340771
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdftowrite/package.nix b/pkgs/by-name/pd/pdftowrite/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +    makeWrapper
> +  ];
> +
> +  build-system = [
> +    python3Packages.setuptools
> +    python3Packages.setuptools-scm
> +  ];

```suggestion
  dependencies = [
    python3Packages.shortuuid
    python3Packages.picosvg
  ];

  build-system = [
    python3Packages.setuptools
    python3Packages.setuptools-scm
    makeWrapper
  ];
```
dependencies is only for Python packages. See next comment for giving the program access to the programs.
