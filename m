From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: fix includedir in pkg-config file
Date: Mon, 05 Feb 2024 11:01:00 +0000
Message-ID: <272809.r1862434289@nixpkgs.nixlore.dev>
In-Reply-To: <272809@nixpkgs.nixlore.dev>
References: <272809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272809#pullrequestreview-1862434289
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

pkg-config file LGTM.

```
[nix-shell:~/Development/nixpkgs]$ pkg-config --modversion mupdf
1.23.5

[nix-shell:~/Development/nixpkgs]$ pkg-config --variable=includedir mupdf
/nix/store/9k7v3h2ykh92bahprg04y1cngpri7dpv-mupdf-1.23.5-dev/include

[nix-shell:~/Development/nixpkgs]$ pkg-config --variable=libdir mupdf
/nix/store/qs7s1r5z3k2nb7c4c31k3k4zs7bz6h4h-mupdf-1.23.5/lib

[nix-shell:~/Development/nixpkgs]$ pkg-config --cflags mupdf
-I/nix/store/9k7v3h2ykh92bahprg04y1cngpri7dpv-mupdf-1.23.5-dev/include

[nix-shell:~/Development/nixpkgs]$ pkg-config --libs mupdf
-L/nix/store/qs7s1r5z3k2nb7c4c31k3k4zs7bz6h4h-mupdf-1.23.5/lib -lmupdf
```

Checked `zathura`, whose mupdf plugin should use this pkg-config file, which builds fine on x86_64-linux.

CI failures seem unrelated: Timeouts in LLVM on Darwin, aarch64-linux dies in some dependency.
```
FAILED tests/cover/test_charmap.py::test_uses_cached_charmap - FileNotFoundError: [Errno 2] No such file or directory
[...]
error: builder for '/nix/store/7a7rm9mqrma4g9d0dikr10i826z177bs-python3.11-hypothesis-6.91.0.drv' failed with exit code 1;
```

---

`mupdf_1_17` is theoretically in need of a similar fix, but prolly not worth the effort:
```nix
    knownVulnerabilities = [
      "CVE-2020-26519: denial of service when parsing JBIG2"
      "CVE-2017-5991: NULL pointer dereference"
    ];
```

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
