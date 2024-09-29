From: "dustyhorizon" <dustyhorizon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `fetchFromGitHub` with `fetchSubmodules` have issues with HTTPS when using an alternate nix store
Date: Sun, 29 Sep 2024 04:48:48 +0000
Message-ID: <345226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345226
X-GitHub-Login: dustyhorizon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am using `fetchFromGitHub` with `fetchSubmodules` within a `buildDunePackage` call to pull all git modules for a build and was working well previously. 

However, after updating my nixpkgs unstable channel from `ad416d066ca1222956472ab7d0555a6946746a80` to `1925c603f17fc89f4c8f6bf6f631a802ad85d784`, I have been running into an error relating to missing CA certificates when rebuilding the derivation after configuring an alternate nix store (`store = xxx` in `~/.config/nix/nix.conf`) due to how caching works within my CI environment.

```
+nix-store-export-outpath-oidc-s3 *failed* |   /nix/store/qng2izmydb5x2rf7as8cwlx442ax5fyd-ocaml5.2.0-semgrep-core-1.89.0.drv
+nix-store-export-outpath-oidc-s3 *failed* | building '/nix/store/mk81q6nzyzjhf7v9pvm2zcrx4q6wa73z-source.drv'...
+nix-store-export-outpath-oidc-s3 *failed* | error: builder for '/nix/store/mk81q6nzyzjhf7v9pvm2zcrx4q6wa73z-source.drv' failed with exit code 1;
+nix-store-export-outpath-oidc-s3 *failed* |        last 7 log lines:
+nix-store-export-outpath-oidc-s3 *failed* |        > exporting https://github.com/semgrep/semgrep.git (rev v1.89.0) into /nix/store/ibn8xawg0yjc8c49zg2xyf4630klgrv4-source
+nix-store-export-outpath-oidc-s3 *failed* |        > Initialized empty Git repository in /nix/store/ibn8xawg0yjc8c49zg2xyf4630klgrv4-source/.git/
+nix-store-export-outpath-oidc-s3 *failed* |        > fatal: unable to access 'https://github.com/semgrep/semgrep.git/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
+nix-store-export-outpath-oidc-s3 *failed* |        > fatal: unable to access 'https://github.com/semgrep/semgrep.git/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
+nix-store-export-outpath-oidc-s3 *failed* |        > fatal: unable to access 'https://github.com/semgrep/semgrep.git/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
+nix-store-export-outpath-oidc-s3 *failed* |        > fatal: unable to access 'https://github.com/semgrep/semgrep.git/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
+nix-store-export-outpath-oidc-s3 *failed* |        > Unable to checkout refs/tags/v1.89.0 from https://github.com/semgrep/semgrep.git.
+nix-store-export-outpath-oidc-s3 *failed* |        For full logs, run 'nix log /nix/store/mk81q6nzyzjhf7v9pvm2zcrx4q6wa73z-source.drv'.
+nix-store-export-outpath-oidc-s3 *failed* | error: 1 dependencies of derivation '/nix/store/qng2izmydb5x2rf7as8cwlx442ax5fyd-ocaml5.2.0-semgrep-core-1.89.0.drv' failed to build
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `docker run -it --rm nixos/nix:2.23.3`
2. `nix-env -iA nixpkgs.cacerts ...`
3. Configure `store = /tmp/store` in `~/.config/nix/nix.conf`
4. Build derivation that uses `fetchFromGitHub` with `fetchSubmodules = true`
5. Error

### Expected behavior
Source should be `fetchFromGitHub`-ed without errors.

### Additional context
I believe this bug was due to a change to `fetchGit` as part of https://github.com/NixOS/nixpkgs/pull/303307

### Notify maintainers
@lukegb - not sure who to ping but you since you were the approver 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.0-linuxkit`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.3`
 - channels(root): `"nixpkgs, nixpkgs_24_05-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345226
