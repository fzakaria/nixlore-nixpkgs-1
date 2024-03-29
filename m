From: "JustinAzoff" <JustinAzoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcre2: JIT not enabled in 10.43
Date: Fri, 29 Mar 2024 18:53:41 +0000
Message-ID: <300056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300056
X-GitHub-Login: JustinAzoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

A bug in pcre2 configure scripts cause the JIT not to be enabled.  This makes apps that use pcre2 heavily, like suricata, extremely slow.

### Steps To Reproduce
Steps to reproduce the behavior:

```
$ nix build -L 'nixpkgs#pcre2' --rebuild
...
pcre2> pcre2-10.43 configuration summary:
...
pcre2>     Enable JIT compiling support ....... : no
```

or

```
$ nix shell 'nixpkgs#pcre2' -c pcre2grep --help|grep jit
      --no-jit                 ignored: this pcre2grep does not support JIT
```


### Expected behavior

JIT should be enabled

### Additional context

This was fixed upstream 6 days ago:

https://github.com/PCRE2Project/pcre2/pull/396/commits/ab7f871db829ccc9b108c5cf0d60aac02521819c

As part of digging into this issue I looked to see how this may be broken on other distributions, and noticed that debian takes a different approach, instead of using `auto`, they do this:

```
#enable JIT only on architectures that support it (see pcre2jit.3)
ifneq ($(filter amd64 armel armhf arm64 i386 mips mipsel mips64el powerpc ppc64 ppc64el riscv64 s390x, $(DEB_HOST_ARCH)),)
deb_maint_conf_args +=--enable-jit
else
deb_maint_conf_args +=--disable-jit
endif
```

So I'm not sure if the preferred approach here would be to include the upstream patch, or use the more explicit `--enable-jit` option on supported platforms.

### Notify maintainers

@ttuegel
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300056
