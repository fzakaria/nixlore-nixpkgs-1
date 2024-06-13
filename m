From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidocr-onnxruntime: init at 1.3.22
Date: Thu, 13 Jun 2024 09:00:01 +0000
Message-ID: <319053.rc1637853845@nixpkgs.nixlore.dev>
In-Reply-To: <319053.rc1637813208@nixpkgs.nixlore.dev>
References: <319053@nixpkgs.nixlore.dev> <319053.rc1637813208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319053#discussion_r1637853845
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    onnxruntime
> +  ];
> +
> +  # Don't use vendored OpenCV
> +  pythonRemoveDeps = [ "opencv-python" ];
> +
> +  # FIXME: Why isn't this working???
> +  #pythonImportsCheck = [ "rapidocr_onnxruntime" ];

That doesn't quite work with the current setup — tests fail:
```
       > ______________________ ERROR collecting tests/test_ort.py ______________________
       > ImportError while importing test module '/build/source/python/tests/test_ort.py'.
       > Hint: make sure your test modules/packages have valid Python names.
       > Traceback:
       > /nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/importlib/__init__.py:126: in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       > tests/test_ort.py:16: in <module>
       >     from rapidocr_onnxruntime import LoadImageError, RapidOCR
       > rapidocr_onnxruntime/__init__.py:1: in <module>
       >     from .rapidocr_onnxruntime.main import RapidOCR, VisRes
       > E   ModuleNotFoundError: No module named 'rapidocr_onnxruntime.rapidocr_onnxruntime'
```
Or with `from .rapidocr_onnxruntime.main import RapidOCR, VisRes`:
```
       > ______________________ ERROR collecting tests/test_ort.py ______________________
       > ImportError while importing test module '/build/source/python/tests/test_ort.py'.
       > Hint: make sure your test modules/packages have valid Python names.
       > Traceback:
       > /nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/importlib/__init__.py:126: in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       > tests/test_ort.py:16: in <module>
       >     from rapidocr_onnxruntime import LoadImageError, RapidOCR
       > E   ImportError: cannot import name 'LoadImageError' from 'rapidocr_onnxruntime' (/build/source/python/rapidocr_onnxruntime/__init__.py)
```
