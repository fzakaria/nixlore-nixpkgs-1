From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yarn2nix local dependencies; help needed to add rquickshare
Date: Mon, 29 Apr 2024 20:58:36 +0000
Message-ID: <307840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307840
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

quickshare is the airdrop equivalent for android and windows, and works there like a charm.
unfortunately there is no official linux-variant, but there is [rquickshare](https://github.com/Martichou/rquickshare), a working effort to get quickshare on linux.

**Current best efforts [HELP NEEDED]**

But as stated in https://github.com/Martichou/rquickshare/issues/54 this is't yet packaged for nix.
I tried my best to get it working, but i cannot package the frontend with `mkYarnPackage` as it depends on `../core_lib`, all my efforts on getting that working can be seen in https://github.com/Martichou/rquickshare/pull/66.

Any Help, maybe from the `yarn2nix` maintainers (@WilliButz seems like you tried to add workspacedependencies?) would be very appreciated.
It currently fails, since `../core_lib` depends on typescript which isnt in the yarn offline cache, although I also built it with `mkYarnPackage` and even tried to merge it into the offline cache as seen in the PR, with the following error:
```log
rquickshare-modules> yarn install v1.22.22
rquickshare-modules> [1/4] Resolving packages...
rquickshare-modules> error Couldn't find any versions for "typescript" that matches "^5.0.4" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
rquickshare-modules> info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
rquickshare-modules> Error: Package "" refers to a non-existing file '"/build/deps/core_lib"'.
rquickshare-modules>     at MessageError.ExtendableBuiltin (/nix/store/v2rcrwzc7xsqxg9mzk9h7sxisr2v01xp-yarn-1.22.22/libexec/yarn/lib/cli.js:721:66)
rquickshare-modules>     at new MessageError (/nix/store/v2rcrwzc7xsqxg9mzk9h7sxisr2v01xp-yarn-1.22.22/libexec/yarn/lib/cli.js:750:123)
rquickshare-modules>     at FileResolver.<anonymous> (/nix/store/v2rcrwzc7xsqxg9mzk9h7sxisr2v01xp-yarn-1.22.22/libexec/yarn/lib/cli.js:50037:15)
rquickshare-modules>     at Generator.next (<anonymous>)
rquickshare-modules>     at step (/nix/store/v2rcrwzc7xsqxg9mzk9h7sxisr2v01xp-yarn-1.22.22/libexec/yarn/lib/cli.js:310:30)
rquickshare-modules>     at /nix/store/v2rcrwzc7xsqxg9mzk9h7sxisr2v01xp-yarn-1.22.22/libexec/yarn/lib/cli.js:321:13
```
**Metadata**

* homepage URL: https://github.com/Martichou/rquickshare
* source URL: https://github.com/Martichou/rquickshare
* license: gpl3
* platforms: linux

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307840
