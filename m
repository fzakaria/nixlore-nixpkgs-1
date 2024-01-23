From: "xbz-24" <xbz-24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boost183 linker error, depends on icu74
Date: Tue, 23 Jan 2024 23:17:10 +0000
Message-ID: <283335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283335
X-GitHub-Login: xbz-24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am trying to make use of boost183 package because the boost182 package doesnt have features like concurrent_flat_map that I was trying to test, when I try to run my code using cmake, ninja and gcc,  I get the following linker error

```
/nix/store/xdqs45iclhp9dz8zz9pvn5zivjbhid1a-binutils-2.40/bin/ld: warning: libicudata.so.74, needed by /usr/lib/libboost_graph.so.1.83.0, not found (try using -rpath or -rpath-link)
/nix/store/xdqs45iclhp9dz8zz9pvn5zivjbhid1a-binutils-2.40/bin/ld: warning: libicui18n.so.74, needed by /usr/lib/libboost_graph.so.1.83.0, not found (try using -rpath or -rpath-link)
/nix/store/xdqs45iclhp9dz8zz9pvn5zivjbhid1a-binutils-2.40/bin/ld: /usr/lib/libicuuc.so: undefined reference to `icudt74_dat'
``` 

For what I see, boost183 is dependant of icu74, and after nix-locating the .so I realised latest icu package available in nixpkgs unstable is 73.2

### Steps To Reproduce
Steps to reproduce the behavior:
1. ... add boost183 to your shell.nix or flake.nix
2. ... try to use it 
3. ...

### Expected behavior
I was expecting to make use of boost183, but it depends on icu74 for what I can see
I am making use of latest icu package available in nixpkgs, which is 73.2
### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/68678258/d3b4ecb1-34b5-4934-a987-e734a164072a)
### Additional context
Add any other context about the problem here.

### Notify maintainers
@hjones2199 am I missing something here?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283335
