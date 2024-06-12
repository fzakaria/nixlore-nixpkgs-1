From: "MatthiasvB" <MatthiasvB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ollama: only sometimes running on GPU
Date: Wed, 12 Jun 2024 11:34:09 +0000
Message-ID: <319303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319303
X-GitHub-Login: MatthiasvB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have installed ollama with the option `services.ollama.acceleration = "cuda";`. This caused the package to be built on my system, as opposed to being downloaded from a binary cache. After this, it ran very fast, as expected.

After the next reboot, it regressed to running slowly, utilizing the CPU.

After the next reboot, it ran fast again.

After putting the PC to sleep for lunch break, it runs slowly on CPU again.

### Steps To Reproduce
Steps to reproduce the behavior:
It's flaky. Sometimes it uses the GPU, sometimes not

### Expected behavior
It should always run on the GPU

### Screenshots
N/A

### Additional context
NVIDIA RTX 4070, configured for [offload mode](https://nixos.wiki/wiki/Nvidia)

### Notify maintainers
@abysssol @onny @marcusramberg 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.675.805a384895c6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319303
