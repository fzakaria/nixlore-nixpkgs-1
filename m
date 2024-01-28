From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `awesome` is missing inputs
Date: Sun, 28 Jan 2024 18:39:17 +0000
Message-ID: <284596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284596
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`awesome` itself depends on `glib`, which transitively needs packages like`pcre2`, `util-linux`, `libselinux`, etc. but they are not in build inputs. so you will get errors like this during the build:

```
awesome> Package libselinux was not found in the pkg-config search path.
awesome> Perhaps you should add the directory containing `libselinux.pc'
awesome> to the PKG_CONFIG_PATH environment variable
awesome> Package 'libselinux', required by 'gio-2.0', not found
```

build still succeeds, but maybe the result will be missing features.

also unsure the best solution here. should we be adding these inputs to `awesome`, or should `gio`, `glib`, etc. propagate these inputs.

### Notify maintainers

@lovek323 @rasendubi @bobby285271 @hedning @jtojnar @dasj19 @amaxine @7c6f434c 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284596
