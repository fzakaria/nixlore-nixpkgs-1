From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyprland: init at 1.4.1
Date: Thu, 26 Oct 2023 13:46:45 +0000
Message-ID: <263010.c1781162553@nixpkgs.nixlore.dev>
In-Reply-To: <263010@nixpkgs.nixlore.dev>
References: <263010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263010#issuecomment-1781162553
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib/python3.11/site-packages/pyprland/command.py` is marked executable and has a shebang, but yields the following error when run:
```
Traceback (most recent call last):
  File "/dev/shm/nixpkgs-review/pr-263010/results/pyprland/lib/python3.11/site-packages/pyprland/command.py", line 11, in <module>
    from .common import PyprError, get_logger, init_logger
ImportError: attempted relative import with no known parent package
```
Please `chmod -x` it, it's accessible as`bin/pypr`
