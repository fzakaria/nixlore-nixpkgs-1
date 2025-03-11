From: "amadaluzia" <amadaluzia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fortran-fpm
Date: Tue, 11 Mar 2025 18:43:34 +0000
Message-ID: <389047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389047
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Run this command `nix build "nixpkgs#fortran-fpm"

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/290366569

### Relevant log output

```console
error: builder for '/nix/store/gza3b84lrf0fbiss44zgagxiykgnlqc3-fortran-fpm-0.10.1.drv' failed with exit code 1;
       last 21 log lines:
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > /nix/store/jh1gwghlq4x5jc5gn0r3f7rxvr67jx5c-fpm-0.10.1.F90:28554:101:
       >
       > 28554 |         call set_string(table, "descriptor", descriptor_name(self%descriptor), error, 'git_target_t')
       >       |                                                                                                     1
       > Error: There is no specific subroutine for the generic 'set_string' at (1)
       > /nix/store/jh1gwghlq4x5jc5gn0r3f7rxvr67jx5c-fpm-0.10.1.F90:30325:93:
       >
       > 30325 |        call set_string(table,"os-type",os_type_name(self%os_type), error, 'profile_config_t')
       >       |                                                                                             1
       > Error: There is no specific subroutine for the generic 'set_string' at (1)
       > /nix/store/jh1gwghlq4x5jc5gn0r3f7rxvr67jx5c-fpm-0.10.1.F90:31376:9:
       >
       > 31376 |     use fpm_git, only: git_target_t, git_target_tag, git_target_branch, &
       >       |         1
       > Fatal Error: Cannot open module file 'fpm_git.mod' for reading at (1): No such file or directory
       > compilation terminated.
       For full logs, run 'nix log /nix/store/gza3b84lrf0fbiss44zgagxiykgnlqc3-fortran-fpm-0.10.1.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05.20250307.36fd87b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source`


### Notify maintainers

@proofconstruction 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/389047
