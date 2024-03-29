From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build-support/vmTools: kernel modules do not get loaded
Date: Fri, 29 Mar 2024 21:02:07 +0000
Message-ID: <300084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300084
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In the 'runInLinuxVM` builder, it seems like the guest's kernel modules do not get loaded:
```
...
libguestfs-appliance> loading kernel modules...
libguestfs-appliance> cat: can't open '/nix/store/7hm2cz4w833hqawm9y5fjiqx0px0a50m-linux-6.6.22-shrunk/insmod-list': No such file or directory
libguestfs-appliance> mounting Nix store... // wrong order, no?
...
```
To me it doesn't make sense that the guest tries to read some file from the host's nix store before the store is even mounted. Moreover, the referenced store path does not contain a file named "insmod-list". Simply mounting the store via 9P before loading the modules might also not work because (I think) this requires the `9p` kernel module, giving a chicken-and-egg problem.

relevant code: https://github.com/NixOS/nixpkgs/blob/bf764cb7c7226f09a748e75c73cc98e8a1435a9c/pkgs/build-support/vm/default.nix#L89

### Steps To Reproduce
try to build anything with `runLinuxInVM`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300084
