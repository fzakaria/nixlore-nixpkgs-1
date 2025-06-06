From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: GxMatchEQ
Date: Fri, 06 Jun 2025 03:30:01 +0000
Message-ID: <414413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414413
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

`pkgs.gxmatcheq-lv2` fails to build when inputted into the nix configuration file.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
copying path '/nix/store/3f5adc5ygjllrbgm913gabzf9afmkh7s-curl-8.13.0' from 'https://cache.nixos.org'...
copying path '/nix/store/dd8qw391ljsri9mkx07mihb1ap0g52mp-krb5-1.21.3' from 'https://cache.nixos.org'...
gui/gx_matcheq_x11ui.c:329:46: warning: 'struct _LV2UI_Descriptor' declared inside parameter list will not be visible outside of this definition or declaration
  329 | static LV2UI_Handle instantiate(const struct _LV2UI_Descriptor * descriptor,
      |                                              ^~~~~~~~~~~~~~~~~
In file included from gui/gx_matcheq_x11ui.c:18:
gui/gx_matcheq_x11ui.c: In function 'instantiate':
gui/gx_matcheq_x11ui.c:359:27: error: implicit declaration of function 'XrmUniqueQuark' []
  359 |     ui->widgets_context = XUniqueContext();
      |                           ^~~~~~~~~~~~~~
gui/gx_matcheq_x11ui.c: At top level:
gui/gx_matcheq_x11ui.c:2165:5: error: initialization of 'void * (*)(const struct LV2UI_Descriptor *, const char *, const char *, void (*)(void *, uint32_t,  uint32_t,  uint32_t,  const void *), void *, void **, const LV2_Feature * const*)' {aka 'void * (*)(const struct LV2UI_Descriptor *, const char *, const char *, void (*)(void *, unsigned int,  unsigned int,  unsigned int,  const void *), void *, void **, const LV2_Feature * const*)'} from incompatible pointer type 'void * (*)(const struct _LV2UI_Descriptor *, const char *, const char *, void (*)(void *, uint32_t,  uint32_t,  uint32_t,  const void *), void *, void **, const LV2_Feature * const*)' {aka 'void * (*)(const struct _LV2UI_Descriptor *, const char *, const char *, void (*)(void *, unsigned int,  unsigned int,  unsigned int,  const void *), void *, void **, const LV2_Feature * const*)'} []
 2165 |     instantiate,
      |     ^~~~~~~~~~~
gui/gx_matcheq_x11ui.c:2165:5: note: (near initialization for 'descriptor.instantiate')
make: *** [Makefile:114: gx_matcheq] Error 1
error: builder for '/nix/store/v7kci9vmnixwsqw3k80cw06jvn714lgv-GxMatchEQ.lv2-0.1.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/5jqlcjhrr9dv05jxhj9d869a36a2p353-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8qhrppdx0n6a5iq5d0ghznpzd595akpc-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k3y9qq77drjpkmzgccazzhkf3kzfnp15-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s5r64rzi7j0r729qg6jgmg8z4fmbg1ws-nixos-system-nixos-25.05.803471.4792576cb003.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.9, NixOS, 25.05 (Warbler), 25.05.803297.10d7f8d34e5e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/wgarwr2y1718k6vn82jw5jnh98h895j6-nixos-25.05/nixos`


### Notify maintainers

@magnetophon 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/414413
