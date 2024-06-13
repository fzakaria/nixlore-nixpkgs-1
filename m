From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidocr-onnxruntime: init at 1.3.22
Date: Thu, 13 Jun 2024 09:59:57 +0000
Message-ID: <319053.rc1637938516@nixpkgs.nixlore.dev>
In-Reply-To: <319053.rc1637927181@nixpkgs.nixlore.dev>
References: <319053@nixpkgs.nixlore.dev> <319053.rc1637927181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319053#discussion_r1637938516
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pythonRelaxDepsHook
> +    pytestCheckHook
> +  ];
> +
> +  build-system = [ setuptools ];
> +

before
```shell
$ cat /tmp/nix-build-python3.11-rapidocr-onnxruntime-1.3.22.drv-2/source/python/rapidocr_onnxruntime/__init__.py 
from .rapidocr_onnxruntime.main import RapidOCR, VisRes
```

after
```shell
$ cat /tmp/nix-build-python3.11-rapidocr-onnxruntime-1.3.22.drv-3/source/python/rapidocr_onnxruntime/rapidocr_onnxruntime/__init__.py 
# -*- encoding: utf-8 -*-
# @Author: SWHL
# @Contact: liekkaskono@163.com
from .main import RapidOCR
from .utils import LoadImageError, VisRes
```
