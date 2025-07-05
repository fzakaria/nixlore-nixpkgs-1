From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] [python312Packages.]onnxruntime: 1.21.0 -> 1.22.0
Date: Sat, 05 Jul 2025 09:56:51 +0000
Message-ID: <421711.c3038652450@nixpkgs.nixlore.dev>
In-Reply-To: <421711@nixpkgs.nixlore.dev>
References: <421711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421711#issuecomment-3038652450
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @GaetanLepage I've checked on `git describe 25.05-3338-ga671cbbbe767` and at least `aider-chat-full` builds, while i am also trying other packages that are listed as failed in nixpkgs review
> 
> Have you seen any regression?

looks like `tinygrad` is broken with this PR, but builds on release-25.05

```
error: builder for '/nix/store/i7bg7526bdkmdng292ap1jkar032p899-python3.12-tinygrad-0.10.2.drv' failed with exit code 1;
       last 25 log lines:
       >
       > test/test_transcendental.py::TestFromFuzzer::test_log2
       >   /build/source/test/test_transcendental.py:100: RuntimeWarning: overflow encountered in cast
       >     _test_value(fmin * scale)
       >
       > test/test_transcendental.py::TestFromFuzzer::test_log2
       >   /build/source/test/test_transcendental.py:101: RuntimeWarning: overflow encountered in cast
       >     _test_value(-fmin * scale)
       >
       > test/test_transcendental.py::TestFromFuzzer::test_log2
       >   /build/source/test/test_transcendental.py:97: RuntimeWarning: divide by zero encountered in log2
       >     np.testing.assert_allclose(Tensor([n], dtype=dtype).log2().numpy(), np.log2(np.array([n], dtype=_to_np_dtype(dtype))), atol=ulp, rtol=1e-5)
       >
       > test/unit/test_disk_cache.py::DiskCache::test_putotherprocess
       >   /nix/store/h097imm3w6dpx10qynrd2sz9fks2wbq8-python3-3.12.11/lib/python3.12/multiprocessing/popen_fork.py:66: DeprecationWarning: This process (pid=460) is multi-threaded, use of fork() may lead to deadlocks in the child.
       >     self.pid = os.fork()
       >
       > test/unit/test_disk_cache.py::DiskCache::test_getotherprocess
       >   /nix/store/h097imm3w6dpx10qynrd2sz9fks2wbq8-python3-3.12.11/lib/python3.12/multiprocessing/popen_fork.py:66: DeprecationWarning: This process (pid=496) is multi-threaded, use of fork() may lead to deadlocks in the child.
       >     self.pid = os.fork()
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED test/test_schedule.py::TestSchedule::test_conv2d_half - RuntimeError: DNNL does not support bf16/f16 backward on the platform with avx2_vnni_2
       > = 1 failed, 2317 passed, 356 skipped, 51 xfailed, 19 warnings in 202.44s (0:03:22) =
       For full logs, run:
         nix log /nix/store/i7bg7526bdkmdng292ap1jkar032p899-python3.12-tinygrad-0.10.2.drv

```
