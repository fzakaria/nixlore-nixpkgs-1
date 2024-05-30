From: "SuzanneSoy" <SuzanneSoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: eta
Date: Thu, 30 May 2024 21:31:17 +0000
Message-ID: <315996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315996
X-GitHub-Login: SuzanneSoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

`eta` is a command that displays an ETA and progress bar (like `pv` or `progress`, but instead of measuring the progress using the amount of data going through a pipe, it measures the progress using an arbitrary user-specified command, e.g. `eta 1G 'du -s myfile'` will display a progress bar while `myfile` grows to 1G due to some other process).

**Metadata**

* homepage URL: https://github.com/aioobe/eta
* source URL: https://github.com/aioobe/eta
* license: GPL-3.0
* platforms: unix (I only tested it on Linux but doesn't seem to use anything exotic except an ioctl to get the terminal width)

Nix expression I'm using locally:

```
stdenv.mkDerivation rec {
    pname = "eta";
    version = "1.0.1";
    src = fetchurl {
      url = "https://github.com/aioobe/eta/archive/refs/tags/v${version}.tar.gz";
      sha256 = "1rnj53h6pvblkan219n77s7l4y8y5k6j4bpkbs97slhjvicibm6c";
    };
    makeFlags = [ "PREFIX=$(out)" ];
  }
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315996
