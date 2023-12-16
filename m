From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Runtime issues with openmpi and mpich
Date: Sat, 16 Dec 2023 01:44:26 +0000
Message-ID: <274584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274584
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I've been getting segmentation faults when running nix-built mpich- or openmpi-linked programs packaged into singularity images on a cluster. These same programs, when linked against mpich, seem to run fine inside a nixoTests-based VM.

Programs linking against openmpi "fail" with:
```
vm-test-run-slurm> submit # WARNING: Open MPI accepted a TCP connection from what appears to be a
vm-test-run-slurm> submit # another Open MPI process but cannot find a corresponding process
vm-test-run-slurm> submit # entry for that peer.
```
I've failed to diagnose those issues. All I can say at this point is that the same samples crash in the VM if built with `-fsanitize=address`: https://github.com/NixOS/nixpkgs/pull/274578/. I'm not sure these are the same issues that cause my runtime errors outside the VM. A more severe example may be https://matrix.to/#/%23hpc%3Anixos.org/%24HDYhnnYq9wX5BxkWoinAPlxmRvb6fMkRI9LmzgdkH9o?via=someonex.net&via=matrix.org&via=kde.org&via=dodsorf.as

I tried checking with `LD_DEBUG=libs` and it didn't seem like the program tried loading any libraries from the host system.

I'll try to follow up with more details

### Steps To Reproduce
```
❯ nix flake info github:SomeoneSerge/nixpkgs/upkeep/mpi-tests
warning: 'nix flake info' is a deprecated alias for 'nix flake metadata'
Resolved URL:  github:SomeoneSerge/nixpkgs/upkeep/mpi-tests
Locked URL:    github:SomeoneSerge/nixpkgs/ba729fb9d9ebe5ea5037e52f796f05dd34031e04
Description:   A collection of packages for the Nix package manager
Path:          /nix/store/vqa9iynm78qyz9v9sjlc2csbs9fnyr7j-source
Revision:      ba729fb9d9ebe5ea5037e52f796f05dd34031e04
Last modified: 2023-12-16 01:20:16
❯ nix build github:SomeoneSerge/nixpkgs/upkeep/mpi-tests#nixosTests.slurm -L
...
vm-test-run-slurm> submit # Indirect leak of 8979 byte(s) in 4 object(s) allocated from:                                                                                                                             
vm-test-run-slurm> submit #     #0 0x7fe1b6b5318b in strdup (/nix/store/dghjv6hfz0s0z4kffa5ahyw2mhp79215-gcc-12.3.0-lib/lib/libasan.so.8+0x7418b)                      
vm-test-run-slurm> submit #     #1 0x7fe1b5501d81 in PMIx_Value_xfer (/nix/store/bfk76ihs1whd9l51pq1s93sn0j2zd6zq-pmix-5.0.1/lib/libpmix.so.2+0x128d81)                                                              
vm-test-run-slurm> submit #                                                                               
vm-test-run-slurm> submit # Indirect leak of 96 byte(s) in 2 object(s) allocated from:
vm-test-run-slurm> submit #     #0 0x7fe1b6b9b3ff in __interceptor_malloc (/nix/store/dghjv6hfz0s0z4kffa5ahyw2mhp79215-gcc-12.3.0-lib/lib/libasan.so.8+0xbc3ff)
vm-test-run-slurm> submit #     #1 0x7fe1b5501577 in PMIx_Value_xfer (/nix/store/bfk76ihs1whd9l51pq1s93sn0j2zd6zq-pmix-5.0.1/lib/libpmix.so.2+0x128577)    
vm-test-run-slurm> submit #                                                                               
vm-test-run-slurm> submit # Indirect leak of 38 byte(s) in 7 object(s) allocated from:                    
vm-test-run-slurm> submit #     #0 0x7fe1b6b5318b in strdup (/nix/store/dghjv6hfz0s0z4kffa5ahyw2mhp79215-gcc-12.3.0-lib/lib/libasan.so.8+0x7418b)
vm-test-run-slurm> submit #     #1 0x7fe1b5fe0d8b in opal_argv_append_nosize (/nix/store/28xglni615mn2lqnxfa3061f4fkzyak8-openmpi-4.1.6/lib/libopen-pal.so.40+0x71d8b)
vm-test-run-slurm> submit # 
vm-test-run-slurm> submit # SUMMARY: AddressSanitizer: 20034 byte(s) leaked in 69 allocation(s).
vm-test-run-slurm> control # [   18.800642] slurmctld[876]: _job_complete: JobId=3 WEXITSTATUS 1
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

CC @markuskowa, @posch, @ShamrockLee, @luzpaz.

### Metadata

Cf. the revisions from https://github.com/NixOS/nixpkgs/pull/274578/

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274584
