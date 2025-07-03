From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/config/sysctl: enable common TOCTOU vulnerability mitigations
Date: Thu, 03 Jul 2025 12:41:33 +0000
Message-ID: <391473.c3032125200@nixpkgs.nixlore.dev>
In-Reply-To: <391473@nixpkgs.nixlore.dev>
References: <391473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391473#issuecomment-3032125200
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of my Arch machines (I don't think I've changed anything):

```
fs.protected_fifos = 1
fs.protected_hardlinks = 1
fs.protected_regular = 1
fs.protected_symlinks = 1
fs.suid_dumpable = 2
```

My current NixOS output gives the same (even though I'm pretty sure I've hardened some other stuff)

[Documentation for /proc/sys/fs/](https://www.kernel.org/doc/html/latest/admin-guide/sysctl/fs.html)
FYI https://sysctl-explorer.net/fs/suid_dumpable/ documents everything as +1.
https://github.com/proudier/sysctl-explorer/issues/4

Even if it doesn't ship as default for any distro the links above show those settings in many hardening guides and would fit in the hardened profile.
