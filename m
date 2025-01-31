From: "W3Max" <W3Max@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rocmPackages.rocblas: fails to install
Date: Fri, 31 Jan 2025 16:32:07 +0000
Message-ID: <378311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378311
X-GitHub-Login: W3Max
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Hi!

I am trying to install `Ollama` and the package `rocmPackages.rocblas` fails to install.

It keeps on printing: `rocblas> WARNING: unexpect code flow` in a loop.

I tried a lot of different configurations, but it always end in the same way.

My GPU is `AMD Radeon RX 7900 XTX`.




### Steps to reproduce

`boot.initrd.kernelModules = [ "amdgpu" ];`

```
services = {
    xserver = {
      enable = true;
      xkb.layout = "us,fr";
      videoDrivers = [ "amdgpu" ];
    };
};
```

```
services = {
    # https://wiki.nixos.org/wiki/Ollama
     ollama = {
      enable = true;
      acceleration = "rocm";
      environmentVariables = {
         HCC_AMDGPU_TARGET = "gfx1100"; # used to be necessary, but doesn't seem to anymore
       };
       rocmOverrideGfx = "11.0.0";
     };
  };
```



### Expected behaviour

Ollama should install normally

### Screenshots

![Image](https://github.com/user-attachments/assets/1c7389a5-a944-4c98-ba16-26e3957f229e)

![Image](https://github.com/user-attachments/assets/1c14778a-cbb9-4a68-92ad-518ad3e7321b)

### Relevant log output

```console
It keeps on printing: `rocblas> WARNING: unexpect code flow` in a loop.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0, NixOS, 25.05 (Warbler), 25.05.20250129.9d3ae80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/pgg4vm83q0kr4hxzcwhdgdiv2yfnh3dw-source`

### Notify maintainers

@Madouura 
@mschwaig 
@Flakebi 

Any ideas with might be wrong? Thank you!

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/378311
