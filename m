From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: handbrake
Date: Fri, 20 Jun 2025 10:57:20 +0000
Message-ID: <418398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418398
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix-build -A handbrake

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/300579256

### Relevant log output

```console
../libhb/encsvtav1.c: In function 'encsvtInit':
../libhb/encsvtav1.c:102:56: error: passing argument 2 of 'svt_av1_enc_init_handle' from incompatible pointer type [-Wincompatible-pointer-types]
  102 |     svt_ret = svt_av1_enc_init_handle(&pv->svt_handle, pv, &pv->enc_params);
      |                                                        ^~
      |                                                        |
      |                                                        hb_work_private_t * {aka struct hb_work_private_s *}
In file included from ../libhb/encsvtav1.c:20:
/nix/store/k435iixv3dwchilcp1kqdnvk07psvz3m-svt-av1-3.0.2/include/svt-av1/EbSvtAv1Enc.h:969:31: note: expected 'EbSvtAv1EncConfiguration *' but argument is of type 'hb_work_private_t *' {aka 'struct hb_work_private_s *'}
  969 |     EbSvtAv1EncConfiguration *config_ptr); // config_ptr will be loaded with default params from the library
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~
../libhb/encsvtav1.c:102:15: error: too many arguments to function 'svt_av1_enc_init_handle'
  102 |     svt_ret = svt_av1_enc_init_handle(&pv->svt_handle, pv, &pv->enc_params);
      |               ^~~~~~~~~~~~~~~~~~~~~~~
/nix/store/k435iixv3dwchilcp1kqdnvk07psvz3m-svt-av1-3.0.2/include/svt-av1/EbSvtAv1Enc.h:967:20: note: declared here
  967 | EB_API EbErrorType svt_av1_enc_init_handle(
      |                    ^~~~~~~~~~~~~~~~~~~~~~~
make: *** [../libhb/module.rules:12: libhb/encsvtav1.o] Error 1
make: Leaving directory '/build/source/build'
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.11 (Xantusia), 25.11.20250617.9e83b64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev-pre20250618-20fed83
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/anton/.config/nix/nix.conf:/nix/store/zzri9bd2wvm8zn6696ddvgn79l0fz3mc-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/anton/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/anton/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/anton/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/gw6ch7dij2kq6mgb9057y23g170654jd-lix-2.94.0-dev-pre20250618-20fed83/share`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

### Notify maintainers

@Anton-Latukha @wmertens

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418398
