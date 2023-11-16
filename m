From: "jwr-42" <jwr-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [23.05] Build failure: python3.10-jupyter-server
Date: Thu, 16 Nov 2023 16:08:01 +0000
Message-ID: <267916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267916
X-GitHub-Login: jwr-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build python3.10-jupyter-server

### Build log

```
building '/nix/store/crxnqidkwkgxm9s7ahkhvilx1cisrki6-python3.10-jupyter-server-2.0.6.drv'...
error: builder for '/nix/store/crxnqidkwkgxm9s7ahkhvilx1cisrki6-python3.10-jupyter-server-2.0.6.drv' failed with exit code 1;
       last 10 log lines:
       >     pyfuncitem.obj(**testargs)
       >   File "/build/jupyter_server-2.0.6/tests/extension/test_launch.py", line 115, in test_token_file
       >     launch_instance(add_token=False)
       >   File "/build/jupyter_server-2.0.6/tests/extension/test_launch.py", line 83, in _run_in_subprocess
       >     wait_up(url, check=lambda: process.poll() is None)
       >   File "/build/jupyter_server-2.0.6/tests/extension/test_launch.py", line 40, in wait_up
       >     time.sleep(interval)
       >
       >  Timeout
       > /nix/store/gv2cl6qvvslz5h15vqd89f1rpvrdg5yc-stdenv-linux/setup: line 1604: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/crxnqidkwkgxm9s7ahkhvilx1cisrki6-python3.10-jupyter-server-2.0.6.drv'.
error: 1 dependencies of derivation '/nix/store/xrsd0yj3cwww61kfwl5ypwjrkbl3qvvm-python3-3.10.13-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wrq7h0rfcrd3ajv0l8jdr4ldjal7s0dr-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xplrny9gix16b24q0kfymx4pvgj6g894-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4k4sdbxhkfwq2xj7y9xy8jr6jrmxjis7-nixos-system-cobalt-23.05.20231114.d4b5a67.drv' failed to build
```

Full build log here: https://paste.sr.ht/~jwr/605b829a9f0c61812bd1ff409708897029240ef6

### Additional context

I have the jupyter package in my system flake and it has worked fine up until recently.  I'm guessing jupyter-server is brought in as a dependency.  I have tried bisecting the issue and I believe the problem occurred between rev c41b26e688ff139e009e756a9b88c2760dfa8350 and fa9c4e560ee2b062c9ae38c75e499620f8cbf6a8.  I may be wrong on this as I'm still learning my way around nixos. 

### Notify maintainers
@fridh @elohmeier

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.0, NixOS, 23.05 (Stoat), 23.05.20231106.41de143`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267916
