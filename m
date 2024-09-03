From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Device tree overlay compatibility checking does not properly account for multiple entries
Date: Tue, 03 Sep 2024 08:54:07 +0000
Message-ID: <339205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339205
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am trying to apply a device tree overlay on an NVIDIA Jetson. The base `dts` file has the following items in its compatibility list:

```
nvidia,p3768-0000+p3767-0003 nvidia,p3768-0000+p3767-0005 nvidia,p3767-0003 nvidia,p3767-0005 nvidia,tegra234 nvidia,tegra23x
```

The overlay has the following:

```
nvidia,p3768-0000+p3767-0000 nvidia,p3768-0000+p3767-0001 nvidia,p3768-0000+p3767-0003 nvidia,p3768-0000+p3767-0004 nvidia,p3768-0000+p3767-0005
```

As `nvidia,p3768-0000+p3767-0003` is included in both lists, the overlay is compatible. This is not recognized by the overlay derivation though, which [only does a simple comparison](https://github.com/NixOS/nixpkgs/blob/1f20f29afc062d092282fdfdc53a18dd2b011bb1/pkgs/os-specific/linux/device-tree/default.nix#L47).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339205
