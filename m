From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.soundfile: 0.12.1 -> 0.13.1
Date: Tue, 07 Jan 2025 14:53:04 +0000
Message-ID: <371712.c2575495606@nixpkgs.nixlore.dev>
In-Reply-To: <371712@nixpkgs.nixlore.dev>
References: <371712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371712#issuecomment-2575495606
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests of `python312Packages.librosa.x86_64-linux` failed.

```
error: builder for '/nix/store/lvs7dppdij3kxsag8dlg7k8ypxx0zk01-python3.12-librosa-0.10.2.post1.drv' failed with exit code 1;
       last 25 log lines:
       > FAILED tests/test_core.py::test_stream[as_string-float64-999.0-1.0-0.0-False-hop_length1-1024-block_length1] - assert 22050 == np.int64(30720)
       > FAILED tests/test_core.py::test_stream[as_string-float64-999.0-1.0-0.0-False-hop_length1-frame_length1-block_length1] - assert 22050 == np.int64(31744)
       > FAILED tests/test_core.py::test_stream[as_string-float64-999.0-1.0-0.0-True-hop_length1-1024-block_length1] - assert 22050 == np.int64(30720)
       > FAILED tests/test_core.py::test_stream[as_string-float64-999.0-1.0-0.0-True-hop_length1-frame_length1-block_length1] - assert 22050 == np.int64(31744)
       > FAILED tests/test_core.py::test_stream[as_string-float64-999.0-1.0-2.0-False-hop_length1-1024-block_length1] - assert 22050 == np.int64(30720)
       > FAILED tests/test_core.py::test_stream[as_string-float64-999.0-1.0-2.0-False-hop_length1-frame_length1-block_length1] - assert 22050 == np.int64(31744)
       > FAILED tests/test_core.py::test_stream[as_string-float64-999.0-1.0-2.0-True-hop_length1-1024-block_length1] - assert 22050 == np.int64(30720)
       > FAILED tests/test_core.py::test_stream[as_string-float64-999.0-1.0-2.0-True-hop_length1-frame_length1-block_length1] - assert 22050 == np.int64(31744)
       > FAILED tests/test_core.py::test_stream[as_sfo-float32-999.0-1.0-0.0-False-hop_length1-1024-block_length1] - assert 22050 == np.int64(30720)
       > FAILED tests/test_core.py::test_stream[as_sfo-float32-999.0-1.0-0.0-False-hop_length1-frame_length1-block_length1] - assert 22050 == np.int64(31744)
       > FAILED tests/test_core.py::test_stream[as_sfo-float32-999.0-1.0-0.0-True-hop_length1-1024-block_length1] - assert 22050 == np.int64(30720)
       > FAILED tests/test_core.py::test_stream[as_sfo-float32-999.0-1.0-0.0-True-hop_length1-frame_length1-block_length1] - assert 22050 == np.int64(31744)
       > FAILED tests/test_core.py::test_stream[as_sfo-float32-999.0-1.0-2.0-False-hop_length1-1024-block_length1] - assert 22050 == np.int64(30720)
       > FAILED tests/test_core.py::test_stream[as_sfo-float32-999.0-1.0-2.0-False-hop_length1-frame_length1-block_length1] - assert 22050 == np.int64(31744)
       > FAILED tests/test_core.py::test_stream[as_sfo-float32-999.0-1.0-2.0-True-hop_length1-1024-block_length1] - assert 22050 == np.int64(30720)
       > FAILED tests/test_core.py::test_stream[as_sfo-float32-999.0-1.0-2.0-True-hop_length1-frame_length1-block_length1] - assert 22050 == np.int64(31744)
       > FAILED tests/test_core.py::test_stream[as_sfo-float64-999.0-1.0-0.0-False-hop_length1-1024-block_length1] - assert 22050 == np.int64(30720)
       > FAILED tests/test_core.py::test_stream[as_sfo-float64-999.0-1.0-0.0-False-hop_length1-frame_length1-block_length1] - assert 22050 == np.int64(31744)
       > FAILED tests/test_core.py::test_stream[as_sfo-float64-999.0-1.0-0.0-True-hop_length1-1024-block_length1] - assert 22050 == np.int64(30720)
       > FAILED tests/test_core.py::test_stream[as_sfo-float64-999.0-1.0-0.0-True-hop_length1-frame_length1-block_length1] - assert 22050 == np.int64(31744)
       > FAILED tests/test_core.py::test_stream[as_sfo-float64-999.0-1.0-2.0-False-hop_length1-1024-block_length1] - assert 22050 == np.int64(30720)
       > FAILED tests/test_core.py::test_stream[as_sfo-float64-999.0-1.0-2.0-False-hop_length1-frame_length1-block_length1] - assert 22050 == np.int64(31744)
       > FAILED tests/test_core.py::test_stream[as_sfo-float64-999.0-1.0-2.0-True-hop_length1-1024-block_length1] - assert 22050 == np.int64(30720)
       > FAILED tests/test_core.py::test_stream[as_sfo-float64-999.0-1.0-2.0-True-hop_length1-frame_length1-block_length1] - assert 22050 == np.int64(31744)
       > = 48 failed, 13925 passed, 2 skipped, 47 deselected, 522 xfailed, 19 warnings in 458.32s (0:07:38) =
```

Hydra builds fine https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.librosa.x86_64-linux
