From: "mxkrsv" <mxkrsv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser is broken on some systems if vulkan support is enabled
Date: Tue, 31 Oct 2023 21:16:27 +0000
Message-ID: <264668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264668
X-GitHub-Login: mxkrsv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Some critical graphics-related QtWebEngine problem arose after https://github.com/NixOS/nixpkgs/commit/8fa4bf50c1695b18e9f02a0030e00a5d58f3ef6c (#229149), rendering the browser unusable (hangs completely shortly after start) on an unknown range of NixOS systems.

Successfully worked it around for now with
```nix
pkgs.qutebrowser.override { enableVulkan = false; };
```

### Steps To Reproduce
1. Launch qutebrowser

Reproduced on latest nixos-unstable (`Linux 6.5.9, NixOS, 23.11 (Tapir), 23.11.20231029.0cbe9f6`) on a Vega 8 graphics laptop (therefore the driver is mesa's `radv`).

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/59313755/9ab695e2-c966-40b8-8357-12dc88bcb427)

### Additional context
Under valgrind it crashes immediately.

### Notify maintainers
@nrdxp @jagajaga @rnhmjoj @ebzzry @dotlambda

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264668
