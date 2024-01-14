From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 23.3.1 -> 23.3.2
Date: Sun, 14 Jan 2024 21:58:49 +0000
Message-ID: <277570.c1891084198@nixpkgs.nixlore.dev>
In-Reply-To: <277570@nixpkgs.nixlore.dev>
References: <277570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277570#issuecomment-1891084198
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says something regressed in this release and `gjs.tests` now fails with thie following device init failure:

```
$ nix build --no-link -f. gjs.tests --keep-going -j3 -L
...
vm-test-run-gjs> machine # Stack trace of thread 1176:
vm-test-run-gjs> machine # #0  0x00007f69e858102c __pthread_kill_implementation (libc.so.6 + 0x8d02c)
vm-test-run-gjs> machine # #1  0x00007f69e8531e06 raise (libc.so.6 + 0x3de06)
vm-test-run-gjs> machine # #2  0x00007f69e851a8f5 abort (libc.so.6 + 0x268f5)
vm-test-run-gjs> machine # #3  0x00000000005b7eea OsAbort (Xorg + 0x1b7eea)
vm-test-run-gjs> machine # #4  0x00000000005bd5a3 AbortServer (Xorg + 0x1bd5a3)
vm-test-run-gjs> machine # #5  0x00000000005be4a5 FatalError (Xorg + 0x1be4a5)
vm-test-run-gjs> machine # #6  0x00000000005b5415 OsSigHandler (Xorg + 0x1b5415)
vm-test-run-gjs> machine # #7  0x00007f69e8531eb0 __restore_rt (libc.so.6 + 0x3deb0)
vm-test-run-gjs> machine # #8  0x00007f69e63336e0 llvmpipe_screen_get_fd (kms_swrast_dri.so + 0x70b6e0)
vm-test-run-gjs> machine # #9  0x00007f69e68a8884 u_pipe_screen_get_param_defaults (kms_swrast_dri.so + 0xc80884)
vm-test-run-gjs> machine # #10 0x00007f69e5cdcb50 dri2_init_screen_extensions (kms_swrast_dri.so + 0xb4b50)
vm-test-run-gjs> machine # #11 0x00007f69e5cdcf70 dri_swrast_kms_init_screen (kms_swrast_dri.so + 0xb4f70)
vm-test-run-gjs> machine # #12 0x00007f69e5ce5094 driCreateNewScreen2 (kms_swrast_dri.so + 0xbd094)
vm-test-run-gjs> machine # #13 0x00007f69e7ed6cb0 dri_screen_create_for_driver (libgbm.so.1 + 0x4cb0)
vm-test-run-gjs> machine # #14 0x00007f69e7ed7210 dri_screen_create_sw (libgbm.so.1 + 0x5210)
vm-test-run-gjs> machine # #15 0x00007f69e7ed73db dri_device_create (libgbm.so.1 + 0x53db)
vm-test-run-gjs> machine # #16 0x00007f69e7ed577c find_backend (libgbm.so.1 + 0x377c)
vm-test-run-gjs> machine # #17 0x00007f69e7ed58b4 gbm_create_device (libgbm.so.1 + 0x38b4)
vm-test-run-gjs> machine # #18 0x00007f69e7eec4d1 glamor_egl_init (libglamoregl.so + 0x94d1)
vm-test-run-gjs> machine # #19 0x00007f69e7f2677a PreInit (modesetting_drv.so + 0xc77a)
vm-test-run-gjs> machine # #20 0x0000000000488916 InitOutput (Xorg + 0x88916)
vm-test-run-gjs> machine # #21 0x00000000004495b0 dix_main (Xorg + 0x495b0)
vm-test-run-gjs> machine # #22 0x00007f69e851c0ce __libc_start_call_main (libc.so.6 + 0x280ce)
vm-test-run-gjs> machine # #23 0x00007f69e851c189 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x28189)
vm-test-run-gjs> machine # #24 0x0000000000432825 _start (Xorg + 0x32825)
vm-test-run-gjs> machine # ELF object binary architecture: AMD x86-64
```

Reverting be9351cb7cbd712c20d35282226288f7321809b8 `mesa: 23.3.1 -> 23.3.2` restores the test.
