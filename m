From: "Nemo157" <Nemo157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sunshine is missing dependency providing `libEGL`
Date: Fri, 01 Dec 2023 01:13:19 +0000
Message-ID: <271333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271333
X-GitHub-Login: Nemo157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Sunshine fails to run when `libEGL.so` is unavailable (https://github.com/LizardByte/Sunshine/issues/1874)

### Steps To Reproduce

Run `sunshine`, observe warning about failure to load `libEGL.so`, then a segfault.

Adding in an override with `runtimeDependencies = prev.runtimeDependencies ++ [ pkgs.libglvnd ];` fixes it, but I don't know the area well enough to know if this is the correct fix, I just saw this was the package the previous versions had a normal dynamic link against, while 0.21 appears to only access it via `dlopen`.

### Notify maintainers

@devusb 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.3, NixOS, 23.11 (Tapir), 23.11.20231129.50aa30a`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - nixpkgs: `not found`
```

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271333
