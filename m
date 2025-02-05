From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tinygrad: 0.10.0 -> 0.10.2
Date: Wed, 05 Feb 2025 10:00:56 +0000
Message-ID: <379553.c2636268283@nixpkgs.nixlore.dev>
In-Reply-To: <379553@nixpkgs.nixlore.dev>
References: <379553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379553#issuecomment-2636268283
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tinygrad/tinygrad/pull/8268 has made it mandatory to import `tinygrad.runtime.support.compiler_cuda.PTX` in `test/test_tensor.py`.
It is then now necessary for `libnvrtc.so` to be available when running these tests.
As we don't patch `libnvrtc.so` when `cudaSupport` is disabled, the tests fail at import time:
```
ERROR test/test_tensor.py - RuntimeError: `libnvrtc.so` not found
```
