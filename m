From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdpls: init at unstable-2025-08-06
Date: Sat, 01 Mar 2025 21:05:54 +0000
Message-ID: <374108.c2692419477@nixpkgs.nixlore.dev>
In-Reply-To: <374108@nixpkgs.nixlore.dev>
References: <374108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374108#issuecomment-2692419477
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tried to use `useFetchCargoVendor` option but it gave me `KeyError: 'checksum'` error
> should i just add `useFetchCargoVendor = false;`?

I have no idea, maybe someone from @NixOS/rust can help.
```sh
mdpls> Running phase: buildPhase
mdpls> Skipping local dependency: mdpls
mdpls> multiprocessing.pool.RemoteTraceback:
mdpls> """
mdpls> Traceback (most recent call last):
mdpls>   File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/multiprocessing/pool.py", line 125, in worker
mdpls>     result = (True, func(*args, **kwds))
mdpls>                     ^^^^^^^^^^^^^^^^^^^
mdpls>   File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/multiprocessing/pool.py", line 51, in starmapstar
mdpls>     return list(itertools.starmap(args[0], args[1]))
mdpls>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
mdpls>   File "/nix/store/7jp5riwpvs1qas6qkgk210wnmzwdm8xm-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 80, in download_tarball
mdpls>     expected_checksum = pkg["checksum"]
mdpls>                         ~~~^^^^^^^^^^^^
mdpls> KeyError: 'checksum'
mdpls> """
```
