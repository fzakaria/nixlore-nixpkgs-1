From: "lukaslihotzki" <lukaslihotzki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc-arm-embedded: broken dependency on python38
Date: Thu, 28 Mar 2024 13:10:30 +0000
Message-ID: <299754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299754
X-GitHub-Login: lukaslihotzki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`arm-none-eabi-gdb` from gcc-arm-embedded is broken. `arm-none-eabi-gdb-unwrapped` directly refers to the unavailable `libpython3.8.so.1.0`, which was replaced by python39 in #285779.

### Steps To Reproduce
1. `nix-shell -p gcc-arm-embedded`
2. `arm-none-eabi-gdb`

### Screenshots
```
$ nix-shell -p gcc-arm-embedded

[nix-shell:~]$ arm-none-eabi-gdb
/nix/store/mfgpwysw0490yk7bcwa8gkwbh128hm5j-gcc-arm-embedded-12.3.rel1/bin/arm-none-eabi-gdb-unwrapped: error while loading shared libraries: libpython3.8.so.1.0: cannot open shared object file: No such file or directory

[nix-shell:~]$ 
exit

$ nix-shell -p gcc-arm-embedded-13

[nix-shell:~]$ arm-none-eabi-gdb
/nix/store/xg7l59p507nldhs959xw66kdi6qhf5nx-gcc-arm-embedded-13.2.rel1/bin/arm-none-eabi-gdb-unwrapped: error while loading shared libraries: libpython3.8.so.1.0: cannot open shared object file: No such file or directory

[nix-shell:~]$ 
exit
```

### Additional context
Maybe it would make sense to add tests for prebuilt binaries that these binaries can at least output their version or something like that.

### Notify maintainers

@mweinelt @prusnak

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299754
