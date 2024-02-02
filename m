From: "vivlim" <vivlim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fixup-yarn-lock / prefetch-yarn-deps can't parse some lockfiles
Date: Fri, 02 Feb 2024 06:36:23 +0000
Message-ID: <285703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285703
X-GitHub-Login: vivlim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I was trying to update my mastodon (glitch-soc) server, but the update script was failing. I tracked it down to fixup-yarn-lock failing to parse the yarn.lock file in the repo.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Download [not-working.yarn.lock.txt](https://github.com/NixOS/nixpkgs/files/14135892/not-working.yarn.lock.txt), or [grab it from the repo](https://raw.githubusercontent.com/glitch-soc/mastodon/main/yarn.lock). I got it from https://github.com/glitch-soc/mastodon/commit/5fa28218532c5cb886c7f0c7d3bf75f9ac4d9637
2. Run `fixup-yarn-lock not-working.yarn.lock.txt`. My flake happens to be pointing at https://github.com/NixOS/nixpkgs/commit/5ad9903c16126a7d949101687af0aa589b1d7d3d, so the version of `fixup-yarn-lock` I got was from that commit.

The error I get is:
```
SyntaxError: Unknown token: { line: 4, col: 12, type: 'NUMBER', value: 1 } 4:12 in lockfile
    at Parser.unexpected (/nix/store/nj12l3mc3jl02lf0fb9zfq0ckgdgh2xn-prefetch-yarn-deps/libexec/yarnpkg-lockfile.js:5064:11)
    at Parser.parse (/nix/store/nj12l3mc3jl02lf0fb9zfq0ckgdgh2xn-prefetch-yarn-deps/libexec/yarnpkg-lockfile.js:5193:14)
    at Parser.parse (/nix/store/nj12l3mc3jl02lf0fb9zfq0ckgdgh2xn-prefetch-yarn-deps/libexec/yarnpkg-lockfile.js:5147:28)
    at Parser.parse (/nix/store/nj12l3mc3jl02lf0fb9zfq0ckgdgh2xn-prefetch-yarn-deps/libexec/yarnpkg-lockfile.js:5147:28)
    at parse (/nix/store/nj12l3mc3jl02lf0fb9zfq0ckgdgh2xn-prefetch-yarn-deps/libexec/yarnpkg-lockfile.js:5262:17)
    at module.exports.exports.default (/nix/store/nj12l3mc3jl02lf0fb9zfq0ckgdgh2xn-prefetch-yarn-deps/libexec/yarnpkg-lockfile.js:4835:96)
    at fixupYarnLock (/nix/store/nj12l3mc3jl02lf0fb9zfq0ckgdgh2xn-prefetch-yarn-deps/libexec/fixup.js:10:28)
    at main (/nix/store/nj12l3mc3jl02lf0fb9zfq0ckgdgh2xn-prefetch-yarn-deps/libexec/fixup.js:68:26)
```

#### Workaround
edit: this is insufficient as a workaround, and possibly incorrect, I hit problems further down the line. see https://github.com/NixOS/nixpkgs/issues/277697#issuecomment-1922445558
~~By chance, I stumbled on https://github.com/VHT/yarn-lock-converter, which is in nixpkgs as `yarn-lock-converter`.
It takes a bit over a minute and half to finish but the resulting lockfile *doesn't* fail to parse. I attached my result here: 
[working.yarn.lock.txt](https://github.com/NixOS/nixpkgs/files/14135893/working.yarn.lock.txt)~~

### Additional context
From what I can tell, Mastodon recently moved to yarn v4, I couldn't find anything on google about breaking changes in yarn's lockfile format between versions but I'm not active in that ecosystem so I could've missed something.

I think this is relevant to #240174.

### Notify maintainers
The maintainer of https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/node/fetch-yarn-deps/fixup.js appears to be @lilyinstarlight .

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285703
