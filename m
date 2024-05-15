From: "CaptainLexington" <CaptainLexington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jellyfin-web-10.9.1
Date: Wed, 15 May 2024 21:39:43 +0000
Message-ID: <312048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312048
X-GitHub-Login: CaptainLexington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Set `services.jellyfin.enable = true`;
2. Rebuild.

### Build log

```
error: builder for '/nix/store/ly1wz958cf95y5dw3lfzd9qgkwvnm18k-jellyfin-web-10.9.1.drv' failed with exit code 1;
       last 10 log lines:
       > npm ERR! Log files were not written due to an error writing to the directory: /nix/store/1xs88xidxylq4dcz2s52lrnx9049izs0-jellyfin-web-10.9.1-npm-deps/_logs
       > npm ERR! You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
       > 
       > ERROR: npm failed to install dependencies
       >
       > Here are a few things you can try, depending on the error:
       > 1. Set `makeCacheWritable = true`
       >   Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
       > 2. Set `npmFlags = [ "--legacy-peer-deps" ]`
       >
       For full logs, run 'nix log /nix/store/ly1wz958cf95y5dw3lfzd9qgkwvnm18k-jellyfin-web-10.9.1.drv'.
error: 1 dependencies of derivation '/nix/store/vyd7h0girx55866lgfrfr67ffx9p4x6p-jellyfin-10.9.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vma4p40qpavfx23k7v9m7lbxq7sjgxcx-unit-jellyfin.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d58r3j6ibkk7xpxc3f4zmb6q3xr22yjx-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cx98jr41a92fix0vsj14kj2qbp0y8mxc-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m00ni5ykycbd662526xv6r65r307ywp0-nixos-system-jellyfin-23.11pre-git.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5rysds5qyc2v20kqgfnwzzm4kl31l51n-X-Restart-Triggers-container-jellyfin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x06yyz9hc5m19crkyjyn5p7rgrwi4lqi-etc-nixos-containers-jellyfin.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m9kv1r5ijr8qlsk1z4qyczcrp5xyx8r8-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yfq3r674vg06kznjp77gp19858iivdjq-nixos-system-nixos-23.11.20240514.9ddcaff.drv' failed to build

```

### Additional context

I am using flakes, and initially building this in a container. It seems to cause the same error outside of the container.

### Notify maintainers

@nyanloutre 
@minijackson 
@purcell 
@jojosch 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.90, NixOS, 23.11 (Tapir), 23.11.20240506.27c1399`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312048
