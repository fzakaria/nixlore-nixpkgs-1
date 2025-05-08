From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.depyf: 0.18.0 -> 0.19.0
Date: Thu, 08 May 2025 09:04:14 +0000
Message-ID: <405165.c2862308397@nixpkgs.nixlore.dev>
In-Reply-To: <405165@nixpkgs.nixlore.dev>
References: <405165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405165#issuecomment-2862308397
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with:
```
_____________ ERROR collecting tests/test_pytorch/test_pytorch.py ______________
tests/test_pytorch/test_pytorch.py:65: in <module>
    with depyf.debug():
/nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10/lib/python3.12/contextlib.py:137: in __enter__
    return next(self.gen)
/nix/store/kv4fs6wa7w9kygsv4w6wz44mzh5vkixv-python3.12-depyf-0.19.0/lib/python3.12/site-packages/depyf/explain/enable_debugging.py:249: in debug
    yield
/nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10/lib/python3.12/bdb.py:100: in trace_dispatch
    return self.dispatch_line(frame)
/nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10/lib/python3.12/bdb.py:125: in dispatch_line
    if self.quitting: raise BdbQuit
E   bdb.BdbQuit
------------------------------- Captured stdout --------------------------------
`depyf` places a breakpoint here to pause the program. You can check the full source code in files with prefix `full_code_for_` in /build/source/depyf_output/debug_function_eager_without_dynamic_shape_without_grad first, and set breakpoints in their separate files according to the function name. Then continue your debugging.
```
