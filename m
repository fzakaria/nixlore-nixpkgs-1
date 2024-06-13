From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ping: socket: Operation not permitted in proxmox lxc container
Date: Thu, 13 Jun 2024 06:06:21 +0000
Message-ID: <319071.c2164521320@nixpkgs.nixlore.dev>
In-Reply-To: <319071@nixpkgs.nixlore.dev>
References: <319071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319071#issuecomment-2164521320
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on NixOS 22.11:
```
$ ls -lah /run/wrappers/bin/ping
-r-x--x--x 1 root root 17K Mar 13 09:34 /run/wrappers/bin/ping
```

On NixOS 24.05:
```
$ ls -lah /run/wrappers/bin/ping
ls: cannot access '/run/wrappers/bin/ping': No such file or directory
```

Seems to have been broken by https://github.com/NixOS/nixpkgs/pull/253764

I'll spend some time over the weekend to see what the best way to solve this issue is.
