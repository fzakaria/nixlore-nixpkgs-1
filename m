From: "tpdns90321" <tpdns90321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DRBD systemd service cannot start
Date: Fri, 11 Oct 2024 11:32:55 +0000
Message-ID: <347908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347908
X-GitHub-Login: tpdns90321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
DRBD systemd service cannot work, because this problem occurred by missing path variable that DRBD it self.
'drbdadm' command also use its sub-cli tools like 'drbdmeta'.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Follow [guide from official DRBD](https://linbit.com/drbd-user-guide/users-guide-drbd-8-4/#s-configure-resource) and convert this method for NixOS and own environment.
2. and initialize disks.
3. systemctl start drbd

### Expected behavior
Synchronization work well.

### Screenshots
```console
➜  ~ systemctl status drbd
× drbd.service
     Loaded: loaded (/etc/systemd/system/drbd.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Fri 2024-10-11 14:58:55 KST; 5h 27min ago
   Duration: 8ms
    Process: 160418 ExecStart=/nix/store/9r6p5pmf7w4in8wllq5ay90d2rpn4api-drbd-9.27.0/bin/drbdadm up all (code=exited, status=1/FAILURE)
   Main PID: 160418 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 7ms

10월 11 14:58:55 kang-stay-gmk systemd[1]: Started drbd.service.
10월 11 14:58:55 kang-stay-gmk drbdadm[160422]: Can not exec
10월 11 14:58:55 kang-stay-gmk drbdadm[160418]: Command 'drbdmeta 1 v08 /dev/stay-gmk/k3s-server internal apply-al' terminated with exit code 20
10월 11 14:58:55 kang-stay-gmk systemd[1]: drbd.service: Main process exited, code=exited, status=1/FAILURE
10월 11 14:58:55 kang-stay-gmk systemd[1]: drbd.service: Failed with result 'exit-code'.
```

### Additional context
Add any other context about the problem here.

### Notify maintainers

@wahjava 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Primary Node
```console
➜  ~ nix-shell -p nix-info --run 'nix-info -m'
these 4 paths will be fetched (0.03 MiB download, 0.17 MiB unpacked):
  /nix/store/kln7kinji3b7sz8r50h4gn9yy6k1js9a-binutils-wrapper-2.41
  /nix/store/pqajcwpmpr0jspa4z8xhxxnnfqfy5al4-expand-response-params
  /nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0
  /nix/store/xfhkjnpqjwlf6hlk1ysmq3aaq80f3bjj-stdenv-linux
copying path '/nix/store/pqajcwpmpr0jspa4z8xhxxnnfqfy5al4-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/kln7kinji3b7sz8r50h4gn9yy6k1js9a-binutils-wrapper-2.41' from 'https://cache.nixos.org'...
copying path '/nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/xfhkjnpqjwlf6hlk1ysmq3aaq80f3bjj-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.20240531.63dacb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/wzx1ba5hqqfa23vfrvqmfmkpj25p37mr-source`
```

Test Secondary Node:
```console
➜  nixEnvironment git:(main) ✗ nix-shell -p nix-info --run 'nix-info -m'
these 4 paths will be fetched (0.03 MiB download, 0.17 MiB unpacked):
  /nix/store/kln7kinji3b7sz8r50h4gn9yy6k1js9a-binutils-wrapper-2.41
  /nix/store/pqajcwpmpr0jspa4z8xhxxnnfqfy5al4-expand-response-params
  /nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0
  /nix/store/xfhkjnpqjwlf6hlk1ysmq3aaq80f3bjj-stdenv-linux
copying path '/nix/store/pqajcwpmpr0jspa4z8xhxxnnfqfy5al4-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/kln7kinji3b7sz8r50h4gn9yy6k1js9a-binutils-wrapper-2.41' from 'https://cache.nixos.org'...
copying path '/nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/xfhkjnpqjwlf6hlk1ysmq3aaq80f3bjj-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.17, NixOS, 24.05 (Uakari), 24.05.20240531.63dacb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/wzx1ba5hqqfa23vfrvqmfmkpj25p37mr-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347908
