From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpi: Silent crashing on for multi-node jobs since NixOS-24.11
Date: Tue, 28 Jan 2025 19:23:43 +0000
Message-ID: <377616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377616
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

We've noticed on our Intel-Omnipath cluster that OpenMPI silently and immediately crashes on multinode jobs, and only on multinode jobs. I've tried to track down the first occurence of that issue and found the commit 75897919c7575d17563bc77235994c7c8245b572 to be the last one working, i.e. right before the 4.1.6-> 5.0.3 update. That is, the 5.0 series seems broken on Omnipath in Nixpkgs.

### Steps to reproduce

* Get a multinode job from SLURM or otherwise, e.g. in my case `srun -N 2 --ntasks-per-node=4 -t 00:10:00 --mem=4G --srun pty bash`
* run a simple test, e.g. `nix shell nixpkgs/nixos-24.11#mpi --command mpiexec hostname`. Nothing will happen, no output, no error. It does not matter if from within a nix shell or not.

### Expected behaviour

OpenMPI commands should succeed or at least thrown an error about what is wrong

### Screenshots

_No response_

### Relevant log output

```console
# I wish there would be some ...
```

### Additional context

* NixOS-unstable does also not work
* NixOS-24.05 works perfectly fine, `nix shell nixpkgs/nixos-24.05#mpi --command mpiexec hostname`.
* MVAPICH and MPICH work perfectly fine
* forcing to use TCP does not help, e.g. `mpiexec --mca btl tcp,self`
* commits before bf35ff5b8c1d5c999437b96de4ad4c317d293bb9 work perfectly fine (OpenMPI 4.1 series)
* OpenMPI 5.0.2 compiled with GCC 11 outside of Nix works perfectly fine. This version does not use ucc and ucx

From the [OpenMPI changelogs](https://docs.open-mpi.org/en/v5.0.x/release-notes/networks.html):
> In prior versions of Open MPI, InfiniBand and RoCE support was provided through the openib BTL and ob1 PML plugins. Starting with Open MPI 4.0.0, InfiniBand support through the openib plugin is both deprecated and superseded by the ucx PML component. The openib BTL was removed in Open MPI v5.0.0.



### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.0-362.18.1.el9_3.x86_64, AlmaLinux, 9.3 (Shamrock Pampas Cat), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(mi24ris): `""`
 - nixpkgs: `not found`


### Notify maintainers

@markuskowa 
@doronbehar 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/377616
