From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] rPackages, R: R 4.3.3 -> 4.4.1 and bump rPackages
Date: Mon, 10 Jun 2024 20:05:01 +0000
Message-ID: <315015.c2159189824@nixpkgs.nixlore.dev>
In-Reply-To: <315015@nixpkgs.nixlore.dev>
References: <315015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315015#issuecomment-2159189824
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compiling rpy2 without optimizations, I got the following error:
```
Exception ignored from cffi callback <function _handler_wrap at 0x6594220>:
Traceback (most recent call last):
  File "/nix/store/pwi3r33c8xhic5011a5kcxp7q4h6ic6q-python3-3.11.9-env/lib/python3.11/site-packages/rpy2/rinterface_lib/_rinterface_capi.py", line 690, in _handler_wrap
AttributeError: 'set' object has no attribute 'rlib'
```
I can't yet see how `openrlib` can be a set at [_rinterface_capi:690](https://github.com/rpy2/rpy2/blob/RELEASE_3_5_16/rpy2/rinterface_lib/_rinterface_capi.py#L690), but I will keep thinking.
