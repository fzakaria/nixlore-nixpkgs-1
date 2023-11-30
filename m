From: "RobbieBuxton" <RobbieBuxton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: certmgr-selfsigned
Date: Thu, 30 Nov 2023 22:15:51 +0000
Message-ID: <271296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271296
X-GitHub-Login: RobbieBuxton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

 1.   build certmgr-selfsigned, eg `nix-shell -p certmgr-selfsigned`

### Build log

```
[robbieb@nixos:~$ nix-shell -p certmgr-selfsigned 
these 2 derivations will be built:
  /nix/store/chw7m5ssvzqgzasd6nvyfik79z4plm43-cloudflare-certmgr-pull-51.patch.drv
  /nix/store/38zbnb57frmlxvxwr67d7qi40755flyv-certmgr-1.6.4.drv
building '/nix/store/chw7m5ssvzqgzasd6nvyfik79z4plm43-cloudflare-certmgr-pull-51.patch.drv'...

trying https://github.com/cloudflare/certmgr/compare/232e0adf8379db28ab74c46e0dd3eddb3cd8f2ea...55c595a4a2dc871726b3c8337469daf5597718a3.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  5373  100  5373    0     0  21251      0 --:--:-- --:--:-- --:--:-- 21321
error: hash mismatch in fixed-output derivation '/nix/store/chw7m5ssvzqgzasd6nvyfik79z4plm43-cloudflare-certmgr-pull-51.patch.drv':
         specified: sha256-OmOz6CeO1GTZ5NIVqhhnJWNP5K7X2LX28q+KlkrgGko=
            got:    sha256-0TEvUWH+ybtLiNxJAcpq7mThQzU6iQ1ykYVcikAyhVI=
error: 1 dependencies of derivation '/nix/store/38zbnb57frmlxvxwr67d7qi40755flyv-certmgr-1.6.4.drv' failed to build
```
### Additional Context
Caused by this [commit](https://github.com/NixOS/nixpkgs/commit/b9e8f5a206b8b8c11c06f250725256f7de962b27) by @pbsds  by this out of date shar https://github.com/NixOS/nixpkgs/blob/50aa30a13c4ab5e7ba282da460a3e3d44e9d0eb3/pkgs/tools/security/certmgr/default.nix#L41 and also detected [here](https://tapesoftware.net/fodwatch/eval/2/job/114397)

### Notify Maintainers 
@johanot @srhb 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```shell
[robbieb@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.928.50aa30a13c4a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(robbieb): `""`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

### Priorities
Add a 👍 [reaction](https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/) to [issues you find important](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271296
