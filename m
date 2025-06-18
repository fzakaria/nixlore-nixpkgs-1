From: "emmertex" <emmertex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: clr-6.3.3 is not allowed to refer to ...
Date: Wed, 18 Jun 2025 23:26:18 +0000
Message-ID: <417992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417992
X-GitHub-Login: emmertex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

This was a working config on master branch.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: output '/nix/store/a4as8jqxmdr9ay76n88lgplbs2mw40ij-clr-6.3.3-icd' is not allowed to refer to the following paths:
         /nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0
error: 1 dependencies of derivation '/nix/store/vp817sxafl9cs1cf9mx84067x4s24982-graphics-drivers.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d1r91yj9dzajr4b58rpg5kjvyqyr38xp-steam-fhsenv-rootfs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vs0apvqns12cwn9h0szif4s8rpwzqkrb-steam-run-fhsenv-rootfs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1l3j0svhvwsqfqn2wk4x8nb53m03qrfd-graphics-driver.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1kqxp30qk8dvbj1cszi0j3grykv0pc21-steam-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wij8bnxlr8jr3gr0hc7vwcxs2zcld8l6-steam-run-bwrap.drv' failed to build
building '/nix/store/6b30y1r02qw3w2734rpchrqkkpz6fyjz-system-generators.drv'...
error: 1 dependencies of derivation '/nix/store/hj6p1zi9xh4p6a1b6hrqa77l508yx3l5-steam-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g5k1qnq17l2s730x5yxmk9p4wdc7vl9p-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jzgw6m0pl895sbk0d7804l926jlgaxca-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d8bhpm4qr54xfaf3q4sy6ja0z51wxh0g-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vm7dypq6j9i1pdlz4vjxam6hcz31mj45-nixos-system-z13-halo-25.11.20250618.7c09cc1.drv' failed to build
Traceback (most recent call last):
  File "/nix/store/aj4vl40vl2r62bq2ijzfbnxbp2h84lvi-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/__init__.py", line 576, in main
    execute(sys.argv)
    ~~~~~~~^^^^^^^^^^
  File "/nix/store/aj4vl40vl2r62bq2ijzfbnxbp2h84lvi-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/__init__.py", line 452, in execute
    path_to_config = nix.build_flake(
        attr,
    ...<2 lines>...
        | {"no_link": no_link, "dry_run": dry_run},
    )
  File "/nix/store/aj4vl40vl2r62bq2ijzfbnxbp2h84lvi-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/nix.py", line 87, in build_flake
    r = run_wrapper(run_args, stdout=PIPE)
  File "/nix/store/aj4vl40vl2r62bq2ijzfbnxbp2h84lvi-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/process.py", line 137, in run_wrapper
    r = subprocess.run(
        run_args,
    ...<7 lines>...
        **kwargs,
    )
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '.#nixosConfigurations."z13-halo".config.system.build.toplevel', '-v', '--max-jobs', '2', '--cores', '14', '--show-trace', '--no-link']' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.11 (Xantusia), 25.11.20250618.5a13970`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/14hvvk60z1vxwpiiksc5xlmqrad5f9jb-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417992
