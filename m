From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhsenv-bubblewrap: fix fhsenv etc entries
Date: Sun, 04 Feb 2024 22:29:38 +0000
Message-ID: <286360.c1925947478@nixpkgs.nixlore.dev>
In-Reply-To: <286360@nixpkgs.nixlore.dev>
References: <286360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286360#issuecomment-1925947478
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick test shows that `bwrap --ro-bind` binds the target of the symlink when used on a symlink, which shouldn't normally cause any problems, when the target is static, which in this case it is.

In the case of `/etc/mtab` in the FHS env, it shows as zero length because the eventual target of the symlink chain is in `/proc`, and proc doesn't report file sizes accurately, but the contents are there.

```console
$ steam-run bash
$ ls -l /etc/mtab
-r--r--r-- 1 tejing users 0 Feb  4 17:27 /etc/mtab
$ wc -l /etc/mtab
71 /etc/mtab
```

I'm still not seeing a reason this is necessary.
