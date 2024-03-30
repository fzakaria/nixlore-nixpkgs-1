From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3Packages.bidict` on darwin
Date: Sat, 30 Mar 2024 16:28:06 +0000
Message-ID: <299933.c2028226268@nixpkgs.nixlore.dev>
In-Reply-To: <299933@nixpkgs.nixlore.dev>
References: <299933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299933#issuecomment-2028226268
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build that passed 4 days ago used `pytest.ini` as `ConfigFile` and the `rootdir` also wasn’t pointing to `/dev`, here’s a snippet from the logs:
```sh
platform darwin -- Python 3.11.8, pytest-8.0.2, pluggy-1.4.0 -- /nix/store/c05vbvkjxarxkws9zkwrcwrzlsx9nd68-python3-3.11.8/bin/python3.11
cachedir: .pytest_cache
hypothesis profile 'default' -> database=DirectoryBasedExampleDatabase(PosixPath('/private/tmp/nix-build-python3.11-bidict-0.23.1.drv-0/source/.hypothesis/examples'))
benchmark: 4.0.0 (defaults: timer=time.perf_counter disable_gc=True min_rounds=5 min_time=0.000005 max_time=1.0 calibration_precision=10 warmup=False warmup_iterations=100000)
rootdir: /private/tmp/nix-build-python3.11-bidict-0.23.1.drv-0/source
configfile: pytest.ini
testpaths: bidict, tests, docs
plugins: hypothesis-6.98.17, xdist-3.5.0, benchmark-4.0.0
```

The log file: https://cache.nixos.org/log/y8yl83syh1wdm6y6sigdw03pz4m78mvz-python3.11-bidict-0.23.1.drv

But the latest build which failed, had `rootDir` set to `/dev` and `configFile` set to `null`.
