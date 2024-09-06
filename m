From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] silx: init at 2.1.1, fabio: init at 24.4.0
Date: Fri, 06 Sep 2024 07:57:41 +0000
Message-ID: <340000.rc1746671923@nixpkgs.nixlore.dev>
In-Reply-To: <340000.patch.d887275508bb@nixpkgs.nixlore.dev>
References: <340000@nixpkgs.nixlore.dev> <340000.patch.d887275508bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340000#discussion_r1746671923
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fabio/default.nix b/pkgs/development/python-modules/fabio/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    python3Packages.cython
> +    python3Packages.meson-python
> +    ninja
> +  ];
> +
> +  # While building, it tries to run version.py, which has a #!/usr/bin/env python3 shebang
> +  postPatch = ''
> +    sed -i 's#/usr/bin/env python3#${python3Packages.python}/bin/python3#' version.py

```suggestion
    patchShebangs --build version.py
```
