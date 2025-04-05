From: "codethief" <codethief@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: open-vm-tools: Auto-resizing / auto-adjusting the guest resolution to VMware window size does not work
Date: Sat, 05 Apr 2025 16:38:32 +0000
Message-ID: <396378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396378
X-GitHub-Login: codethief
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When running NixOS (headful) as guest inside VMware on Windows 10 with `virtualisation.vmware.guest.enable = true;` (i.e. open-vm-tools enabled), VMware's "View -> Fit Guest Now" will not adjust the resolution of the guest. Similarly, "View -> Autosize -> Autofit Guest" will not adjust the resolution automatically when the VMware window size changes.

However, the output of `xrandr` on the guest does change depending on the VMware window size: `xrandr` will list the dimensions of the VMware window as preferred resolution (marked by a `+`), so running `xrandr --output <output device> --preferred` will switch to that resolution. There is no automatic switching, though.

### Steps to reproduce

- Use nixos-generators with `format = "vmware"` to build a vmdk disk image for VMware for some non-headless Nix config with `services.xserver.enable = true`. nixos-generators will automatically set `virtualisation.vmware.guest.enable = true;` which will [pull in](https://github.com/NixOS/nixpkgs/blob/1750f3c1c89488e2ffdd47cab9d05454dddfb734/nixos/modules/virtualisation/vmware-guest.nix#L43) open-vm-tools.
- Create a new VM in VMware (in my case on Windows 10) using the aforementioned disk image, make sure to enable 3d graphics acceleration and allocate enough video memory as per https://github.com/vmware/open-vm-tools/issues/54#issuecomment-233053305 .
- Start the VM and notice that neither "View -> Fit Guest Now" nor "View -> Autosize -> Autofit Guest" do anything.

### Expected behaviour

The VM guest should automatically adjust its resolution in response to changing the VMware window's dimensions

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Does the `open-vm-tools` Nix package include the `open-vm-tools-desktop` part of `open-vm-tools`? (See https://github.com/vmware/open-vm-tools/blob/739c5a2f4bfd4cdda491e6a6f6869d88c0bd6972/README.md?plain=1#L53 for terminology.) I suppose it does because of the behavior of xrandr that I'm seeing but I thought I'd double-check.

Related discussions:
- https://discourse.nixos.org/t/nixos-as-vmware-guest/7441
- https://github.com/vmware/open-vm-tools/issues/54

### System metadata

Running the command inside the VM guest gives:
```
- system: `"x86_64-linux"`
- host os: `Linux 6.12.19, NixOS, 25.05 (Warbler), 25.05.20250321.3a593e6`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.12`
- nixpkgs: […]
```
### Notify maintainers

@joamaki @kjeremy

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
GitHub: https://github.com/NixOS/nixpkgs/issues/396378
