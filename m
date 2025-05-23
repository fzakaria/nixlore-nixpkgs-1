From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/filesystems: boot.supportedFilesystems accepts invalid filesystem names
Date: Fri, 23 May 2025 03:41:28 +0000
Message-ID: <410025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410025
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Nothing complains if your nixos configuration has something like:
```nix
{
  boot.supportedFilesystems = [ "notARealFileSystem" ];
}
```
This is a problem because:
- Simple typos are not caught (eg `btfs` instead of `btrfs`)
- Some filesystems have multiple names you might guess for the correct name to put in `supportedFilesystems` (if you want ntfs support is it `ntfs` or `ntfs-3g`?)
- Users can be misled into thinking filesystems are supported when they aren't ("I wonder, does nixos have support for [ReFS](https://en.wikipedia.org/wiki/ReFS)?", user adds `boot.supportedFilesystems = [ "refs" ];`, and then `nixos-rebuild switch` works fine. User concludes that nixos has ReFS support when it does not)
- There is no one location that shows all of the possible filesystem names you can put in `boot.supportedFilesystems`, I'm pretty sure you just have to look for all uses of `supportedFilesystems.<anything>` in nixpkgs. This is bad for documentation.

### Steps to reproduce

`flake.nix`:
```nix
{
  # latest master as of 2025-05-22
  inputs.nixpkgs.url = "github:nixos/nixpkgs/eda6a410f1ac02dc9a0e60869dd5b7e134d04d4f";
  outputs = { nixpkgs, ... }@inputs: {
    debugInputs = inputs;
    nixosConfigurations.example = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        {
          boot.supportedFilesystems = [ "notARealFileSystem" ];
        }
        # isoInstaller has enough options to make it Just Build for this example
        "${inputs.nixpkgs}/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix"
      ];
    };
  };
}
```
Then in the same folder run:
```
nixos-rebuild --flake .#example build
```
I also put it in a gist:
```
nixos-rebuild build --flake 'git+https://gist.github.com/97ea0384efdc231fc0b893a24737cce3.git#example'
```
Which you can use to see that 24.11 and 25.05 also have this issue:
```
nixos-rebuild build --flake 'git+https://gist.github.com/97ea0384efdc231fc0b893a24737cce3.git#example' --override-input nixpkgs 'github:nixos/nixpkgs/nixos-24.11-small'
nixos-rebuild build --flake 'git+https://gist.github.com/97ea0384efdc231fc0b893a24737cce3.git#example' --override-input nixpkgs 'github:nixos/nixpkgs/nixos-25.05-small'
```
### Expected behaviour

The build command fails

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

See https://github.com/NixOS/nixpkgs/pull/253003 which attempted to solve this

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.26, NixOS, 24.11 (Vicuna), 24.11.20250517.6b05113`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/q59ibivyf6557chq1pxfdni6a0vyqz20-source`

### Notify maintainers

No maintainers are listed in [`nixos/modules/tasks/filesystems.nix`](https://github.com/NixOS/nixpkgs/blob/b2a23fdba00d0d3e9dc82c2ef698a7f9865bb2d4/nixos/modules/tasks/filesystems.nix)

Most recent editors: @Shawn8901 @SuperSandro2000 @r-vdp

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410025
