From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build anything from nixos-unstable if 'src' is a directory
Date: Sat, 06 Apr 2024 14:48:47 +0000
Message-ID: <302046.c2041109381@nixpkgs.nixlore.dev>
In-Reply-To: <302046@nixpkgs.nixlore.dev>
References: <302046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302046#issuecomment-2041109381
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a problem with linux_lxq from 23.11: when I fire up a VM with this kernel from 23.11 and a coreutils from unstable, I get a lot of `Invalid argument` errors just as you reported.

However, when I do the same with linux_lxq from 24.05, I don't.
To double-check I ran `strace -e fchmodat2 cp -pr /nix/store/something-that-is-a-directory/ .` and I got the following output:

```
fchmodat2(AT_FDCWD, "007fsdh8i9nks8fpjysa638mf7sb7a4l-libffi-3.4.6", 040700, AT_SYMLINK_NOFOLLOW) = 0
fchmodat2(AT_FDCWD, "007fsdh8i9nks8fpjysa638mf7sb7a4l-libffi-3.4.6/lib", 040700, AT_SYMLINK_NOFOLLOW) = 0
```

cc @999eagle @JerrySM64 who have touched the zen kernels most recently. Is there any chance to backport the lqx variant to 23.11 (or identify & backport the patch that solved our issue)?
