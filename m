From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.05] apptainer, singularity: precede system-level bin paths in `defaultPath` and fix `singularity` image running
Date: Thu, 01 Aug 2024 03:23:00 +0000
Message-ID: <324426.rc1699345258@nixpkgs.nixlore.dev>
In-Reply-To: <324426.rc1699126247@nixpkgs.nixlore.dev>
References: <324426@nixpkgs.nixlore.dev> <324426.rc1699126247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324426#discussion_r1699345258
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md

**Before**

For `defaultPath`s where Apptainer/SingularityCE search for system-level utilities:
1. PATH from `defaultPathInputs` by `lib.makeBinPath`, consisting of dependent Nix packages
2. PATH from the upstream's original `defaultPath` values, the FHS system-level PATHs

For makeWrapper:
1. PATH from `defaultPathInputs` by `lib.makeBinPath`, consisting of dependent Nix packages
2. PATH from the run-time environment

If both arguments `newuidmapPath` and `newgidmapPath` are specified, a local wrapper package `privileged-un-utils` will be inserted into `defaultPathInputs`. That's how `--fakeroot` support of Apptainer/SingularityCE is enabled when using the NixOS module `programs.singularity`. Without using the NxOS module, people need to override `newuidmapPath` and `newgidmapPath` manually, pointing them to the `newuidmap` and `newgidmap` executables with SUID bit set to be able to have `--fakeroot` support.

**After**

For `defaultPath`s where Apptainer/SingularityCE search for system-level utilities:
1. PATH from `systemBinPaths`, default to `"/run/wrappers/bin"`
2. PATH from the upstream's original `defaultPath` values, the FHS system-level PATHs
3. PATH from `defaultPathInputs` by `lib.makeBinPath`, consisting of dependent Nix packages

For makeWrapper:
1. PATH from `systemBinPaths`, default to `"/run/wrappers/bin"`
2. PATH from the run-time environment
3. PATH from `defaultPathInputs` by `lib.makeBinPath`, consisting of dependent Nix packages

For compatibility, if `newuidmapPath` and `newgidmapPath` are both set, `"${privileged-un-utils}/bin"` is prepended to `systemBinPaths`.
