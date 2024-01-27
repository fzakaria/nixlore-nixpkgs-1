From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kernel should not have `features` when `enableCommonConfig` is `false`.
Date: Sat, 27 Jan 2024 17:06:12 +0000
Message-ID: <284301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284301
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

when the kernel derivation has a `features` attribute, kernel config checks are bypassed, because it is assumed kernels coming from nixpkgs have all the required flags. but if I override kernel with `enableCommonConfig = false`, this is not guaranteed.

conversely, in nixpkgs kernels don't have their `config` attribute setup properly, so kernel config checks can't be performed on them. when `!enableCommonConfig`, the `config` attribute should be read from configfile, instead of using a fixed set.

### Notify maintainers

@thoughtpolice @thiagokokada @JerrySM64 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284301
