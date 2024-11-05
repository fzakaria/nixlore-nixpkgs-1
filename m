From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nzportable: init at 2.0.0-indev+20241012190425
Date: Tue, 05 Nov 2024 13:48:26 +0000
Message-ID: <312424.rc1829385655@nixpkgs.nixlore.dev>
In-Reply-To: <312424.rc1829020029@nixpkgs.nixlore.dev>
References: <312424@nixpkgs.nixlore.dev> <312424.rc1829020029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312424#discussion_r1829385655
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastcrc/default.nix b/pkgs/development/python-modules/fastcrc/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit src;
> +    name = "${pname}-${version}";
> +    hash = "sha256-HSYntwCIHtfAaIdEqw7kofO3lpeYcCiGlafOgI5K7mk=";
> +  };
> +

The tests don't seem to work (even though the import check does)... I'm not too familiar with Maturin so maybe something about the import paths are messed up?
```console
       > ____________________ ERROR collecting tests/test_fastcrc.py ____________________
       > ImportError while importing test module '/build/source/tests/test_fastcrc.py'.
       > Hint: make sure your test modules/packages have valid Python names.
       > Traceback:
       > /nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/lib/python3.12/importlib/__init__.py:90: in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       > tests/test_fastcrc.py:3: in <module>
       >     from fastcrc import crc8, crc16, crc32, crc64
       > fastcrc/__init__.py:1: in <module>
       >     from . import crc8, crc16, crc32, crc64
       > fastcrc/crc8.py:6: in <module>
       >     from .fastcrc import crc_8_autosar as _crc_8_autosar
       > E   ModuleNotFoundError: No module named 'fastcrc.fastcrc'
```
