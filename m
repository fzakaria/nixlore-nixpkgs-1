From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen-guest-agent: init at 0.3.0
Date: Sun, 17 Dec 2023 11:44:32 +0000
Message-ID: <272966.r1785426186@nixpkgs.nixlore.dev>
In-Reply-To: <272966@nixpkgs.nixlore.dev>
References: <272966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272966#pullrequestreview-1785426186
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to build and run properly, but I haven't tested in a xen VM

```
[nix-shell:/dev/shm/nixpkgs-review/pr-272966]$ ldd result/bin/xen-guest-agent  
	linux-vdso.so.1 (0x00007ffcc548a000)
	libgcc_s.so.1 => /nix/store/dghjv6hfz0s0z4kffa5ahyw2mhp79215-gcc-12.3.0-lib/lib/libgcc_s.so.1 (0x00007fb25ff8c000)
	libm.so.6 => /nix/store/9y8pmvk8gdwwznmkzxa6pwyah52xy3nk-glibc-2.38-27/lib/libm.so.6 (0x00007fb25feac000)
	libc.so.6 => /nix/store/9y8pmvk8gdwwznmkzxa6pwyah52xy3nk-glibc-2.38-27/lib/libc.so.6 (0x00007fb25f818000)
	/nix/store/9y8pmvk8gdwwznmkzxa6pwyah52xy3nk-glibc-2.38-27/lib/ld-linux-x86-64.so.2 => /nix/store/9y8pmvk8gdwwznmkzxa6pwyah52xy3nk-glibc-2.38-27/lib64/ld-linux-x86-64.so.2 (0x00007fb25ffaf000)

[nix-shell:/dev/shm/nixpkgs-review/pr-272966]$ RUST_BACKTRACE=full result/bin/xen-guest-agent  
Error: Os { code: 2, kind: NotFound, message: "No such file or directory" }

[nix-shell:/dev/shm/nixpkgs-review/pr-272966]$ RUST_BACKTRACE=full strace result/bin/xen-guest-agent  |& grep ENOENT | tail -n2
access("/dev/xen/xenbus", F_OK)         = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/proc/xen/xenbus", 0x7ffcd7e015e0, 0) = -1 ENOENT (No such file or directory)
```


It seems sandro's request was misunderstood. 
Please split the pull request into two commits, titled:

* `maintainers: add matdibu`
* `xen-guest-agent: init at 0.3.0-dev`



---


- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored
