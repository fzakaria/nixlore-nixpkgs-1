From: "importantblimp" <importantblimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ollama: systemd service doesn't use AMD GPU
Date: Sat, 10 May 2025 09:36:05 +0000
Message-ID: <405846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405846
X-GitHub-Login: importantblimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The Ollama systemd unit doesn't use my AMD GPU (AMD Radeon RX 6600).


### Steps to reproduce

1. Enable ollama via the NixOS service, setting the relevant overrides for this GPU

```
config.services.ollama = {
    enable = true;
    environmentVariables = {
      OLLAMA_NOHISTORY = "true";
    };
    rocmOverrideGfx = "10.3.0";
    acceleration = "rocm";
  };
```
2. Run `ollama run deepseek-r1:8b`
3. Observe GPU usage (e.g. through `radeontop`)

### Expected behaviour

The GPU is being used, not the CPU

### Screenshots

CPU usage:
![Image](https://github.com/user-attachments/assets/434ffc36-1492-4ec9-9029-9606dc8390a6)

GPU usage:
![Image](https://github.com/user-attachments/assets/461a9c3f-3121-4868-bfe3-c6433e4d0989)

### Relevant log output

```console

```

### Additional context

Related issue: #331069

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.89, NixOS, 24.11 (Vicuna), 24.11.20250506.1d3aeb5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos, nixpkgs"`
 - channels(gy): `""`
 - nixpkgs: `/nix/store/lzml2qh553njgdalw5cbbc208vwachr6-source`


### Notify maintainers

@abysssol
@onny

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
GitHub: https://github.com/NixOS/nixpkgs/issues/405846
