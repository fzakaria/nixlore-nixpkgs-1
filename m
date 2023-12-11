From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/slurm: use Type="simple" instead of "forking"
Date: Mon, 11 Dec 2023 01:13:36 +0000
Message-ID: <267936.c1849172591@nixpkgs.nixlore.dev>
In-Reply-To: <267936@nixpkgs.nixlore.dev>
References: <267936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267936#issuecomment-1849172591
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markuskowa ~~I've been also getting garbage values in place of `MPI_ERROR` in a similar test that I haven't pushed online yet (VMs, SLURM, openmpi, pmix)~~. I tried building the nixpkgs' `mpitest` with `-fsanitize=address` and here's what I got:

```
...
vm-test-run-slurm> submit # SUMMARY: AddressSanitizer: 19634 byte(s) leaked in 52 allocation(s).                                                                                                                     
vm-test-run-slurm> submit # Direct leak of 12 byte(s) in 2 object(s) allocated from:                                                                                                                                 
vm-test-run-slurm> submit #     #0 0x7ff624b3418b in strdup (/nix/store/9fy9zzhf613xp0c3jsjxbjq6yp8afrsv-gcc-12.3.0-lib/lib/libasan.so.8+0x7418b)                                                                    
vm-test-run-slurm> submit #     #1 0x7ff623562d81 in PMIx_Value_xfer (/nix/store/s1pd3daa6gdam174gj02aq68bhxqhx89-pmix-5.0.1/lib/libpmix.so.2+0x128d81)                                                              
vm-test-run-slurm> submit #                                                                                                                                                                                          
vm-test-run-slurm> submit #     #0 0x7f00c8b6318b in strdup (/nix/store/9fy9zzhf613xp0c3jsjxbjq6yp8afrsv-gcc-12.3.0-lib/lib/libasan.so.8+0x7418b)                                                                    
vm-test-run-slurm> submit #     #1 0x7f00c74ce16c in get_data (/nix/store/s1pd3daa6gdam174gj02aq68bhxqhx89-pmix-5.0.1/lib/libpmix.so.2+0x6516c)
...
```
