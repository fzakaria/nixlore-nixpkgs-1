From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python311Packages.primecountpy|pplpy: fix cython_3
Date: Sat, 20 Jan 2024 11:42:09 +0000
Message-ID: <282301.c1902073271@nixpkgs.nixlore.dev>
In-Reply-To: <282301@nixpkgs.nixlore.dev>
References: <282301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282301#issuecomment-1902073271
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python311Packages.cypari2 still fails to build:

```
error: builder for '/nix/store/smr35vvqlbm2d6x7pc2plmr35mfcrzc4-python3.11-cypari2-2.1.3.drv' failed with exit code 1;
       last 10 log lines:
       >     cmd_obj.run()
       >   File "setup.py", line 46, in run
       >     self.distribution.ext_modules[:] = cythonize(
       >                                        ^^^^^^^^^^
       >   File "/nix/store/xx59gyk65a4s5vrmql8dyddx69dbvwfi-python3.11-cython-3.0.6/lib/python3.11/site-packages/Cython/Build/Dependencies.py", line 1154, in cythonize
       >     cythonize_one(*args)
       >   File "/nix/store/xx59gyk65a4s5vrmql8dyddx69dbvwfi-python3.11-cython-3.0.6/lib/python3.11/site-packages/Cython/Build/Dependencies.py", line 1321, in cythonize_one
       >     raise CompileError(None, pyx_file)
       > Cython.Compiler.Errors.CompileError: cypari2/handle_error.pyx
       > /nix/store/v5irq7wvkr7kih0hhnch5nnv2dcq8c4f-stdenv-linux/setup: line 1557: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/smr35vvqlbm2d6x7pc2plmr35mfcrzc4-python3.11-cypari2-2.1.3.drv'.
error: 1 dependencies of derivation '/nix/store/clvh0lb18jwlpx1ifsgvipyayhmk6p9j-python3.11-sagelib-10.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/88c955flj6rfqkvfx4rin6vj0f1n1qaz-python3-3.11.7-env.drv' failed to build
error: 2 dependencies of derivation '/nix/store/alba95356hxly0j7ablyychpjsply8j3-sage-env.drv' failed to build
error: 2 dependencies of derivation '/nix/store/86jhyl4kx1hd1qv8mjxc5ky8w08p2hka-sage-with-env-10.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zkv5y1ipcffdw4y2xrrqpygmgjabcpjv-jupyter-kernels.drv' failed to build
error: 1 dependencies of derivation '/nix/store/aa398vvx8kmy6vh7qmrahpwwjh7ak8m7-sage-tests-10.0.drv' failed to build
error: 3 dependencies of derivation '/nix/store/kardb2s19vjm62hd0dl4c7drzx95z0x1-sage-10.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/2ylkrvq00yzyij22msg8jpbmx80sw2b7-sagedoc-10.0.drv' failed to build
error: 4 dependencies of derivation '/nix/store/h54qlyqy696v15sby3c70s8gxsz4q4b7-sage-10.0.drv' failed to build
error: interrupted by the user
$ git worktree remove -f /home/hellwolf/.cache/nixpkgs-review/pr-282301-3/nixpkgs
```
