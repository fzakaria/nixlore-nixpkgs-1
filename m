From: "ilovethensa" <ilovethensa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ollama fails to detect amd gpu
Date: Wed, 01 May 2024 08:11:38 +0000
Message-ID: <308206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308206
X-GitHub-Login: ilovethensa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
1. use this config
```
  services.ollama = {
    enable = true;
    acceleration = "rocm";
  };
```
2. run it
3. `May 01 11:05:13 viper ollama[283307]: time=2024-05-01T11:05:13.123+03:00 level=WARN source=amd_linux.go:53 msg="ollama recommends running the https://www.amd.com/en/support/linux-drivers: amdgpu version file missing: /sys/module/amdgpu/version stat /sys/module/amdgpu/version: no such file or directory"`
4. It uses the CPU
### Expected behavior
Ollama detects the GPU and runs


### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I have an RX 580 if that helps
I can confirm that Rocm and openCL works on my system
### Notify maintainers

@abysssol @dit7ya @elohmeier

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7, NixOS, 24.05 (Uakari), 24.05.20240427.58a1abd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308206
