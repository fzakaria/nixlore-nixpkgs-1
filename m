From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security-wrapper: Fix dependencies
Date: Mon, 16 Sep 2024 08:13:03 +0000
Message-ID: <338432.c2352268597@nixpkgs.nixlore.dev>
In-Reply-To: <338432@nixpkgs.nixlore.dev>
References: <338432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338432#issuecomment-2352268597
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unless only the security-wrappers ever use pkgStatic, which I tend to doubt, there are probably more such incorrect runtime dependencies.

Yes, not a lot of packages make use of `pkgsStatic` by default, and it's somehow considered as exotic (which means, we may not guarantee it to work from time to time, because of our limited time, energy and infrastructure resources). One of exceptions is security-wrappers. It may be risky to dynamically link against glibc as we've dealt with some glibc vulnerabilities that occur at runtime due to over-design, such as dependency injection through environment variables, etc. (The other is binfmt emulation by qemu, as we want to make it pass through containers.)

As you can see, it's indeed not dynamic:

```
=> sudo ldd /run/wrappers/bin/gnome-keyring-daemon 
[sudo: authenticate] Password: 
        not a dynamic executable
```

> since it just mitigates the issue here, but nowhere else.

This is due to how static linking works. When a library is linked dynamically, its dependencies should be found by its elf header. In static linking, the runtime dependencies of a library must be provided in the build time, hence propagation works. One of the solutions would be not propagating dependencies for stuff that's obviously not a library. I'll take a look at it later.
