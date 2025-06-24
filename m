From: "abentley" <abentley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grub: gfxmodeEfi docs should include bit depth
Date: Tue, 24 Jun 2025 01:22:02 +0000
Message-ID: <419423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419423
X-GitHub-Login: abentley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

In nixos/modules/system/boot/loader/grub/grub.nix the gfxmodeEfi documentation does not indicate that bit-depth is required, and gives an example with no bit-depth, `1024x768`.  But in my experience, the bit-depth is required to set the mode.  For me, `1366x768` did not work, but `1366x768x32` did work.  This value was based on the output of `videoinfo` in grub.

### Steps to reproduce

On an EFI system...
1. Enter grub.
2. Press c to get a commandline
3. run `videoinfo`.  The supported modes will be listed, including their bit depth.  Select a mode that is different from the default mode
4. set `boot.loader.grub.gfxmodeEfi` to the selected mode, omitting the bit depth
5. run `nixos-rebuild switch` and then reboot
6. grub will not be in the selected resolution.
7. continue booting
8. append the bit depth to `gfxmodeEfi`
9. run `nixos-rebuild switch` and the reboot
10. Grub will be in the selected mode.

The same likely applies to gfxmodeBios, but I do not have a system to test with.

### Expected behaviour

The documentation clarifies that a mode include its bitdepth, and the example includes a bitdepth

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/xhrm7kagwwjr9r31nfv404rmd09r9jrj-nix-info
copying path '/nix/store/xhrm7kagwwjr9r31nfv404rmd09r9jrj-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.88, NixOS, 24.11 (Vicuna), 24.11.20250502.bf3287d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/home/abentley/.nix-defexpr/channels/nixpkgs`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419423
