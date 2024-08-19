From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-7_0: init at 7.0.14
Date: Mon, 19 Aug 2024 21:11:33 +0000
Message-ID: <335665.c2297464441@nixpkgs.nixlore.dev>
In-Reply-To: <335665@nixpkgs.nixlore.dev>
References: <335665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335665#issuecomment-2297464441
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage Thank you! Can you link the build logs for Darwin (the failures). Thanks again!

Sure. They all fail in this manner on `darwin`:
```
Running phase: buildPhase
install: skipping file '/dev/fd/63', as it was replaced while being copied
scons build flags: -j8 --release --ssl --wiredtiger=on --js-engine=mozjs --use-sasl-client --disable-warnings-as-errors VARIANT_DIR=nixos --link-model=static MONGO_VERSION=6.0.16 --use-system-boost --use-system-snappy --use-system-yaml --use-system-zlib --use-system-pcre CC=clang CXX=clang++ CCFLAGS=\'-march=armv8-a+crc\' DESTDIR=/nix/store/dalkhxs2b3x8p35kjl86h09nf43kf86j-mongodb-6.0.16
scons: Reading SConscript files ...
PermissionError: [Errno 1] Operation not permitted: '/etc/paths.d':
  File "/private/tmp/nix-build-mongodb-6.0.16.drv-0/source/SConstruct", line 25:
    DefaultEnvironment(tools=[])
  File "/nix/store/qkfl8dz1vq564m9ibnqpzmg77lmq1ad6-scons-4.7.0/lib/python3.11/site-packages/SCons/Defaults.py", line 82:
    _default_env = SCons.Environment.Environment(*args, **kwargs)
  File "/nix/store/qkfl8dz1vq564m9ibnqpzmg77lmq1ad6-scons-4.7.0/lib/python3.11/site-packages/SCons/Environment.py", line 1217:
    platform(self)
  File "/nix/store/qkfl8dz1vq564m9ibnqpzmg77lmq1ad6-scons-4.7.0/lib/python3.11/site-packages/SCons/Platform/__init__.py", line 138:
    return self.generate(*args, **kw)
  File "/nix/store/qkfl8dz1vq564m9ibnqpzmg77lmq1ad6-scons-4.7.0/lib/python3.11/site-packages/SCons/Platform/darwin.py", line 48:
    dirlist = os.listdir('/etc/paths.d')
```
