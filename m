From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openmpi: 4.1.5 -> 4.1.6 and pmix: 3.2.4 -> 5.0.1
Date: Wed, 25 Oct 2023 21:25:46 +0000
Message-ID: <262965.c1780078831@nixpkgs.nixlore.dev>
In-Reply-To: <262965@nixpkgs.nixlore.dev>
References: <262965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262965#issuecomment-1780078831
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may want to take a look at pyslurm. Probably here:
https://github.com/NixOS/nixpkgs/blob/75a52265bda7fd25e06e3a67dee3f0354e73243c/pkgs/development/python-modules/pyslurm/default.nix#L25

```console
INFO: running build_ext
INFO: building 'pyslurm.settings' extension
INFO: creating build
INFO: creating build/temp.linux-x86_64-cpython-310
INFO: creating build/temp.linux-x86_64-cpython-310/pyslurm
INFO: gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/pgvy92m2rk4sw656nzsrz9lixarkw8z1-libxcrypt-4.4.36/include -fPIC -I/nix/store/zz84rik09vh1fmc4lrvhk7xpkz2c53c2-slurm-23.02.6.>
INFO: creating build/lib.linux-x86_64-cpython-310
INFO: creating build/lib.linux-x86_64-cpython-310/pyslurm
INFO: gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.5.0/lib -L/nix/sto>
INFO: building 'pyslurm.api' extension
INFO: gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/pgvy92m2rk4sw656nzsrz9lixarkw8z1-libxcrypt-4.4.36/include -fPIC -I/nix/store/zz84rik09vh1fmc4lrvhk7xpkz2c53c2-slurm-23.02.6.>
INFO: gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.5.0/lib -L/nix/sto>
INFO: building 'pyslurm.pyslurm' extension
INFO: gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/pgvy92m2rk4sw656nzsrz9lixarkw8z1-libxcrypt-4.4.36/include -fPIC -Ipyslurm -I/nix/store/zz84rik09vh1fmc4lrvhk7xpkz2c53c2-slur>
pyslurm/pyslurm.c: In function ‘__pyx_pymod_exec_pyslurm’:
pyslurm/pyslurm.c:90547:40: error: ‘KILL_JOB_ARRAY’ undeclared (first use in this function); did you mean ‘KILL_JOB_RESV’?
90547 |   __pyx_t_2 = __Pyx_PyInt_From_uint8_t(KILL_JOB_ARRAY); if (unlikely(!__pyx_t_2)) __PYX_ERR(7, 412, __pyx_L1_error)
      |                                        ^~~~~~~~~~~~~~
      |                                        KILL_JOB_RESV
pyslurm/pyslurm.c:90547:40: note: each undeclared identifier is reported only once for each function it appears in
error: command '/nix/store/zlzz2z48s7ry0hkl55xiqp5a73b4mzrg-gcc-wrapper-12.3.0/bin/gcc' failed with exit code 1
/nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
```
