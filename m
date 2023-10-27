From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/manual: lengthScale default value formatting depends on nix version
Date: Fri, 27 Oct 2023 08:20:31 +0000
Message-ID: <263730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263730
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this package twice does not produce the bit-by-bit identical result each time, making it harder to detect CI breaches. You can read more about this at https://reproducible-builds.org/ .

Fixing bit-by-bit reproducibility also has additional advantages, such as avoiding hard-to-reproduce bugs, making content-addressed storage more effective and reducing rebuilds in such systems.

### Steps To Reproduce

```
nix-build nixos/release.nix -A manual.x86_64-linux
```

The documentation in `share/doc/nixos/options.html` will have '1' as default value for `opt-services.wyoming.piper.servers._name_.lengthScale` when building with nix 2.3.7, while it has '1.0' when building with nix 2.17.1.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263730
