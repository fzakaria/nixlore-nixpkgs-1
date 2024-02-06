From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sgx-sdk: 2.21 -> 2.23
Date: Tue, 06 Feb 2024 04:37:23 +0000
Message-ID: <283405.c1928771092@nixpkgs.nixlore.dev>
In-Reply-To: <283405@nixpkgs.nixlore.dev>
References: <283405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283405#issuecomment-1928771092
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is required to run the sgx-ssl hardware tests? I have the out-of-tree sgx driver installed, on an SGX -cacpable machine (...)

Unfortunate that it gives such a useless error message. My understanding is that the out-of-tree driver is deprecated and not-guaranteed-compatible (?) now that SGX support is upstreamed to Linux proper, so I'd recommend trying on a recent kernel with the in-tree driver.

Assuming your kernel is setup properly, you should see some evidence like:

```bash
$ journalctl --dmesg --grep=sgx
Jan 24 03:18:51 kernel: sgx: EPC section 0x2c0000000-0x3bfffffff

$ ls -l /dev | grep sgx
drwxr-xr-x  2 root root          80 Jan 24 03:18 sgx
crw-rw----  1 root sgx      10, 125 Jan 24 03:18 sgx_enclave
crw-rw----  1 root sgx_prv  10, 126 Jan 24 03:18 sgx_provision
```

You'll also want the user running tests to be a member of the `sgx` group (or just run as root).

If this still doesn't work, you could try our nix-packaged [`sgx-detect`](https://github.com/lexe-app/lexe-public/blob/master/nix/pkgs/sgx-detect.nix) for more detailed debugging:

```rust
$ nix run github:lexe-app/lexe-public#packages.x86_64-linux.sgx-detect

Detecting SGX, this may take a minute...
✔  SGX instruction set
  ✔  CPU support
  ✔  CPU configuration
  ✔  Enclave attributes
  ✔  Enclave Page Cache
  SGX features
    ✔  SGX2  ✔  EXINFO  ✘  ENCLV  ✘  OVERSUB  ✔  KSS
    Total EPC size: 4.0GiB
✔  Flexible launch control
  ✔  CPU support
  ✔  CPU configuration
  ✔  Able to launch production mode enclave
✔  SGX system software
  ✔  SGX kernel device (/dev/sgx_enclave)
  ✘  libsgx_enclave_common
  ✔  AESM service
  ✔  Able to launch enclaves
    ✔  Debug mode
    ✔  Production mode
    ✔  Production mode (Intel whitelisted)

You're all set to start running SGX programs!
```
