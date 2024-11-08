From: "conroy-cheers" <conroy-cheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libogg: libogg.so no longer in output
Date: Fri, 08 Nov 2024 04:01:35 +0000
Message-ID: <354389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354389
X-GitHub-Login: conroy-cheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Prior to [this commit](https://github.com/NixOS/nixpkgs/commit/04bf3a5a24294b530a985b95ec8aa984c7d339ae), `libogg` outputs
the following:
```
.r-xr-xr-x root root 963 B  Thu Jan  1 10:00:01 1970 libogg.la
lrwxrwxrwx root root  15 B  Thu Jan  1 10:00:01 1970 libogg.so ⇒ libogg.so.0.8.5
lrwxrwxrwx root root  15 B  Thu Jan  1 10:00:01 1970 libogg.so.0 ⇒ libogg.so.0.8.5
.r-xr-xr-x root root  42 KB Thu Jan  1 10:00:01 1970 libogg.so.0.8.5
```
After the above commit:
```
.r--r--r-- root root 38 KB Thu Jan  1 10:00:01 1970 libogg.a
```
Presumably adding `cmake` to `nativeBuildInputs` builds the package using CMake which is only configured to output a static library?

This breaks downstream packages like `pyogg` which try to load `libogg.so`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build github:NixOS/nixpkgs/93f7772ee6e79955d4777372c216c0f5bac81807#libogg`
2. `ls -l result/lib/`

### Expected behavior
`libogg.so` is present

### Notify maintainers
@ehmry

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.11 (Vicuna), 24.11.20241105.4aa3656`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/sh0v21n9zc03b94qjj4jkkg5mbsjkpzr-source`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354389
