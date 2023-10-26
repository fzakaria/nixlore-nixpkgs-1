From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.tblite
Date: Thu, 26 Oct 2023 09:05:43 +0000
Message-ID: <263541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263541
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `nix-build -A python3Packages.tblite`

### Build log

```
....
Warning: Unused variable ‘b’ declared at (1) [-Wunused-variable]
../src/tblite/mesh/lebedev.f90:322:16:

  322 |    real(wp) :: a,b,v
      |                1
Warning: Unused variable ‘a’ declared at (1) [-Wunused-variable]
../src/tblite/mesh/lebedev.f90:322:18:

  322 |    real(wp) :: a,b,v
      |                  1
Warning: Unused variable ‘b’ declared at (1) [-Wunused-variable]
ninja: build stopped: subcommand failed.
error: builder for '/nix/store/clqsg83jjg292znb0g5kd3bc4rp2rjll-python3.11-tblite-0.3.0.drv' failed with exit code 1;
       last 10 log lines:
       >
       >   322 |    real(wp) :: a,b,v
       >       |                1
       > Warning: Unused variable ‘a’ declared at (1) [-Wunused-variable]
       > ../src/tblite/mesh/lebedev.f90:322:18:
       >
       >   322 |    real(wp) :: a,b,v
       >       |                  1
       > Warning: Unused variable ‘b’ declared at (1) [-Wunused-variable]
       > ninja: build stopped: subcommand failed.

```

### Additional context

Fails on latest master. 

### Notify maintainers

@sheepforce 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.59, NixOS, 23.05 (Stoat), 23.05.4448.5550a85a087c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263541
