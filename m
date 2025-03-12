From: "Britin123x" <Britin123x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: uv
Date: Wed, 12 Mar 2025 23:46:14 +0000
Message-ID: <389392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389392
X-GitHub-Login: Britin123x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Attempting to rebuild flake, getting an error when building uv as a dependency due to fetch--cargo-vendor-util is unable to resolve github. Let me know what other logs I can assist with.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/13k8ksiq8cly22zcn9pq2hi9i8yglwd7-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Skipping local dependency: uv
Skipping local dependency: uv-auth
Skipping local dependency: uv-bench
Skipping local dependency: uv-build
Skipping local dependency: uv-build-backend
Skipping local dependency: uv-build-frontend
Skipping local dependency: uv-cache
Skipping local dependency: uv-cache-info
Skipping local dependency: uv-cache-key
Skipping local dependency: uv-cli
Skipping local dependency: uv-client
Skipping local dependency: uv-configuration
Skipping local dependency: uv-console
Skipping local dependency: uv-dev
Skipping local dependency: uv-dirs
Skipping local dependency: uv-dispatch
Skipping local dependency: uv-distribution
Skipping local dependency: uv-distribution-filename
Skipping local dependency: uv-distribution-types
Skipping local dependency: uv-extract
Skipping local dependency: uv-fs
Skipping local dependency: uv-git
Skipping local dependency: uv-git-types
Skipping local dependency: uv-globfilter
Skipping local dependency: uv-install-wheel
Skipping local dependency: uv-installer
Skipping local dependency: uv-macros
Skipping local dependency: uv-metadata
Skipping local dependency: uv-normalize
Skipping local dependency: uv-once-map
Skipping local dependency: uv-options-metadata
Skipping local dependency: uv-pep440
Skipping local dependency: uv-pep508
Skipping local dependency: uv-performance-memory-allocator
Skipping local dependency: uv-platform-tags
Skipping local dependency: uv-publish
Skipping local dependency: uv-pypi-types
Skipping local dependency: uv-python
Skipping local dependency: uv-requirements
Skipping local dependency: uv-requirements-txt
Skipping local dependency: uv-resolver
Skipping local dependency: uv-scripts
Skipping local dependency: uv-settings
Skipping local dependency: uv-shell
Skipping local dependency: uv-small-str
Skipping local dependency: uv-state
Skipping local dependency: uv-static
Skipping local dependency: uv-tool
Skipping local dependency: uv-trampoline-builder
Skipping local dependency: uv-types
Skipping local dependency: uv-version
Skipping local dependency: uv-virtualenv
Skipping local dependency: uv-warnings
Skipping local dependency: uv-workspace
Fetching https://github.com/charliermarsh/rs-async-zip#c909fda63fcafe4af496a07bfda28a5aae97e58d -> git/c909fda63fcafe4af496a07bfda28a5aae97e58d
Initialized empty Git repository in /nix/store/xp3dxwx8mpnhw1mmx7nh21l24akl9vj6-uv-0.6.6-vendor-staging/git/c909fda63fcafe4af496a07bfda28a5aae97e58d/.git/
fatal: unable to access 'https://github.com/charliermarsh/rs-async-zip/': Could not resolve host: github.com
fatal: unable to access 'https://github.com/charliermarsh/rs-async-zip/': Could not resolve host: github.com
fatal: unable to access 'https://github.com/charliermarsh/rs-async-zip/': Could not resolve host: github.com
Unable to checkout c909fda63fcafe4af496a07bfda28a5aae97e58d from https://github.com/charliermarsh/rs-async-zip.
Traceback (most recent call last):
  File "/nix/store/pqcicd5g5yabr4ri0j457039qixs6hw5-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 318, in <module>
    main()
  File "/nix/store/pqcicd5g5yabr4ri0j457039qixs6hw5-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 314, in main
    subcommand_func()
  File "/nix/store/pqcicd5g5yabr4ri0j457039qixs6hw5-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 305, in <lambda>
    "create-vendor-staging": lambda: create_vendor_staging(lockfile_path=Path(sys.argv[2]), out_dir=Path(sys.argv[3])),
                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pqcicd5g5yabr4ri0j457039qixs6hw5-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 158, in create_vendor_staging
    download_git_tree(url, git_sha_rev, out_dir)
  File "/nix/store/pqcicd5g5yabr4ri0j457039qixs6hw5-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 97, in download_git_tree
    subprocess.check_output(cmd)
  File "/nix/store/wz0j2zi02rvnjiz37nn28h3gfdq61svz-python3-3.12.9/lib/python3.12/subprocess.py", line 468, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/wz0j2zi02rvnjiz37nn28h3gfdq61svz-python3-3.12.9/lib/python3.12/subprocess.py", line 573, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['nix-prefetch-git', '--builder', '--quiet', '--fetch-submodules', '--url', 'https://github.com/charliermarsh/rs-async-zip', '--rev', 'c909fda63fcafe4af496a07bfda28a5aae97e58d', '--out', '/nix/store/xp3dxwx8mpnhw1mmx7nh21l24akl9vj6-uv-0.6.6-vendor-staging/git/c909fda63fcafe4af496a07bfda28a5aae97e58d']' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10-zen1, NixOS, 24.11 (Vicuna), 24.11.20250312.9a57345`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/2ffzy81p7ksbb6a4jvypd27n43fvl018-source`

### Notify maintainers

@GaetanLepage for uv, but I think this is less of a package issue and more so a function issue.
@TomaSajt I think did fetch-cargo-vendor-util
-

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
GitHub: https://github.com/NixOS/nixpkgs/issues/389392
