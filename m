From: "nesteroff" <nesteroff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.systemd: fix build
Date: Mon, 15 Jan 2024 14:54:42 +0000
Message-ID: <281068.c1892325169@nixpkgs.nixlore.dev>
In-Reply-To: <281068@nixpkgs.nixlore.dev>
References: <281068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281068#issuecomment-1892325169
X-GitHub-Login: nesteroff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this is a good catch! The reason it fails to build is this:
```
timesyncd.c:(.text.startup.main+0x290): undefined reference to `__nss_disable_nscd'
```
This is an undocumented glibc function that disables NSCD. I suppose I should've wrapped it with `#ifdef __GLIBC__` in the patch...
