From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use mirror:// source in linux-firmware
Date: Mon, 15 Jan 2024 19:16:41 +0000
Message-ID: <281202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281202
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linux-firmware package currently fetches a `.tar.gz` from git snapshots:

https://github.com/NixOS/nixpkgs/blob/479ba708b0932deeac25062919817e10b85db816/pkgs/os-specific/linux/firmware/linux-firmware/default.nix#L15-L18

For tagged versions, this could instead be sourced from a [kernel.org mirror](https://github.com/NixOS/nixpkgs/blob/51ab0b5e844eba60718ffea4181549e54ee986e3/pkgs/build-support/fetchurl/mirrors.nix#L138-L142) and additionally use `.tar.xz` for reduced download sizes, e.g.:

```nix
src = pkgs.fetchurl {
  url = "mirror://kernel/linux/kernel/firmware/linux-firmware-20240115.tar.xz";
  hash = "sha256-q3yv8Ju7nmjiuKfD6G0ytl9kRMqk74sKq8qVA9osZ40=";
};
```

On the downside, this may introduce additional complexity in the [update.sh](https://github.com/NixOS/nixpkgs/blob/479ba708b0932deeac25062919817e10b85db816/pkgs/os-specific/linux/firmware/linux-firmware/update.sh) script.

/cc @K900

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281202
