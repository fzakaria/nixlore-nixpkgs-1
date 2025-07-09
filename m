From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: intel xe video card driver: failed to load module -110 error
Date: Wed, 09 Jul 2025 05:58:22 +0000
Message-ID: <423706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423706
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When I upgrade the system with
```bash
cd /etc/nixos
sudo nix flake update
sudo nixos-rebuild boot
reboot
```
Then the machine rebooted, and after a while, the screen stuck. 

After digging the error messages, I found that `/dev/fb0` and `/dev/dri/card0` neither appeared.

Til now I am still able to connect to my maching through ssh (luckily!) so I tried harder.

I tried to load the `xe` module manually and it complained that
```bash
...
probe with driver xe failed with error -110
...
```



### Steps to reproduce

```bash
cd /etc/nixos
sudo nix flake update
sudo nixos-rebuild boot
reboot
```

### Expected behaviour

The system should boot normally

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context
my machine is ThinkPad X1 Carbon Gen 13

my video card information output by `lspci` from the system that still works yesterday:
```bash
lspci -nnk | grep -A3 VGA 
00:02.0 VGA compatible controller [0300]: Intel Corporation Lunar Lake [Intel Arc Graphics 130V / 140V] [8086:64a0] (rev 04)
	Subsystem: Lenovo Device [17aa:2339]
	Kernel driver in use: xe
	Kernel modules: xe
```

The output of `lspci` from the system that failed to boot today:
```bash
lspci -nnk | grep -A3 VGA
00:02.0 VGA compatible controller [0300]: Intel Corporation Lunar Lake [Intel Arc Graphics 130V / 140V] [8086:64a0] (rev 04)
	Subsystem: Lenovo Device [17aa:2339]
	Kernel modules: xe
00:04.0 Signal processing controller [1180]: Intel Corporation Device [8086:641d] (rev 04)
```

The `kernel driver in use: xe` line disappeared.

### System metadata

I'm using flake to config the system, so I attach my flake.lock (renamed to flake.md)

I think the most relevant information is:
```json
"nixpkgs": {
      "locked": {
        "lastModified": 1740560979,
        "narHash": "sha256-Vr3Qi346M+8CjedtbyUevIGDZW8LcA1fTG0ugPY/Hic=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "5135c59491985879812717f4c9fea69604e7f26f",
        "type": "github"
      },
``` 

[flake.md](https://github.com/user-attachments/files/21135666/flake.md)


More informaiton: 

After I added
```nix
 boot.kernelPackages = pkgs.linuxPackages_latest;
```
The problem is solved!

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/423706
