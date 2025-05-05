From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot/tmp: introduce adaptive huge memory pages
Date: Mon, 05 May 2025 23:24:48 +0000
Message-ID: <404514.c2852641955@nixpkgs.nixlore.dev>
In-Reply-To: <404514@nixpkgs.nixlore.dev>
References: <404514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404514#issuecomment-2852641955
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makefile to verify / benchmark:
```code
#!/bin/make
disk:
        ( touch /tmp/test && rm /tmp/test && dd if=/dev/zero of=/tmp/test oflag=direct bs=16M count=256 && rm /tmp/test )
hyperdisk:
        hyperfine --warmup 5 "make disk"
```
