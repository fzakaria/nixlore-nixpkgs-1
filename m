From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: coreutils
Date: Fri, 23 Feb 2024 23:35:27 +0000
Message-ID: <290777.c1962136955@nixpkgs.nixlore.dev>
In-Reply-To: <290777@nixpkgs.nixlore.dev>
References: <290777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290777#issuecomment-1962136955
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossComputerGuy: I suspect this might be caused by changes introduced by asahi in `fcntl`, see this [commit](https://github.com/AsahiLinux/linux/commit/081abc5fa701738699705a6c0a41c824df77cb37)


Build log says:
```
FAIL: test-fcntl
================

test-fcntl.c:269: assertion 'fcntl (fd, F_DUPFD_CLOEXEC, -1) == -1' failed
FAIL test-fcntl (exit status: 134)
```
