From: "cezdro" <cezdro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kas: No such file or directory: 'git'
Date: Fri, 21 Feb 2025 12:03:55 +0000
Message-ID: <383907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383907
X-GitHub-Login: cezdro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Even if git is in `$PATH`, kas doesn't detect it. I tried using `overridePythonAttrs` to add git to `dependencies`, but even this did not help. What's makes it even stranger is that kas wrapper adds path to git at the very beginning:

```bash
#! /nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/bash -e
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/akrh5w7n6bwg4mnc1fd1s2v7q1v0f01z-git-minimal-2.47.1/bin'':'/':'}
```

### Steps to reproduce

1. Start a Nix shell: `nix shell nixpkgs#kas`
2. Add an example `.config.yaml`:
   ```yaml
   header:
     version: 14

   machine: qemux86-64
   distro: poky

   target: zlib-native

   repos:
     poky:
       url: https://git.yoctoproject.org/poky.git
       commit: fb91a49387cfb0c8d48303bb3354325ba2a05587
       layers:
         meta:
         meta-poky:
   ```
3. Run `kas build`

### Expected behaviour

Kas builds the project

### Screenshots

_No response_

### Relevant log output

```console
$ kas build
2025-02-21 12:59:46 - INFO     - kas 4.5 started
2025-02-21 12:59:46 - WARNING  - kas: No supported distros found in ['nixos']. No default locales set.
2025-02-21 12:59:46 - INFO     - Cloning repository poky
2025-02-21 12:59:46 - ERROR    - [Errno 2] No such file or directory: 'git'
Traceback (most recent call last):
  File "/nix/store/srmjq4vpcvpmz33ip985vhrjfdz4snq8-kas-4.5/lib/python3.12/site-packages/kas/kas.py", line 205, in main
    kas(sys.argv[1:])
  File "/nix/store/srmjq4vpcvpmz33ip985vhrjfdz4snq8-kas-4.5/lib/python3.12/site-packages/kas/kas.py", line 194, in kas
    plugin.run(args)
  File "/nix/store/srmjq4vpcvpmz33ip985vhrjfdz4snq8-kas-4.5/lib/python3.12/site-packages/kas/plugins/build.py", line 105, in run
    macro.run(ctx, args.skip)
  File "/nix/store/srmjq4vpcvpmz33ip985vhrjfdz4snq8-kas-4.5/lib/python3.12/site-packages/kas/libcmds.py", line 114, in run
    command.execute(ctx)
  File "/nix/store/srmjq4vpcvpmz33ip985vhrjfdz4snq8-kas-4.5/lib/python3.12/site-packages/kas/libcmds.py", line 554, in execute
    repos_fetch(ctx.config.get_repos())
  File "/nix/store/srmjq4vpcvpmz33ip985vhrjfdz4snq8-kas-4.5/lib/python3.12/site-packages/kas/libkas.py", line 202, in repos_fetch
    loop.run_until_complete(asyncio.gather(*tasks))
  File "/nix/store/qrc496n6fsqp4p5m5h8wmw5d5jwyw5mr-python3-3.12.8/lib/python3.12/asyncio/base_events.py", line 686, in run_until_complete
    return future.result()
           ^^^^^^^^^^^^^^^
  File "/nix/store/srmjq4vpcvpmz33ip985vhrjfdz4snq8-kas-4.5/lib/python3.12/site-packages/kas/repos.py", line 312, in fetch_async
    (retc, _) = await run_cmd_async(
                ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/srmjq4vpcvpmz33ip985vhrjfdz4snq8-kas-4.5/lib/python3.12/site-packages/kas/libkas.py", line 139, in run_cmd_async
    raise ex
  File "/nix/store/srmjq4vpcvpmz33ip985vhrjfdz4snq8-kas-4.5/lib/python3.12/site-packages/kas/libkas.py", line 131, in run_cmd_async
    process = await asyncio.create_subprocess_exec(
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qrc496n6fsqp4p5m5h8wmw5d5jwyw5mr-python3-3.12.8/lib/python3.12/asyncio/subprocess.py", line 224, in create_subprocess_exec
    transport, protocol = await loop.subprocess_exec(
                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qrc496n6fsqp4p5m5h8wmw5d5jwyw5mr-python3-3.12.8/lib/python3.12/asyncio/base_events.py", line 1749, in subprocess_exec
    transport = await self._make_subprocess_transport(
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qrc496n6fsqp4p5m5h8wmw5d5jwyw5mr-python3-3.12.8/lib/python3.12/asyncio/unix_events.py", line 211, in _make_subprocess_transport
    transp = _UnixSubprocessTransport(self, protocol, args, shell,
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qrc496n6fsqp4p5m5h8wmw5d5jwyw5mr-python3-3.12.8/lib/python3.12/asyncio/base_subprocess.py", line 36, in __init__
    self._start(args=args, shell=shell, stdin=stdin, stdout=stdout,
  File "/nix/store/qrc496n6fsqp4p5m5h8wmw5d5jwyw5mr-python3-3.12.8/lib/python3.12/asyncio/unix_events.py", line 820, in _start
    self._proc = subprocess.Popen(
                 ^^^^^^^^^^^^^^^^^
  File "/nix/store/qrc496n6fsqp4p5m5h8wmw5d5jwyw5mr-python3-3.12.8/lib/python3.12/subprocess.py", line 1026, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/qrc496n6fsqp4p5m5h8wmw5d5jwyw5mr-python3-3.12.8/lib/python3.12/subprocess.py", line 1955, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'git'
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10, NixOS, 25.05 (Warbler), 25.05.20250121.9e4d519`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.4`
 - nixpkgs: `/nix/store/irknf7niks2djxz4csh7sr44wwrs082y-source`

### Notify maintainers

@bachp 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383907
