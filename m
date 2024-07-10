From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.freud: fix build
Date: Wed, 10 Jul 2024 14:03:16 +0000
Message-ID: <326081.rc1672337294@nixpkgs.nixlore.dev>
In-Reply-To: <326081.patch.74ccd6656c68@nixpkgs.nixlore.dev>
References: <326081@nixpkgs.nixlore.dev> <326081.patch.74ccd6656c68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326081#discussion_r1672337294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/freud/default.nix b/pkgs/development/python-modules/freud/default.nix
> @@ -29,6 +31,13 @@ buildPythonPackage rec {
> [...]
>    };
> +  patches = [
> +    # https://github.com/glotzerlab/freud/issues/1269
> +    (fetchpatch {
> +      url = "https://github.com/glotzerlab/freud/commit/8f636e3815737945e45da5b9996b5f69df07c9a5.patch";
> +      hash = "sha256-PLorRrYj16oBWHYzXDq62kECzVTtyr+1Z20DJqTkXxg=";
> +    })
> +  ];

```suggestion

  patches = [
    # https://github.com/glotzerlab/freud/issues/1269
    (fetchpatch {
      url = "https://github.com/glotzerlab/freud/commit/8f636e3815737945e45da5b9996b5f69df07c9a5.patch";
      hash = "sha256-PLorRrYj16oBWHYzXDq62kECzVTtyr+1Z20DJqTkXxg=";
    })
  ];

```
