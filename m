From: "Zaubentrucker" <Zaubentrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hedgedoc hardening regresses Sqlite backend
Date: Wed, 23 Sep 2026 11:18:29 +0000
Message-ID: <280588.c5793873616@nixpkgs.nixlore.dev>
In-Reply-To: <280588@nixpkgs.nixlore.dev>
References: <280588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280588#issuecomment-5793873616
X-GitHub-Login: Zaubentrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've taken a deeper look into this and I think that I've got an idea of what's going on.

When `strace`ing the process, I get
```
[pid 830065] openat(AT_FDCWD, "/mnt/raid/hedgedoc/db.hedgedoc.sqlite-journal", O_RDWR|O_CREAT|O_NOFOLLOW|O_CLOEXEC, 0640) = -1 EROFS (Read-only file system)
```
So sqlite tries to create a `-journal` file, which it [needs for all transactions](https://sqlite.org/tempfiles.html). Due to `ProtectSystem=strict`, this fails.

As a workaround, I'm currently manually setting `ReadWritePaths` to the **directory** that contains my db-file:
```nix
systemd.services."hedgedoc".serviceConfig.ReadWritePaths = "/mnt/raid/hedgedoc";
```
