From: "Ilya-JBR" <Ilya-JBR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/Virtualbox: rtldrNativeLoad: dlopen('libGL.so.1', RTLD_NOW | RTLD_LOCAL) failed: libGL.so.1: cannot open shared object file: No such file or directory
Date: Sat, 31 May 2025 12:23:47 +0000
Message-ID: <412657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412657
X-GitHub-Login: Ilya-JBR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Running virtualbox windows guest with 3d acceleration and guest additions produce black screen.
I confirmed that the windows machine boots but only outputs black screen.

I couldn't find any similar bug reports while searching the internet so i suspected the logs, and found an error about not finding a file so i thought it's probably nixos related.

I also tested this on both plasma x11 and plasma wayland sessions just in case.
And installed the latest guest additions.

This problem doesn't happen when guest additions are not installed

### Steps to reproduce

virtualisation.virtualbox.host.enable = true;                                                                                                                                                                                   
users.extraGroups.vboxusers.members = [ "user-with-access-to-virtualbox" ];

install a windows guest machine

enable 3d acceleration

install guest additions



### Expected behaviour

to see the windows operating system correctly

### Screenshots

![Image](https://github.com/user-attachments/assets/f9e4e6f0-70be-4bdd-810f-141ee0a6a637)



### Relevant log output

[Text File.txt](https://github.com/user-attachments/files/20533527/Text.File.txt)

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.11 (Xantusia), 25.11.20250527.4faa5f5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos, stable-24.11"`
 - nixpkgs: `/nix/store/7z0c39jdpwfp86vbibi8q2l0pa22y77s-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/412657
