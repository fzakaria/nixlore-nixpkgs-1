From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.faiss (on Darwin)
Date: Mon, 09 Sep 2024 18:43:58 +0000
Message-ID: <340842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340842
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. On Darwin...
2. build `python312Packages.faiss`
3. Observe:
```sh
make: *** [Makefile:208: swigfaiss] Error 2
error: builder for '/nix/store/mbr9lq6ppqzws7q2qv6s70fhrhrzjl3z-faiss-1.8.0.drv' failed with exit code 2;
       last 10 log lines:
       >         return SWIG_NewPointerObj(data, SWIGTYPE_p_unsigned_long, 0);
       >                                         ^
       > /tmp/nix-build-faiss-1.8.0.drv-0/source/build/faiss/python/CMakeFiles/swigfaiss.dir/swigfaissPYTHON_wrap.cxx:5095:41: error: use of undeclared identifier 'SWIGTYPE_p_long'
       >         return SWIG_NewPointerObj(data, SWIGTYPE_p_long, 0);
       >                                         ^
       > 2 errors generated.
       > make[3]: *** [faiss/python/CMakeFiles/swigfaiss.dir/build.make:76: faiss/python/CMakeFiles/swigfaiss.dir/CMakeFiles/swigfaiss.dir/swigfaissPYTHON_wrap.cxx.o] Error 1
       > make[2]: *** [CMakeFiles/Makefile2:269: faiss/python/CMakeFiles/swigfaiss.dir/all] Error 2
       > make[1]: *** [CMakeFiles/Makefile2:276: faiss/python/CMakeFiles/swigfaiss.dir/rule] Error 2
       > make: *** [Makefile:208: swigfaiss] Error 2
       For full logs, run 'nix log /nix/store/mbr9lq6ppqzws7q2qv6s70fhrhrzjl3z-faiss-1.8.0.drv'.
error: 1 dependencies of derivation '/nix/store/wnjfqxjfakg3m3ymdf9bf661zm3rzxq2-python3.12-faiss-1.8.0.drv' failed to build
```

This is a known issue when swig generates Darwin code: https://github.com/swig/swig/issues/2864
Faiss accepted a patch for the next release: https://github.com/facebookresearch/faiss/commit/bd22c936e108d4551648435764b126aef40b4530

### Notify maintainers

@SomeoneSerge 
cc: @natsukium 


### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340842
