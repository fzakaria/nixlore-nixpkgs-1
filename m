From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ghostscript: init at 0.7
Date: Sat, 26 Apr 2025 22:05:34 +0000
Message-ID: <401502.c2832650535@nixpkgs.nixlore.dev>
In-Reply-To: <401502@nixpkgs.nixlore.dev>
References: <401502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401502#issuecomment-2832650535
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on darwin with:
```
RuntimeError: Can not find Ghostscript library (libgs)
```
```
Traceback (most recent call last):
  File "/nix/store/rxc43cyyzhsm3csm76vnq505i1gvpy52-python3.12-ghostscript-0.7/lib/python3.12/site-packages/ghostscript/_gsprint.py", line 524, in <module>
    libgs = cdll.LoadLibrary("/nix/store/6hm8hc67pl8cpr5wnypd7hz5fq2fm414-ghostscript-10.05.0/lib/libgs.so")
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xzjghvsg4fhr2vv6h4scihsdrgk4i76w-python3-3.12.9/lib/python3.12/ctypes/__init__.py", line 460, in LoadLibrary
    return self._dlltype(name)
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xzjghvsg4fhr2vv6h4scihsdrgk4i76w-python3-3.12.9/lib/python3.12/ctypes/__init__.py", line 379, in __init__
    self._handle = _dlopen(self._name, mode)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^
OSError: dlopen(/nix/store/6hm8hc67pl8cpr5wnypd7hz5fq2fm414-ghostscript-10.05.0/lib/libgs.so, 0x0006): tried: '/nix/store/6hm8hc67pl8cpr5wnypd7hz5fq2fm414-ghostscript-10.05.0/lib/libgs.so' (no such file)
```
